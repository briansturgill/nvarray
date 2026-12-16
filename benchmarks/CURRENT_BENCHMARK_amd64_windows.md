# nvarray full benchmark (amd64, windows)

**2026-12-16 14:53 Mountain Standard Time** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2006/2011**
Median nvarray vs NumPy: **3.54× faster** · Average nvarray vs NumPy: **5.66× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 86.5 | 89.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 87.0 | 88.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 87.5 | 89.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 85.5 | 86.5 | 1.01× slower |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 52.0 | 51.9 | 1.00× faster |
| Array method: tobytes | 3 elements | 102.3 | 99.5 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 53.2 | 51.7 | 1.03× faster |
| Output reuse: exp | 512 × 3, float64 | 7,580.0 | 7,060.0 | 1.07× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,105.0 | 9,310.0 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,320.0 | 12,180.0 | 1.09× faster |
| log2 | 1,024 elements | 9,111.5 | 8,325.5 | 1.09× faster |
| log1p | 1,024 elements | 7,724.5 | 7,037.0 | 1.10× faster |
| arcsinh | 1,024 elements | 18,493.5 | 16,835.0 | 1.10× faster |
| Array method: tolist | 3 elements | 124.6 | 112.9 | 1.10× faster |
| Output reuse: power | 512 × 3, float64 | 27,460.0 | 24,810.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,220.0 | 8,250.0 | 1.12× faster |
| Array method: tolist | 1,024 elements | 15,520.0 | 13,866.0 | 1.12× faster |
| expm1 | 1,024 elements | 6,379.5 | 5,694.5 | 1.12× faster |
| sinh | 1,024 elements | 8,682.0 | 7,747.5 | 1.12× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,895.0 | 8,820.0 | 1.12× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,830.0 | 24,535.0 | 1.13× faster |
| arcsin | 1,024 elements | 6,790.0 | 5,986.0 | 1.13× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,500.0 | 11,000.0 | 1.14× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,110.0 | 17,635.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 338.2 | 294.7 | 1.15× faster |
| Output reuse: tan | 512 × 3, float64 | 6,260.0 | 5,450.0 | 1.15× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,600.0 | 7,485.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,612.0 | 78,294.5 | 1.16× faster |
| log10 | 1,024 elements | 6,046.5 | 5,208.0 | 1.16× faster |
| Output reuse: log | 512 × 3, float64 | 7,980.0 | 6,860.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,818.5 | 56,544.0 | 1.16× faster |
| sin out | 512 elements | 2,890.0 | 2,480.0 | 1.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,540.0 | 8,170.0 | 1.17× faster |
| Array method: tobytes | 1,024 elements | 237.1 | 200.2 | 1.18× faster |
| log | 1,024 elements | 5,950.0 | 5,020.0 | 1.19× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 58,268.5 | 48,932.5 | 1.19× faster |
| arctan | 1,024 elements | 5,973.0 | 5,001.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,205.0 | 44,528.0 | 1.19× faster |
| exp | 1,024 elements | 5,762.5 | 4,806.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,671.3 | 2,212.1 | 1.21× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,095.5 | 64,443.5 | 1.21× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,260.0 | 6,800.0 | 1.21× faster |
| Array method: transpose | 3 elements | 273.0 | 223.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 198.1 | 160.5 | 1.23× faster |
| Array method: transpose | 1,024 elements | 271.5 | 215.5 | 1.26× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,715.0 | 3,660.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,690.0 | 10,600.0 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 240.5 | 186.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,250.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,440.0 | 10,330.0 | 1.30× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 58,222.0 | 42,527.0 | 1.37× faster |
| Array method: reshape | 3 elements | 195.7 | 142.7 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,950.0 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 130.0 | 1.38× faster |
| float64 | scalar 1,024 | 130.5 | 94.0 | 1.39× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.5 | 130.0 | 1.39× faster |
| Output reuse: sin | 512 × 3, float64 | 4,980.0 | 3,580.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,294.9 | 2,307.2 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 560.0 | 1.45× faster |
| float64 | scalar 3 | 133.5 | 92.0 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 825.0 | 565.0 | 1.46× faster |
| iterable | 1,024 elements | 130.5 | 88.5 | 1.47× faster |
| iterable | 3 elements | 132.0 | 88.5 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| sqrt | 1,024 elements | 1,148.0 | 753.1 | 1.52× faster |
| pow | 3 elements | 481.3 | 315.3 | 1.53× faster |
| add | 3 elements | 422.0 | 273.9 | 1.54× faster |
| Array method: ravel | 3 elements | 164.5 | 106.7 | 1.54× faster |
| power | 3 elements | 485.7 | 315.0 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| maximum | 1,024 elements | 792.7 | 509.2 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| trunc | 1,024 elements | 782.5 | 495.0 | 1.58× faster |
| sqrt out | 512 elements | 760.0 | 480.0 | 1.58× faster |
| multiply | 3 elements | 419.8 | 264.4 | 1.59× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,500.0 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 1,170.0 | 730.0 | 1.60× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,454.0 | 1,531.0 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,123.3 | 2,536.5 | 1.63× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 2,810.0 | 1,705.0 | 1.65× faster |
| remainder | 3 elements | 456.9 | 276.4 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| floor | 1,024 elements | 729.3 | 439.0 | 1.66× faster |
| ceil | 1,024 elements | 729.2 | 438.6 | 1.66× faster |
| fmin | 1,024 elements | 873.0 | 521.5 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 880.0 | 1.69× faster |
| mod | 3 elements | 463.5 | 273.3 | 1.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,555.0 | 15,055.0 | 1.70× faster |
| subtract | 3 elements | 434.9 | 256.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| zeros | 3 elements | 189.0 | 110.9 | 1.70× faster |
| nvarray | 3 elements | 188.9 | 110.8 | 1.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,675.0 | 15,040.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,464.8 | 848.8 | 1.73× faster |
| fmax | 1,024 elements | 901.5 | 522.0 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| fmin.different | 1,024 elements | 852.5 | 491.0 | 1.74× faster |
| trunc | 3 elements | 417.0 | 238.5 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,635.0 | 15,210.0 | 1.75× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| empty | 3 elements | 186.0 | 105.2 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,916.7 | 3,896.3 | 1.78× faster |
| divide | 1,024 elements | 1,000.4 | 560.3 | 1.79× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| negative | 1,024 elements | 682.6 | 381.9 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,621.0 | 1,462.8 | 1.79× faster |
| Array method: max | 1,024 elements | 878.4 | 489.4 | 1.79× faster |
| minimum | 1,024 elements | 834.4 | 464.2 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,633.0 | 1,462.7 | 1.80× faster |
| Array method: astype | 1,024 elements | 1,009.0 | 559.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 1,065.0 | 590.0 | 1.81× faster |
| zeros | 1,024 elements | 328.8 | 182.1 | 1.81× faster |
| Array method: ravel | 1,024 elements | 144.4 | 79.8 | 1.81× faster |
| logical and | 1,024 elements | 1,523.0 | 840.6 | 1.81× faster |
| true divide | 1,024 elements | 1,013.8 | 559.1 | 1.81× faster |
| 3D vector addition | pre-existing rows | 461.7 | 253.8 | 1.82× faster |
| integer absolute | 1,024 elements, int64 | 1,013.3 | 555.3 | 1.82× faster |
| floor divide | 3 elements | 457.8 | 250.8 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| fabs | 3 elements | 408.0 | 223.0 | 1.83× faster |
| interp.periodic | 1,024 elements | 51,795.0 | 28,228.5 | 1.83× faster |
| 2D vector addition | pre-existing rows | 459.6 | 250.2 | 1.84× faster |
| ndim | 1,024 elements | 209.5 | 114.0 | 1.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,569.0 | 1,392.2 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 3,742.1 | 2,023.9 | 1.85× faster |
| absolute | 1,024 elements | 710.9 | 384.0 | 1.85× faster |
| integer pow | 1,024 elements, int64 | 1,992.9 | 1,074.7 | 1.85× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| empty like | 3 elements | 305.0 | 163.5 | 1.87× faster |
| ndim | 3 elements | 210.5 | 112.5 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 550.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| integer power | 1,024 elements, int64 | 2,135.6 | 1,135.1 | 1.88× faster |
| abs | 1,024 elements | 721.5 | 383.2 | 1.88× faster |
| Array method: min | 1,024 elements | 894.4 | 469.2 | 1.91× faster |
| arcsinh | 3 elements | 467.5 | 245.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,250.0 | 1.91× faster |
| less equal | 1,024 elements | 708.1 | 370.5 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 466.2 | 243.9 | 1.91× faster |
| isfinite | 1,024 elements | 767.0 | 401.0 | 1.91× faster |
| normalize | 1,024 elements | 3,101.6 | 1,620.7 | 1.91× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,265.0 | 660.0 | 1.92× faster |
| integer minimum | 1,024 elements, int64 | 789.8 | 410.8 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 2,100.0 | 1.93× faster |
| size | 1,024 elements | 253.0 | 130.5 | 1.94× faster |
| fromiter | 3 elements | 608.5 | 313.0 | 1.94× faster |
| not equal | 1,024 elements | 714.9 | 367.7 | 1.94× faster |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 365.0 | 1.95× faster |
| integer abs | 1,024 elements, int64 | 1,065.6 | 546.2 | 1.95× faster |
| sin out | 8 elements | 420.0 | 215.0 | 1.95× faster |
| size | 3 elements | 253.0 | 129.5 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,620.0 | 1,340.0 | 1.96× faster |
| mod | 1,024 elements | 14,968.5 | 7,633.6 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 469.4 | 238.9 | 1.96× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.0 | 590.0 | 1.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,800.0 | 1.97× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,207.8 | 611.2 | 1.98× faster |
| subtract | 1,024 elements | 770.0 | 389.5 | 1.98× faster |
| right shift | 3 elements | 423.6 | 214.2 | 1.98× faster |
| isscalar | 1,024 elements | 646.0 | 326.5 | 1.98× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,645.0 | 830.0 | 1.98× faster |
| remainder | 1,024 elements | 14,975.0 | 7,548.1 | 1.98× faster |
| multiply | 1,024 elements | 773.2 | 389.0 | 1.99× faster |
| left shift | 3 elements | 422.4 | 212.5 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 471.6 | 236.9 | 1.99× faster |
| isscalar | 3 elements | 647.5 | 325.0 | 1.99× faster |
| nvarray | 1,024 elements | 330.0 | 165.3 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| Arguments: empty like shape | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| frombuffer.writable | 1,024 elements | 271.0 | 135.5 | 2.00× faster |
| rad2deg | 3 elements | 379.1 | 189.4 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 481.4 | 240.3 | 2.00× faster |
| integer mod | 1,024 elements, int64 | 8,059.8 | 4,016.6 | 2.01× faster |
| greater | 1,024 elements | 682.3 | 339.4 | 2.01× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,764.5 | 4,334.0 | 2.02× faster |
| integer add | 3 elements, int64 | 387.3 | 191.0 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 360.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 3,000.0 | 2.03× faster |
| integer remainder | 1,024 elements, int64 | 8,039.7 | 3,950.4 | 2.04× faster |
| arcsin | 3 elements | 434.0 | 213.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,350.0 | 9,000.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 9,000.0 | 2.04× faster |
| array | 3 elements | 375.6 | 184.0 | 2.04× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| power | 1,024 elements | 17,526.0 | 8,550.8 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,883.8 | 3,838.4 | 2.05× faster |
| sinh | 3 elements | 433.5 | 211.0 | 2.05× faster |
| pow | 1,024 elements | 17,548.0 | 8,539.6 | 2.05× faster |
| Output reuse: amax | 512 × 3, float64 | 14,440.0 | 7,025.0 | 2.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,480.0 | 720.0 | 2.06× faster |
| empty | 1,024 elements | 235.1 | 114.3 | 2.06× faster |
| integer multiply | 3 elements, int64 | 415.2 | 201.7 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,500.0 | 8,500.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,207.7 | 1,071.7 | 2.06× faster |
| arctan | 3 elements | 415.5 | 201.5 | 2.06× faster |
| log2 | 3 elements | 432.5 | 209.5 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 450.0 | 2.07× faster |
| greater equal | 1,024 elements | 701.3 | 338.9 | 2.07× faster |
| logical or | 3 elements | 434.4 | 209.9 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,805.0 | 2,320.0 | 2.07× faster |
| frombuffer.writable | 3 elements | 272.5 | 131.5 | 2.07× faster |
| radians | 3 elements | 383.1 | 184.4 | 2.08× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 380.0 | 2.08× faster |
| logical xor | 3 elements | 419.7 | 201.8 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| less | 1,024 elements | 698.9 | 336.0 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 3,243.5 | 1,556.0 | 2.08× faster |
| exp | 3 elements | 436.0 | 209.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.0 | 1,700.0 | 2.09× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,020.0 | 11,015.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,800.0 | 8,500.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 5,853.6 | 2,794.9 | 2.09× faster |
| log1p | 3 elements | 410.5 | 196.0 | 2.09× faster |
| equal | 1,024 elements | 708.7 | 337.9 | 2.10× faster |
| log10 | 3 elements | 430.5 | 205.0 | 2.10× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 34,053.5 | 16,207.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 195.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,551.5 | 6,427.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,050.0 | 9,000.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 9,200.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| signbit | 1,024 elements | 689.5 | 323.5 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,430.0 | 670.0 | 2.13× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| square | 3 elements | 421.0 | 197.0 | 2.14× faster |
| log | 3 elements | 433.5 | 202.5 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,440.0 | 2,540.0 | 2.14× faster |
| 3D vector component-wise division | pre-existing rows | 434.3 | 202.7 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| expm1 | 3 elements | 441.5 | 205.0 | 2.15× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,450.0 | 1,600.0 | 2.16× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,790.0 | 830.0 | 2.16× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 380.0 | 2.16× faster |
| deg2rad | 3 elements | 389.1 | 180.1 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,800.0 | 8,700.0 | 2.16× faster |
| argmax | 1,024 elements | 1,285.5 | 594.5 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,850.0 | 11,950.0 | 2.16× faster |
| bitwise xor | 3 elements | 419.7 | 193.9 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,100.0 | 4,200.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 442.3 | 204.1 | 2.17× faster |
| matmul | 1,024 elements | 1,030.6 | 474.8 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 2,600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,100.0 | 12,000.0 | 2.17× faster |
| arctan2 | 3 elements | 454.6 | 208.2 | 2.18× faster |
| Arguments: fromiter count | 8 Python integers | 820.0 | 375.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer less equal | 1,024 elements, int64 | 757.2 | 346.1 | 2.19× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,510.0 | 690.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,200.0 | 4,200.0 | 2.19× faster |
| integer less | 1,024 elements, int64 | 747.3 | 340.8 | 2.19× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,610.0 | 1,190.0 | 2.19× faster |
| integer greater equal | 1,024 elements, int64 | 759.8 | 345.4 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| Array method: flatten | 3 elements | 260.5 | 118.1 | 2.21× faster |
| bitwise and | 3 elements | 427.9 | 193.7 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,500.0 | 4,300.0 | 2.21× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 380.0 | 2.21× faster |
| integer greater | 1,024 elements, int64 | 762.5 | 344.9 | 2.21× faster |
| degrees | 3 elements | 380.9 | 172.1 | 2.21× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,990.0 | 1,350.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.0 | 11,400.0 | 2.22× faster |
| nanmax | 1,024 elements, finite/NaN | 3,194.0 | 1,439.0 | 2.22× faster |
| frombuffer | 1,024 elements | 284.5 | 127.5 | 2.23× faster |
| Array method: copy | 3 elements | 274.5 | 123.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,600.0 | 4,300.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 850.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,950.0 | 11,600.0 | 2.24× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| bitwise or | 3 elements | 442.1 | 197.2 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,600.0 | 11,400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: greater | 512 × 3, float64 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 900.0 | 400.0 | 2.25× faster |
| integer subtract | 3 elements, int64 | 447.4 | 198.7 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,450.0 | 8,600.0 | 2.26× faster |
| isinf | 1,024 elements | 723.5 | 319.5 | 2.26× faster |
| integer maximum | 1,024 elements, int64 | 809.7 | 357.5 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,950.0 | 860.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,400.0 | 11,200.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,450.0 | 11,200.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,600.0 | 11,200.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| cumprod | 1,024 elements | 5,691.5 | 2,486.6 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,300.0 | 2,750.0 | 2.29× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,650.0 | 720.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 505.0 | 220.0 | 2.30× faster |
| dot | 1,024 elements | 830.5 | 361.4 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| integer power | 3 elements, int64 | 422.5 | 182.8 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| integer pow | 3 elements, int64 | 422.6 | 182.7 | 2.31× faster |
| integer equal | 3 elements, int64 | 401.2 | 173.3 | 2.32× faster |
| frombuffer | 3 elements | 287.5 | 124.0 | 2.32× faster |
| Array method: astype | 3 elements | 371.3 | 160.0 | 2.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,550.0 | 2.32× faster |
| integer not equal | 3 elements, int64 | 431.6 | 185.6 | 2.33× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,178.5 | 506.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 1d | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer mod | 3 elements, int64 | 445.0 | 190.2 | 2.34× faster |
| integer remainder | 3 elements, int64 | 443.9 | 189.5 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,600.0 | 2.34× faster |
| integer equal | 1,024 elements, int64 | 731.9 | 311.8 | 2.35× faster |
| integer less equal | 3 elements, int64 | 413.2 | 175.6 | 2.35× faster |
| floor | 3 elements | 391.6 | 166.3 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,650.0 | 700.0 | 2.36× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 520.0 | 220.0 | 2.36× faster |
| hypot | 3 elements | 422.9 | 178.9 | 2.36× faster |
| column stack | 1,024 elements | 3,480.5 | 1,468.5 | 2.37× faster |
| integer greater equal | 3 elements, int64 | 418.1 | 176.1 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| ceil | 3 elements | 392.9 | 165.2 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| floor divide | 1,024 elements | 14,946.0 | 6,250.0 | 2.39× faster |
| equal | 3 elements | 431.1 | 179.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,050.0 | 2,100.0 | 2.40× faster |
| rint | 3 elements | 417.5 | 173.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,350.0 | 7,200.0 | 2.41× faster |
| integer greater | 3 elements, int64 | 418.9 | 173.7 | 2.41× faster |
| inner | 1,024 elements | 1,012.0 | 419.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 8,400.0 | 2.42× faster |
| logical and | 3 elements | 428.6 | 177.3 | 2.42× faster |
| operator.matmul | 1,024 elements | 1,008.0 | 416.5 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| where(condition): 2d | 512 × 2 | 6,550.0 | 2,700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,900.0 | 5,300.0 | 2.43× faster |
| integer less | 3 elements, int64 | 417.2 | 171.3 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 665.4 | 273.2 | 2.44× faster |
| less equal | 3 elements | 438.5 | 180.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| copysign | 3 elements | 450.5 | 184.5 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| less | 3 elements | 433.8 | 177.4 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 473.7 | 193.7 | 2.45× faster |
| logical or | 1,024 elements | 1,589.9 | 649.5 | 2.45× faster |
| operator.left shift | 3 elements | 477.7 | 195.0 | 2.45× faster |
| greater equal | 3 elements | 441.8 | 180.3 | 2.45× faster |
| isfinite | 3 elements | 424.0 | 173.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| operator.right shift | 3 elements | 476.3 | 194.2 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,400.0 | 2.46× faster |
| greater | 3 elements | 435.8 | 177.1 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.greater equal | 1,024 elements, int64 | 854.3 | 345.9 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 449.7 | 181.9 | 2.47× faster |
| squared length | 1,024 elements | 863.4 | 348.2 | 2.48× faster |
| Output reuse: amin | 512 × 3, float64 | 15,895.0 | 6,405.0 | 2.48× faster |
| rint | 1,024 elements | 775.5 | 311.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| signbit | 3 elements | 405.0 | 162.0 | 2.50× faster |
| not equal | 3 elements | 453.3 | 181.0 | 2.50× faster |
| concatenate | 1,024 elements | 1,304.0 | 520.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 8,100.0 | 2.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,960.0 | 780.0 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,550.0 | 2.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| integer operator.less | 1,024 elements, int64 | 826.5 | 327.2 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,200.0 | 7,600.0 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,054.3 | 417.1 | 2.53× faster |
| squeeze | 1 × 16 × 64 | 373.0 | 147.5 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| sqrt out | 8 elements | 430.0 | 170.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 450.0 | 2.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,600.0 | 1,420.0 | 2.54× faster |
| operator.divmod | 3 elements | 1,176.8 | 463.8 | 2.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,350.0 | 1,320.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,050.0 | 7,100.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,750.0 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| sin | 3 elements | 392.6 | 154.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,500.0 | 10,000.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,500.0 | 4,900.0 | 2.55× faster |
| logical not | 1,024 elements | 1,183.9 | 463.9 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 461.4 | 180.3 | 2.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 428.2 | 167.3 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| minimum | 3 elements | 443.7 | 173.2 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| operator.floordiv | 3 elements | 477.3 | 185.9 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,100.0 | 5,100.0 | 2.57× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.5 | 155.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,700.0 | 10,000.0 | 2.57× faster |
| arccos | 3 elements | 399.8 | 155.5 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,500.0 | 6,800.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,000.0 | 9,700.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 10,000.0 | 2.58× faster |
| isnan | 3 elements | 391.0 | 151.5 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,550.0 | 600.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| copy | 3 elements | 534.5 | 206.5 | 2.59× faster |
| integer operator.greater | 1,024 elements, int64 | 852.3 | 329.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 860.0 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,150.0 | 1,600.0 | 2.59× faster |
| isinf | 3 elements | 428.5 | 165.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,200.0 | 9,700.0 | 2.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 857.1 | 329.8 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,015.0 | 390.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,550.0 | 7,500.0 | 2.61× faster |
| round.decimals | 3 elements | 2,787.0 | 1,069.0 | 2.61× faster |
| around.decimals | 3 elements | 2,752.5 | 1,055.5 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,850.0 | 9,900.0 | 2.61× faster |
| maximum | 3 elements | 436.9 | 167.3 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,500.0 | 6,700.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 650.0 | 2.62× faster |
| tan | 3 elements | 390.8 | 149.4 | 2.62× faster |
| bitwise invert | 3 elements | 381.7 | 145.8 | 2.62× faster |
| invert | 3 elements | 383.5 | 146.1 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,950.0 | 9,500.0 | 2.63× faster |
| cos | 3 elements | 385.9 | 146.8 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,995.0 | 1,137.5 | 2.63× faster |
| logical xor | 1,024 elements | 2,080.7 | 789.2 | 2.64× faster |
| reshape | 1,024 elements | 773.0 | 293.0 | 2.64× faster |
| shape | 1,024 elements | 233.5 | 88.5 | 2.64× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,100.0 | 9,500.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| atleast 2d | 1,024 elements | 560.0 | 211.5 | 2.65× faster |
| atleast 1d | 1,024 elements | 302.0 | 114.0 | 2.65× faster |
| Arguments: interp period | 512 elements | 20,800.0 | 7,850.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| transpose | 1 × 3 | 401.5 | 151.5 | 2.65× faster |
| integer maximum | 3 elements, int64 | 414.4 | 156.3 | 2.65× faster |
| Arguments: transpose axes | 512 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| integer not equal | 1,024 elements, int64 | 791.2 | 298.3 | 2.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 690.0 | 260.0 | 2.65× faster |
| atleast 2d | 3 elements | 562.0 | 211.5 | 2.66× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| atleast 1d | 3 elements | 300.5 | 113.0 | 2.66× faster |
| operator.xor | 3 elements | 473.4 | 178.0 | 2.66× faster |
| concatenate | 3 elements | 797.0 | 299.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 900.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 450.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 450.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 420.0 | 2.67× faster |
| shape | 3 elements | 233.5 | 87.5 | 2.67× faster |
| transpose | 16 × 64 | 402.0 | 150.5 | 2.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 935.0 | 350.0 | 2.67× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,470.0 | 550.0 | 2.67× faster |
| bitwise not | 3 elements | 382.3 | 143.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 415.0 | 154.9 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| nonzero | 3 elements | 608.0 | 226.5 | 2.68× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 476.2 | 177.1 | 2.69× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,400.0 | 1,630.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| integer operator.bitwise and | 3 elements, int64 | 472.9 | 175.1 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,850.0 | 2.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 595.0 | 220.0 | 2.70× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 565.0 | 2.71× faster |
| integer operator.negative | 1,024 elements, int64 | 756.1 | 279.1 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| fmin | 3 elements | 479.5 | 176.5 | 2.72× faster |
| Array method: flatten | 1,024 elements | 479.0 | 176.1 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| integer operator.bitwise or | 3 elements, int64 | 480.8 | 176.5 | 2.72× faster |
| fmax | 3 elements | 471.0 | 172.5 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 380.0 | 2.74× faster |
| squared distance | 1,024 elements | 1,886.7 | 689.3 | 2.74× faster |
| result type | 1,024 elements | 216.2 | 78.9 | 2.74× faster |
| result type | 3 elements | 216.2 | 78.7 | 2.75× faster |
| count nonzero | 3 elements | 305.0 | 111.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| integer abs | 3 elements, int64 | 393.7 | 143.1 | 2.75× faster |
| diagonal | 32 × 32 | 740.5 | 269.0 | 2.75× faster |
| integer operator.power | 3 elements, int64 | 448.7 | 162.7 | 2.76× faster |
| integer absolute | 3 elements, int64 | 374.8 | 135.8 | 2.76× faster |
| bincount | 3 elements | 427.0 | 154.5 | 2.76× faster |
| Array method: copy | 1,024 elements | 523.1 | 188.9 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| diagonal | 1 × 3 | 739.5 | 266.5 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| integer negative | 3 elements, int64 | 388.8 | 139.7 | 2.78× faster |
| interp.unordered | 1,024 elements | 42,777.0 | 15,365.0 | 2.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 780.0 | 280.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| isnan | 1,024 elements | 676.0 | 241.5 | 2.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: not equal | 512 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| add | 1,024 elements | 765.1 | 272.9 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 1,800.0 | 2.81× faster |
| where(condition): 2d | 8 × 2 | 815.0 | 290.0 | 2.81× faster |
| sign | 3 elements | 417.0 | 148.0 | 2.82× faster |
| Arguments: astype dtype | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| positive | 3 elements | 386.2 | 136.1 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,550.0 | 2.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| divide | 3 elements | 410.6 | 143.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| in-place power | 1,024 elements | 1,300.0 | 450.0 | 2.89× faster |
| integer positive | 3 elements, int64 | 386.0 | 133.3 | 2.90× faster |
| integer operator.remainder | 3 elements, int64 | 491.4 | 169.5 | 2.90× faster |
| unravel index | 3 elements | 954.0 | 329.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| Array protocol: contains | 1,024 int64 elements | 2,280.4 | 786.2 | 2.90× faster |
| square | 1,024 elements | 767.0 | 264.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,600.0 | 2.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,275.0 | 780.0 | 2.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 823.4 | 282.1 | 2.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 970.0 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 458.1 | 156.6 | 2.93× faster |
| true divide | 3 elements | 411.3 | 140.6 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 461.5 | 157.7 | 2.93× faster |
| integer operator.greater | 3 elements, int64 | 463.8 | 158.4 | 2.93× faster |
| integer operator.not equal | 3 elements, int64 | 461.5 | 157.3 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.equal | 1,024 elements, int64 | 821.5 | 279.6 | 2.94× faster |
| absolute | 3 elements | 399.3 | 135.8 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 1,900.0 | 2.95× faster |
| random.rand | 1,024 elements | 6,950.0 | 2,356.0 | 2.95× faster |
| abs | 3 elements | 400.8 | 135.4 | 2.96× faster |
| bitwise xor | 1,024 elements | 1,031.2 | 348.1 | 2.96× faster |
| reshape | 3 elements | 787.5 | 265.5 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,050.0 | 1,700.0 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 466.8 | 156.9 | 2.98× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,310.0 | 440.0 | 2.98× faster |
| empty like | 1,024 elements | 451.5 | 151.5 | 2.98× faster |
| sqrt | 3 elements | 382.6 | 128.3 | 2.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,476.5 | 495.0 | 2.98× faster |
| 2D vector absolute value | pre-existing rows | 402.0 | 134.7 | 2.98× faster |
| 3D vector absolute value | pre-existing rows | 397.9 | 133.0 | 2.99× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,250.0 | 1,420.0 | 2.99× faster |
| integer operator.less | 3 elements, int64 | 464.1 | 155.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 400.0 | 3.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,340.0 | 780.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,410.0 | 470.0 | 3.00× faster |
| array equal | 3 elements | 1,373.5 | 456.5 | 3.01× faster |
| Arguments: bincount weights | 8 elements | 665.0 | 220.0 | 3.02× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,750.0 | 3.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,500.0 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 1,400.0 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| Array method: prod | 3 elements | 730.0 | 238.5 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| bitwise and | 1,024 elements | 1,065.3 | 346.5 | 3.07× faster |
| Array method: sum | 1,024 elements | 888.3 | 288.7 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,950.0 | 3.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,080.0 | 1,000.0 | 3.08× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,750.0 | 3.09× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| integer operator.positive | 3 elements, int64 | 452.6 | 146.4 | 3.09× faster |
| negative | 3 elements | 411.0 | 132.8 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 450.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: index range | 512 × 3, float64 | 29,775.0 | 9,550.0 | 3.12× faster |
| linspace: dtype=bool | 512 samples | 7,205.0 | 2,310.0 | 3.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,250.0 | 400.0 | 3.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,250.0 | 400.0 | 3.12× faster |
| where | 1,024 elements | 2,191.8 | 701.1 | 3.13× faster |
| flip | 3 elements | 481.5 | 154.0 | 3.13× faster |
| arange | 3 elements | 441.0 | 140.9 | 3.13× faster |
| flip | 1,024 elements | 484.0 | 154.5 | 3.13× faster |
| argmin | 1,024 elements | 1,321.0 | 421.5 | 3.13× faster |
| logical not | 3 elements | 391.3 | 124.8 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| integer operator.invert | 3 elements, int64 | 449.4 | 142.8 | 3.15× faster |
| fmin.different | 3 elements | 441.0 | 140.0 | 3.15× faster |
| around.decimals | 1,024 elements | 4,211.0 | 1,334.5 | 3.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,050.0 | 1,600.0 | 3.16× faster |
| linspace: dtype=float64 | 512 samples | 6,410.0 | 2,030.0 | 3.16× faster |
| bool | scalar 1,024 | 276.5 | 87.5 | 3.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,580.0 | 2,080.0 | 3.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,440.0 | 1,080.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,790.0 | 560.0 | 3.20× faster |
| vstack | 3 elements | 2,359.5 | 737.5 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| round.decimals | 1,024 elements | 4,335.5 | 1,354.5 | 3.20× faster |
| vstack | 1,024 elements | 3,113.0 | 971.5 | 3.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 770.0 | 240.0 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,200.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| integer divmod | 1,024 elements, int64 | 8,897.4 | 2,766.0 | 3.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,630.0 | 2,060.0 | 3.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,830.0 | 1,190.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 4,100.0 | 3.22× faster |
| bool | scalar 3 | 277.5 | 86.0 | 3.23× faster |
| divmod | 1,024 elements | 14,139.5 | 4,373.7 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| integer operator.negative | 3 elements, int64 | 443.3 | 137.0 | 3.24× faster |
| diag | 3 elements | 1,162.5 | 359.0 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,170.5 | 2,831.1 | 3.24× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,820.0 | 870.0 | 3.24× faster |
| vecdot | 1,024 elements | 960.0 | 296.0 | 3.24× faster |
| bitwise or | 1,024 elements | 1,139.0 | 351.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 605.5 | 186.5 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,600.0 | 3.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 975.5 | 299.0 | 3.26× faster |
| Output reuse: invert | 512 × 3, int64 | 1,175.0 | 360.0 | 3.26× faster |
| unique: return counts | 512 elements | 13,290.0 | 4,070.0 | 3.27× faster |
| Array method: prod | 1,024 elements | 1,930.5 | 591.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 1,500.0 | 3.27× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,795.0 | 2,080.0 | 3.27× faster |
| array equal | 1,024 elements | 2,021.5 | 617.5 | 3.27× faster |
| eye | 32 × 32 | 1,655.0 | 505.0 | 3.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,800.0 | 3.28× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| fliplr | 1,024 elements | 407.0 | 124.0 | 3.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,510.0 | 460.0 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 603.0 | 183.5 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,800.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 200.0 | 3.30× faster |
| linspace: dtype=int64 | 512 samples | 8,010.0 | 2,420.0 | 3.31× faster |
| integer subtract | 1,024 elements, int64 | 1,203.3 | 363.5 | 3.31× faster |
| Array method: min | 3 elements | 675.6 | 203.8 | 3.32× faster |
| operator.xor | 1,024 elements | 1,128.1 | 339.3 | 3.32× faster |
| Array method: all | 1,024 elements | 2,625.5 | 789.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: fromiter count | 512 Python integers | 8,900.0 | 2,670.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 4,100.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 1,600.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,203.6 | 357.9 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 4,100.0 | 3.37× faster |
| fliplr | 3 elements | 404.5 | 120.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,000.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,600.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 540.0 | 160.0 | 3.38× faster |
| moveaxis | 1 × 3 | 2,464.5 | 730.0 | 3.38× faster |
| copy | 1,024 elements | 906.5 | 268.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D vector unary plus | pre-existing rows | 415.8 | 122.7 | 3.39× faster |
| array equiv | 3 elements | 1,898.5 | 559.0 | 3.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 630.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 3,700.0 | 3.41× faster |
| diag | 32 elements | 1,539.5 | 451.5 | 3.41× faster |
| column stack | 3 elements | 2,196.0 | 643.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,600.0 | 3.42× faster |
| squeeze | 1 × 3 | 369.0 | 108.0 | 3.42× faster |
| isclose | 1,024 elements | 19,437.5 | 5,678.5 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,565.0 | 3,085.0 | 3.42× faster |
| Array method: max | 3 elements | 699.4 | 204.2 | 3.43× faster |
| linspace: retstep=True | 512 samples | 5,960.0 | 1,740.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 450.0 | 3.44× faster |
| random.uniform | 1,024 elements | 8,933.0 | 2,593.0 | 3.45× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,300.0 | 3.46× faster |
| 3D vector unary plus | pre-existing rows | 421.3 | 121.7 | 3.46× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 1,500.0 | 3.47× faster |
| ptp | 1,024 elements | 3,002.5 | 865.0 | 3.47× faster |
| eye | 2 × 2 | 1,285.5 | 370.0 | 3.47× faster |
| integer add | 1,024 elements, int64 | 1,076.1 | 309.2 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,080.0 | 310.0 | 3.48× faster |
| moveaxis | 16 × 64 | 2,478.5 | 711.0 | 3.49× faster |
| count nonzero | 1,024 elements | 1,029.5 | 295.0 | 3.49× faster |
| integer floor divide | 1,024 elements, int64 | 7,961.6 | 2,280.5 | 3.49× faster |
| fromiter | 1,024 elements | 17,285.5 | 4,942.5 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 600.0 | 3.50× faster |
| array equiv | 1,024 elements | 2,498.0 | 713.5 | 3.50× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,800.0 | 4,500.0 | 3.51× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,440.0 | 410.0 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 947.0 | 268.7 | 3.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 610.0 | 3.52× faster |
| Output reuse: clip | 8 × 3, float64 | 2,225.0 | 630.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,900.0 | 820.0 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,300.0 | 3.54× faster |
| integer multiply | 1,024 elements, int64 | 1,133.4 | 319.8 | 3.54× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 4,500.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,400.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,310.0 | 930.0 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,075.8 | 2,266.6 | 3.56× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,180.0 | 330.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 4,050.0 | 3.58× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,171.6 | 327.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 270.0 | 3.59× faster |
| 2D vector addition | indexed row, tuple as left operand | 920.9 | 256.2 | 3.59× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,330.0 | 370.0 | 3.59× faster |
| broadcast arrays | 1,024 elements | 1,296.0 | 360.5 | 3.60× faster |
| flatnonzero | 3 elements | 1,118.5 | 311.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 951.3 | 264.1 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 975.1 | 270.5 | 3.60× faster |
| allclose | 1,024 elements | 20,979.0 | 5,811.5 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 942.9 | 259.9 | 3.63× faster |
| distance | 1,024 elements | 2,656.1 | 732.1 | 3.63× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| 3D vector addition | indexed row, tuple as left operand | 978.7 | 269.2 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 921.8 | 253.4 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 947.3 | 260.4 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,200.0 | 3,900.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,550.0 | 700.0 | 3.64× faster |
| divmod | 3 elements | 1,162.0 | 318.9 | 3.64× faster |
| bincount | 1,024 elements | 1,555.5 | 426.5 | 3.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,430.0 | 940.0 | 3.65× faster |
| intp | scalar 3 | 312.0 | 85.5 | 3.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,460.0 | 400.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,050.0 | 3,300.0 | 3.65× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,190.7 | 325.7 | 3.66× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,874.0 | 8,976.3 | 3.66× faster |
| trace | 32 × 32 | 1,227.5 | 335.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 3,300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| int64 | scalar 1,024 | 315.5 | 86.0 | 3.67× faster |
| random.rand | 3 elements | 650.5 | 177.0 | 3.68× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,720.0 | 740.0 | 3.68× faster |
| sign | 1,024 elements | 1,597.5 | 434.3 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 955.4 | 259.7 | 3.68× faster |
| diff | 3 elements | 2,009.5 | 546.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 955.1 | 259.2 | 3.68× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,990.0 | 540.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,086.0 | 294.5 | 3.69× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,840.0 | 770.0 | 3.69× faster |
| 3D vector negation | pre-existing rows | 429.7 | 116.5 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,600.0 | 3.69× faster |
| 2D vector negation | pre-existing rows | 432.4 | 117.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 917.4 | 248.1 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| take | 3 elements | 1,008.0 | 272.0 | 3.71× faster |
| intp | scalar 1,024 | 317.0 | 85.5 | 3.71× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,080.0 | 830.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,850.0 | 4,000.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| int64 | scalar 3 | 316.5 | 85.0 | 3.72× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,746.0 | 468.5 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,300.0 | 3.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 185.0 | 3.73× faster |
| Arguments: index range | 8 × 3, float64 | 2,630.0 | 705.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 994.9 | 266.6 | 3.73× faster |
| Array protocol: iter | 1,024 int64 elements | 33,185.0 | 8,891.6 | 3.73× faster |
| bitwise invert | 1,024 elements | 1,020.1 | 273.3 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,950.0 | 3,200.0 | 3.73× faster |
| ix  | 1,024 elements | 2,169.3 | 580.7 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,900.0 | 3.74× faster |
| bitwise not | 1,024 elements | 1,025.6 | 274.4 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 989.7 | 264.7 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 988.5 | 264.3 | 3.74× faster |
| integer operator.absolute | 3 elements, int64 | 531.0 | 141.7 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| Array method: any | 3 elements | 1,513.5 | 403.5 | 3.75× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,540.0 | 410.0 | 3.76× faster |
| invert | 1,024 elements | 1,025.0 | 272.3 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 966.6 | 256.6 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,400.0 | 3,550.0 | 3.77× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 4,000.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 997.5 | 262.3 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,350.0 | 3,500.0 | 3.81× faster |
| amax | 1,024 elements | 1,601.9 | 419.1 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,500.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,960.0 | 510.0 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,550.0 | 1,700.0 | 3.85× faster |
| stack | 1,024 elements | 3,182.6 | 825.8 | 3.85× faster |
| cross | 1,024 × 3 | 27,896.5 | 7,237.5 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| linspace: endpoint=False | 512 samples | 5,225.0 | 1,350.0 | 3.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,300.0 | 2,400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,550.0 | 400.0 | 3.88× faster |
| ix  | 3 elements | 2,181.3 | 562.7 | 3.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,025.0 | 780.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,650.0 | 3.88× faster |
| unique: return index | 512 elements | 15,910.0 | 4,100.0 | 3.88× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| broadcast arrays | 3 elements | 1,301.0 | 334.0 | 3.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: sum | 512 × 3, float64 | 7,305.0 | 1,870.0 | 3.91× faster |
| Array protocol: iter | 3 int64 elements | 608.7 | 155.8 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 1,700.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,100.0 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,400.0 | 5,200.0 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| rollaxis | 16 × 64 | 719.0 | 182.5 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| isneginf | 1,024 elements | 2,342.0 | 592.5 | 3.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 2,500.0 | 3.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 5,100.0 | 3.96× faster |
| rollaxis | 1 × 3 | 719.0 | 181.5 | 3.96× faster |
| cumsum | 1,024 elements | 4,077.0 | 1,026.5 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,750.0 | 1,950.0 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,655.0 | 3,420.0 | 3.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 723.2 | 181.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,600.0 | 2,400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,320.0 | 330.0 | 4.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,480.0 | 370.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as right operand | 724.2 | 180.7 | 4.01× faster |
| arange | 1,024 elements | 818.0 | 203.7 | 4.02× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,175.0 | 790.0 | 4.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 5,200.0 | 4.02× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,190.0 | 1,540.0 | 4.02× faster |
| clip | 1,024 elements | 2,803.7 | 696.5 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,450.0 | 1,600.0 | 4.03× faster |
| Arguments: searchsorted right | 8 elements | 1,170.0 | 290.0 | 4.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,100.0 | 4.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,700.0 | 1,410.0 | 4.04× faster |
| integer operator.add | 1,024 elements, int64 | 1,161.1 | 286.7 | 4.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,050.0 | 1,000.0 | 4.05× faster |
| Output reuse: round | 512 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| amin | 1,024 elements | 1,619.2 | 399.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| rad2deg | 1,024 elements | 2,023.9 | 496.7 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,100.0 | 4.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 775.0 | 190.0 | 4.08× faster |
| trace | 1 × 3 | 1,201.5 | 294.0 | 4.09× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,700.0 | 660.0 | 4.09× faster |
| degrees | 1,024 elements | 2,033.7 | 496.6 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,350.0 | 3,500.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 3,000.0 | 4.10× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 190.0 | 4.11× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 180.0 | 4.11× faster |
| integer operator.invert | 1,024 elements, int64 | 1,150.9 | 279.4 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,100.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,950.0 | 2,400.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 763.7 | 184.2 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 2,000.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,300.0 | 2,000.0 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,700.0 | 890.0 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,150.0 | 3,400.0 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 762.9 | 183.2 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,500.0 | 360.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as left operand | 731.3 | 175.4 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| positive | 1,024 elements | 834.1 | 199.4 | 4.18× faster |
| identity | 2 × 2 | 1,728.0 | 413.0 | 4.18× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,300.0 | 310.0 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,140.0 | 4.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,425.0 | 1,050.0 | 4.21× faster |
| ravel multi index | 3 elements | 1,105.0 | 261.5 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 4,800.0 | 4.23× faster |
| 2D vector addition | existing row, tuple as left operand | 733.7 | 173.0 | 4.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 896.3 | 211.0 | 4.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,770.0 | 2,535.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.0 | 3,400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 800.0 | 4.25× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,855.0 | 670.0 | 4.26× faster |
| copysign | 1,024 elements | 2,845.5 | 667.5 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,400.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,900.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 1,300.0 | 4.27× faster |
| meshgrid | two 32-element vectors | 13,263.5 | 3,105.5 | 4.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,955.0 | 1,860.0 | 4.28× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,540.0 | 360.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| integer divide | 3 elements, int64 | 982.6 | 228.1 | 4.31× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 545.0 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 774.0 | 179.3 | 4.32× faster |
| 2D vector subtraction | existing row, tuple as right operand | 749.4 | 173.6 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,450.0 | 5,200.0 | 4.32× faster |
| identity | 32 × 32 | 2,271.0 | 525.5 | 4.32× faster |
| integer true divide | 3 elements, int64 | 989.0 | 228.5 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: take clip | 8 × 3, float64 | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 180.0 | 4.33× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,560.0 | 360.0 | 4.33× faster |
| full | 3 elements | 758.5 | 175.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,830.0 | 420.0 | 4.36× faster |
| searchsorted | 1,024 elements | 15,112.0 | 3,465.0 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 749.0 | 171.5 | 4.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,615.0 | 1,055.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,500.0 | 4,900.0 | 4.39× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 500.0 | 4.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,600.0 | 4,900.0 | 4.41× faster |
| full like | 3 elements | 1,029.0 | 232.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,100.0 | 4.43× faster |
| diff | 1,024 elements | 2,993.5 | 675.5 | 4.43× faster |
| 3D vector addition | existing row, tuple as left operand | 775.2 | 174.7 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,755.0 | 1,070.0 | 4.44× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,800.0 | 2,200.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| vecdot | 3 elements | 832.0 | 186.0 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 4,800.0 | 4.48× faster |
| expand dims | 3 elements | 1,481.0 | 329.5 | 4.49× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 467.5 | 104.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,600.0 | 4,800.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,550.0 | 5,000.0 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,650.0 | 5,000.0 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| outer | 1,024 elements | 16,577.0 | 3,645.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 4,900.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,850.0 | 4,800.0 | 4.55× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 730.0 | 160.0 | 4.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 620.0 | 4.56× faster |
| Output reuse: prod | 512 × 3, float64 | 6,575.0 | 1,440.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.0 | 4,900.0 | 4.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,380.0 | 520.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,200.0 | 4.58× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,335.0 | 1,590.0 | 4.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 1,300.0 | 4.62× faster |
| broadcast to | 3 elements | 2,301.0 | 498.5 | 4.62× faster |
| integer positive | 1,024 elements, int64 | 940.3 | 203.7 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,900.0 | 410.0 | 4.63× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,900.0 | 410.0 | 4.63× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,750.0 | 4,900.0 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 819.4 | 176.4 | 4.65× faster |
| expand dims | 1,024 elements | 1,528.0 | 328.5 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,900.0 | 4,700.0 | 4.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 3D vector subtraction | existing row, tuple as right operand | 829.5 | 177.7 | 4.67× faster |
| interp | 3 elements | 1,018.5 | 217.5 | 4.68× faster |
| Arguments: std ddof | 512 × 3, float64 | 27,275.0 | 5,810.0 | 4.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,410.0 | 300.0 | 4.70× faster |
| linalg.det | 32 × 32 | 10,213.0 | 2,171.8 | 4.70× faster |
| interp.unordered | 3 elements | 950.5 | 202.0 | 4.71× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,600.0 | 340.0 | 4.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,010.0 | 2,125.0 | 4.71× faster |
| stack | 3 elements | 2,432.0 | 515.9 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| broadcast to | 1,024 elements | 2,453.0 | 518.5 | 4.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,230.0 | 470.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: std | 512 × 3, float64 | 27,480.0 | 5,770.0 | 4.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.0 | 4,850.0 | 4.76× faster |
| full like | 1,024 elements | 1,305.5 | 274.0 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| isposinf | 1,024 elements | 2,875.5 | 602.5 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,650.0 | 1,600.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| Output reuse: var | 512 × 3, float64 | 27,265.0 | 5,690.0 | 4.79× faster |
| all | 1,024 elements | 3,473.1 | 724.0 | 4.80× faster |
| broadcast shapes | 1,024 elements | 1,353.0 | 282.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,200.0 | 1,500.0 | 4.80× faster |
| broadcast shapes | 3 elements | 1,337.5 | 278.5 | 4.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 867.2 | 180.5 | 4.80× faster |
| matmul | 3 elements | 901.5 | 187.4 | 4.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 845.6 | 175.4 | 4.82× faster |
| determinant | 32 × 32 | 10,458.7 | 2,167.7 | 4.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.0 | 4,600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| prod | 1,024 elements | 2,576.5 | 531.5 | 4.85× faster |
| repeat | 3 elements | 966.0 | 199.0 | 4.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,850.0 | 4,500.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 4,400.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,725.0 | 1,980.0 | 4.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,340.0 | 680.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| Arguments: take clip | 512 × 3, float64 | 7,140.0 | 1,450.0 | 4.92× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,125.0 | 1,650.0 | 4.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,300.0 | 670.0 | 4.93× faster |
| integer operator.positive | 1,024 elements, int64 | 1,047.4 | 212.6 | 4.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,400.0 | 4.93× faster |
| around | 1,024 elements | 1,708.5 | 346.0 | 4.94× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,170.0 | 640.0 | 4.95× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,253.5 | 655.5 | 4.96× faster |
| nonzero | 1,024 elements | 4,582.0 | 918.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 836.4 | 167.1 | 5.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,550.0 | 2,300.0 | 5.02× faster |
| Arguments: var correction | 512 × 3, float64 | 28,650.0 | 5,690.0 | 5.04× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,730.0 | 5,900.0 | 5.04× faster |
| full | 1,024 elements | 1,070.0 | 211.5 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,250.0 | 1,430.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,500.0 | 2,850.0 | 5.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,310.0 | 650.0 | 5.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,630.0 | 320.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,600.0 | 1,490.0 | 5.10× faster |
| searchsorted | 3 elements | 1,031.0 | 202.0 | 5.10× faster |
| flatnonzero | 1,024 elements | 5,090.5 | 997.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 4,100.0 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: std correction | 512 × 3, float64 | 29,600.0 | 5,770.0 | 5.13× faster |
| Output reuse: stack | 512 × 3, float64 | 7,295.0 | 1,420.0 | 5.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 430.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 350.0 | 5.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,250.0 | 5,860.0 | 5.16× faster |
| Array protocol: repr | 1,024 int64 elements | 32,306.0 | 6,253.3 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,700.0 | 4,000.0 | 5.17× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,200.0 | 1,775.0 | 5.18× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 885.3 | 170.5 | 5.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,340.0 | 5,640.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,200.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| hstack | 1,024 elements | 2,405.4 | 460.7 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,900.0 | 1,700.0 | 5.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,854.0 | 543.5 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 1,250.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 1,150.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,500.0 | 1,600.0 | 5.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,500.0 | 1,600.0 | 5.31× faster |
| where | 3 elements | 956.4 | 179.4 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,650.0 | 5.36× faster |
| indices | 32 × 32 | 3,846.0 | 717.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,100.0 | 950.0 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,400.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| round | 1,024 elements | 1,586.2 | 292.2 | 5.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 3,900.0 | 5.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| integer operator.true divide | 3 elements, int64 | 1,031.1 | 188.6 | 5.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,150.0 | 4,600.0 | 5.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 490.0 | 5.47× faster |
| hypot | 1,024 elements | 5,333.6 | 969.8 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,845.0 | 1,060.0 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 3,800.0 | 5.53× faster |
| meshgrid | two 3-element vectors | 11,691.0 | 2,109.0 | 5.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,610.0 | 650.0 | 5.55× faster |
| Array method: sum | 3 elements | 615.9 | 110.3 | 5.58× faster |
| argmax | 3 elements | 1,061.5 | 190.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,740.0 | 310.0 | 5.61× faster |
| zeros like: dtype=bool | 8 elements | 1,180.0 | 210.0 | 5.62× faster |
| 2D vector cross product | pre-existing rows | 457.8 | 81.4 | 5.62× faster |
| argmin | 3 elements | 1,083.5 | 192.5 | 5.63× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,065.0 | 12,975.0 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 3,800.0 | 5.63× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,400.0 | 780.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| interp | 1,024 elements | 7,817.5 | 1,383.0 | 5.65× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,230.0 | 12,935.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| right shift | 1,024 elements | 1,908.4 | 335.7 | 5.68× faster |
| fabs | 1,024 elements | 2,556.5 | 449.5 | 5.69× faster |
| take | 1,024 elements | 4,517.5 | 793.5 | 5.69× faster |
| split | 1,024 elements | 7,306.0 | 1,281.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 1,200.0 | 5.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 550.0 | 5.73× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,750.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 2,800.0 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 2,800.0 | 5.75× faster |
| array split | 1,024 elements | 6,638.0 | 1,153.0 | 5.76× faster |
| integer operator.matmul | 3 elements, int64 | 978.9 | 169.9 | 5.76× faster |
| sum | 1,024 elements | 1,698.2 | 293.3 | 5.79× faster |
| random.randint | 1,024 elements | 11,862.0 | 2,047.0 | 5.79× faster |
| left shift | 1,024 elements | 1,578.3 | 272.2 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,400.0 | 4,200.0 | 5.81× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 800.0 | 5.81× faster |
| in-place bitwise xor | 1,024 elements | 1,750.0 | 300.0 | 5.83× faster |
| argsort | 3 elements, non-monotonic | 1,261.0 | 215.5 | 5.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,700.0 | 5.85× faster |
| Arguments: unique equal nan | 512 elements | 14,960.0 | 2,540.0 | 5.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.0 | 760.0 | 5.89× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,525.0 | 10,935.0 | 5.90× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,600.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,900.0 | 1,500.0 | 5.93× faster |
| Output reuse: mean | 512 × 3, float64 | 10,565.0 | 1,780.0 | 5.94× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,340.0 | 560.0 | 5.96× faster |
| array split | 3 elements | 5,835.5 | 978.0 | 5.97× faster |
| around | 3 elements | 1,187.0 | 198.0 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| split | 3 elements | 6,504.0 | 1,079.0 | 6.03× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,135.0 | 3,500.0 | 6.04× faster |
| array | 1,024 elements | 35,858.0 | 5,912.1 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 1,200.0 | 6.08× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,325.0 | 2,190.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,900.0 | 800.0 | 6.13× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,555.0 | 11,355.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,600.0 | 1,400.0 | 6.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,630.0 | 2,205.0 | 6.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,520.0 | 730.0 | 6.19× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,857.5 | 622.5 | 6.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,410.0 | 710.0 | 6.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,800.0 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,713.5 | 592.5 | 6.27× faster |
| Array method: all | 3 elements | 1,344.6 | 214.5 | 6.27× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,650.0 | 1,060.0 | 6.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 900.0 | 6.28× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,060.0 | 2,080.0 | 6.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,700.0 | 6.30× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,250.0 | 1,150.0 | 6.30× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,570.0 | 1,200.0 | 6.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,530.0 | 2,935.0 | 6.31× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 210.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Array method: mean | 3 elements | 2,354.0 | 370.5 | 6.35× faster |
| operator.right shift | 1,024 elements | 2,059.5 | 322.7 | 6.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,525.0 | 1,020.0 | 6.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,900.0 | 1,700.0 | 6.41× faster |
| radians | 1,024 elements | 2,021.5 | 314.8 | 6.42× faster |
| operator.left shift | 1,024 elements | 1,684.6 | 261.8 | 6.43× faster |
| deg2rad | 1,024 elements | 2,015.3 | 313.0 | 6.44× faster |
| operator.matmul | 3 elements | 912.0 | 141.5 | 6.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 1,100.0 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,050.0 | 1,400.0 | 6.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 2,600.0 | 6.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,800.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,200.0 | 3,100.0 | 6.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,600.0 | 3,000.0 | 6.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,850.0 | 585.0 | 6.58× faster |
| ones | 1,024 elements | 1,213.0 | 184.0 | 6.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,100.0 | 4,100.0 | 6.61× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,110.0 | 470.0 | 6.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| argwhere | 1,024 elements | 7,538.9 | 1,132.0 | 6.66× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,500.0 | 4,880.0 | 6.66× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,935.0 | 2,690.0 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,925.0 | 4,330.0 | 6.68× faster |
| Array method: any | 1,024 elements | 2,660.0 | 398.0 | 6.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 850.0 | 6.71× faster |
| Output reuse: round | 8 × 3, float64 | 1,140.0 | 170.0 | 6.71× faster |
| zeros like: dtype=float | 8 elements | 1,275.0 | 190.0 | 6.71× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,235.0 | 3,610.0 | 6.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,300.0 | 2,700.0 | 6.78× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,970.0 | 875.0 | 6.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,250.0 | 1,500.0 | 6.83× faster |
| ravel multi index | 1,024 elements | 6,198.0 | 905.0 | 6.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,480.0 | 2,680.0 | 6.90× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,005.0 | 580.0 | 6.91× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 160.0 | 6.94× faster |
| inner | 3 elements | 920.0 | 132.5 | 6.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,740.0 | 250.0 | 6.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,930.0 | 850.0 | 6.98× faster |
| ones like | 3 elements | 1,193.0 | 171.0 | 6.98× faster |
| Arguments: unique options | 512 elements | 33,120.0 | 4,740.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,550.0 | 790.0 | 7.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,710.0 | 670.0 | 7.03× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 10,825.0 | 1,537.5 | 7.04× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| indices | 2 × 2 | 2,496.0 | 342.0 | 7.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,820.0 | 660.0 | 7.30× faster |
| Output reuse: amin | 8 × 3, float64 | 2,420.0 | 330.0 | 7.33× faster |
| sin | 1,024 elements | 4,204.1 | 573.1 | 7.34× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 314,140.0 | 42,785.0 | 7.34× faster |
| zeros like: dtype=float | 512 elements | 1,470.0 | 200.0 | 7.35× faster |
| Output reuse: amax | 8 × 3, float64 | 2,440.0 | 330.0 | 7.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,000.0 | 7.40× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,743.5 | 2,391.0 | 7.42× faster |
| prod | 3 elements | 1,390.0 | 187.0 | 7.43× faster |
| cos | 1,024 elements | 4,242.0 | 568.4 | 7.46× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,110.0 | 415.0 | 7.49× faster |
| ones like | 1,024 elements | 1,563.0 | 208.5 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,000.0 | 3,200.0 | 7.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,730.0 | 230.0 | 7.52× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,032.5 | 2,777.0 | 7.57× faster |
| round | 3 elements | 1,107.8 | 146.2 | 7.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| Output reuse: sum | 8 × 3, float64 | 2,060.0 | 270.0 | 7.63× faster |
| zeros like: dtype=int | 512 elements | 1,605.0 | 210.0 | 7.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| ones | 3 elements | 920.4 | 119.1 | 7.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,810.0 | 620.0 | 7.76× faster |
| zeros like | 1,024 elements | 1,416.6 | 181.6 | 7.80× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,285.0 | 930.0 | 7.83× faster |
| Output reuse: prod | 8 × 3, float64 | 1,965.0 | 250.0 | 7.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,200.0 | 3,200.0 | 7.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,750.0 | 600.0 | 7.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,699.5 | 3,218.0 | 7.99× faster |
| ptp | 3 elements | 2,437.0 | 305.0 | 7.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,850.0 | 230.0 | 8.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,200.0 | 8.06× faster |
| mean | 1,024 elements | 3,177.0 | 393.0 | 8.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 350.0 | 8.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,370.0 | 900.0 | 8.19× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,010.0 | 610.0 | 8.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| cumsum | 3 elements | 1,533.0 | 185.5 | 8.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,870.0 | 225.0 | 8.31× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,910.0 | 350.0 | 8.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,700.0 | 440.0 | 8.41× faster |
| unique: return index | 8 elements | 5,395.0 | 640.0 | 8.43× faster |
| 2D vector dot product | pre-existing rows | 695.5 | 82.3 | 8.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,885.0 | 3,405.0 | 8.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,930.0 | 580.0 | 8.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,500.0 | 1,700.0 | 8.53× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,680.0 | 430.0 | 8.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,670.0 | 195.0 | 8.56× faster |
| hstack | 3 elements | 1,669.0 | 194.6 | 8.58× faster |
| clip | 3 elements | 2,078.7 | 241.4 | 8.61× faster |
| random.uniform | 3 elements | 1,964.0 | 228.0 | 8.61× faster |
| zeros like | 3 elements | 1,106.8 | 128.2 | 8.63× faster |
| repeat | 1,024 elements | 6,867.0 | 795.0 | 8.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,335.0 | 270.0 | 8.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 390.0 | 8.69× faster |
| 3D vector dot product | pre-existing rows | 713.8 | 82.0 | 8.70× faster |
| any | 3 elements | 2,232.5 | 256.0 | 8.72× faster |
| dot | 3 elements | 701.9 | 80.4 | 8.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| Arguments: interp period | 8 elements | 12,210.0 | 1,380.0 | 8.85× faster |
| linspace: dtype=int64 | 8 samples | 6,290.0 | 710.0 | 8.86× faster |
| linspace | 1,024 elements | 6,351.3 | 716.5 | 8.86× faster |
| isneginf | 3 elements | 1,458.0 | 164.0 | 8.89× faster |
| outer | 3 elements | 2,190.0 | 246.0 | 8.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 160.0 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,480.0 | 600.0 | 9.13× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,310.0 | 250.0 | 9.24× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,310.0 | 250.0 | 9.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,850.0 | 200.0 | 9.25× faster |
| tile | 1,024 elements | 3,357.0 | 361.5 | 9.29× faster |
| interp.periodic | 3 elements | 11,524.0 | 1,239.5 | 9.30× faster |
| diagflat | 32 elements | 4,899.5 | 525.0 | 9.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 350.0 | 9.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,485.0 | 580.0 | 9.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,600.0 | 800.0 | 9.50× faster |
| Output reuse: take | 8 × 3, float64 | 1,910.0 | 200.0 | 9.55× faster |
| Output reuse: all | 8 × 3, float64 | 2,305.0 | 240.0 | 9.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,500.0 | 9.67× faster |
| Output reuse: take | 512 × 3, float64 | 5,920.0 | 610.0 | 9.70× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,355.0 | 550.0 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 8,920.0 | 915.0 | 9.75× faster |
| amax | 3 elements | 1,366.6 | 139.9 | 9.77× faster |
| amin | 3 elements | 1,365.8 | 139.5 | 9.79× faster |
| std | 1,024 elements | 11,758.0 | 1,188.0 | 9.90× faster |
| Output reuse: any | 8 × 3, float64 | 2,390.0 | 240.0 | 9.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,050.0 | 2,500.0 | 10.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,050.0 | 1,600.0 | 10.03× faster |
| var | 1,024 elements | 11,006.0 | 1,094.0 | 10.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,095.0 | 1,990.0 | 10.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,020.0 | 200.0 | 10.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,265.0 | 2,000.0 | 10.13× faster |
| nansum | 1,024 elements, finite/NaN | 10,183.5 | 1,004.5 | 10.14× faster |
| linspace: dtype=float64 | 8 samples | 5,490.0 | 540.0 | 10.17× faster |
| diagflat | 3 elements | 4,431.0 | 434.0 | 10.21× faster |
| tan | 1,024 elements | 6,274.7 | 614.0 | 10.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,955.0 | 190.0 | 10.29× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,800.0 | 2,500.0 | 10.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 300.0 | 10.33× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,655.0 | 450.0 | 10.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,280.0 | 5,310.0 | 10.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,700.0 | 1,600.0 | 10.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,255.0 | 2,030.0 | 10.47× faster |
| sum | 3 elements | 1,402.0 | 133.3 | 10.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,600.0 | 10.62× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,815.0 | 5,245.0 | 10.64× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,390.0 | 600.0 | 10.65× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,170.0 | 390.0 | 10.69× faster |
| arccos | 1,024 elements | 6,523.4 | 609.1 | 10.71× faster |
| cumprod | 3 elements | 1,605.5 | 149.3 | 10.75× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,210.0 | 390.0 | 10.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,530.0 | 510.0 | 10.84× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,115.0 | 5,485.0 | 10.96× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,525.0 | 5,605.0 | 10.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,155.0 | 5,360.0 | 11.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 1,200.0 | 11.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,300.0 | 1,200.0 | 11.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,300.0 | 1,200.0 | 11.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 700.0 | 11.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 1,200.0 | 11.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,900.0 | 4,700.0 | 11.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,250.0 | 4,600.0 | 11.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,580.0 | 5,220.0 | 11.41× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,070.0 | 5,175.0 | 11.41× faster |
| linspace: dtype=bool | 8 samples | 6,300.0 | 550.0 | 11.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,545.0 | 5,185.0 | 11.48× faster |
| squared length | 3 elements | 802.7 | 69.8 | 11.50× faster |
| unique: axis=0, return counts | 512 × 2 | 229,610.0 | 19,910.0 | 11.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 400.0 | 11.75× faster |
| 3D vector squared length | pre-existing rows | 780.1 | 66.1 | 11.80× faster |
| isposinf | 3 elements | 1,882.5 | 159.5 | 11.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 29,110.0 | 2,445.0 | 11.91× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,910.0 | 160.0 | 11.94× faster |
| 2D vector squared length | pre-existing rows | 787.6 | 65.7 | 11.99× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,420.0 | 200.0 | 12.10× faster |
| mean | 3 elements | 2,712.5 | 222.5 | 12.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,200.0 | 1,000.0 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,650.0 | 1,200.0 | 12.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,950.0 | 2,200.0 | 12.25× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,550.0 | 2,000.0 | 12.28× faster |
| unique: axis=0, return index | 512 × 2 | 250,260.0 | 20,340.0 | 12.30× faster |
| linspace: retstep=True | 8 samples | 5,055.0 | 410.0 | 12.33× faster |
| unravel index | 1,024 elements | 15,308.0 | 1,240.5 | 12.34× faster |
| linspace: endpoint=False | 8 samples | 4,705.0 | 380.0 | 12.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,470.0 | 280.0 | 12.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,625.0 | 210.0 | 12.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 1,000.0 | 12.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 1,150.0 | 12.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 265,210.0 | 20,970.0 | 12.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,000.0 | 1,800.0 | 12.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,850.0 | 300.0 | 12.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,110.0 | 550.0 | 12.93× faster |
| any | 1,024 elements | 3,359.5 | 256.0 | 13.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,610.0 | 270.0 | 13.37× faster |
| tile | 3 elements | 2,718.0 | 202.5 | 13.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,150.0 | 1,250.0 | 13.72× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,720.0 | 270.0 | 13.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,465.0 | 250.0 | 13.86× faster |
| 3D vector distance | pre-existing rows | 1,979.6 | 141.3 | 14.01× faster |
| 2D vector distance | pre-existing rows | 2,013.1 | 141.9 | 14.19× faster |
| all | 3 elements | 2,142.8 | 150.6 | 14.23× faster |
| 2D vector length (norm) | pre-existing rows | 1,333.9 | 93.1 | 14.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,400.0 | 1,700.0 | 14.35× faster |
| 3D vector length (norm) | pre-existing rows | 1,353.8 | 94.1 | 14.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,765.0 | 1,790.0 | 14.39× faster |
| linalg.norm | 3 elements | 1,327.9 | 92.1 | 14.42× faster |
| 3D vector squared distance | pre-existing rows | 1,278.1 | 88.0 | 14.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,475.0 | 4,020.0 | 14.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,482.5 | 640.5 | 14.80× faster |
| random.seed | seed value | 1,393.5 | 94.0 | 14.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,330.0 | 3,990.0 | 14.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 900.0 | 14.89× faster |
| roll | 1,024 elements | 8,056.5 | 537.0 | 15.00× faster |
| 2D vector squared distance | pre-existing rows | 1,282.4 | 85.4 | 15.02× faster |
| distance | 3 elements | 2,125.4 | 141.2 | 15.05× faster |
| squared distance | 3 elements | 1,293.6 | 85.7 | 15.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,085.0 | 3,840.0 | 15.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,995.0 | 3,815.0 | 15.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| argwhere | 3 elements | 2,404.2 | 152.6 | 15.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,105.0 | 260.0 | 15.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,450.0 | 850.0 | 15.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,030.0 | 190.0 | 15.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 300.0 | 16.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| random.randint | 3 elements | 4,559.0 | 283.0 | 16.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 800.0 | 16.25× faster |
| in-place mod | 1,024 elements | 9,800.0 | 600.0 | 16.33× faster |
| Output reuse: mean | 8 × 3, float64 | 4,450.0 | 270.0 | 16.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 800.0 | 16.56× faster |
| Output reuse: var | 8 × 3, float64 | 10,730.0 | 640.0 | 16.77× faster |
| linalg.det | 3 × 3 | 2,820.1 | 166.3 | 16.96× faster |
| determinant | 3 × 3 | 2,817.1 | 165.9 | 16.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,650.0 | 800.0 | 17.06× faster |
| unique | 1,024 elements | 13,556.0 | 792.6 | 17.10× faster |
| normalize | 3 elements | 2,208.6 | 127.5 | 17.32× faster |
| 3D vector normalization | pre-existing rows | 2,270.8 | 130.2 | 17.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| Output reuse: any | 512 × 3, float64 | 8,600.0 | 490.0 | 17.55× faster |
| 2D vector normalization | pre-existing rows | 2,257.1 | 128.3 | 17.59× faster |
| nanmax | 3 elements, finite/NaN | 2,788.0 | 158.0 | 17.65× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,530.0 | 200.0 | 17.65× faster |
| roll | 3 elements | 7,331.0 | 412.5 | 17.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| unique: return counts | 8 elements | 9,835.0 | 540.0 | 18.21× faster |
| nanmin | 3 elements, finite/NaN | 2,842.0 | 155.5 | 18.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 750.0 | 18.80× faster |
| Output reuse: std | 8 × 3, float64 | 11,445.0 | 600.0 | 19.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,700.0 | 600.0 | 19.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,205.0 | 2,970.0 | 19.60× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,990.0 | 3,730.0 | 20.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,250.0 | 600.0 | 20.42× faster |
| linspace | 3 elements | 5,036.3 | 246.4 | 20.44× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 72,395.0 | 3,540.0 | 20.45× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,450.0 | 600.0 | 20.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,515.0 | 210.0 | 21.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,090.0 | 2,560.0 | 21.52× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,830.0 | 270.0 | 21.59× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,305.0 | 2,510.0 | 21.64× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,025.0 | 740.0 | 21.66× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,835.0 | 860.0 | 21.90× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,525.0 | 3,630.0 | 21.91× faster |
| Arguments: var correction | 8 × 3, float64 | 12,570.0 | 560.0 | 22.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,650.0 | 600.0 | 22.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,075.0 | 530.0 | 22.78× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,110.0 | 2,500.0 | 22.84× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,800.0 | 600.0 | 23.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,120.0 | 3,480.0 | 23.31× faster |
| Array protocol: contains | 3 int64 elements | 1,654.2 | 70.5 | 23.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,495.0 | 700.0 | 23.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| Arguments: unique equal nan | 8 elements | 11,195.0 | 450.0 | 24.88× faster |
| nansum | 3 elements, finite/NaN | 4,384.5 | 169.0 | 25.94× faster |
| Arguments: unique options | 8 elements | 20,920.0 | 780.0 | 26.82× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,680.0 | 460.0 | 27.57× faster |
| unique | 3 elements | 7,500.0 | 259.6 | 28.89× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,555.0 | 430.0 | 29.20× faster |
| Arguments: std correction | 8 × 3, float64 | 13,210.0 | 420.0 | 31.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,210.0 | 400.0 | 33.02× faster |
| isclose | 3 elements | 14,753.0 | 417.5 | 35.34× faster |
| std | 3 elements | 9,878.0 | 234.5 | 42.12× faster |
| unique: axis=0, return index | 8 × 2 | 32,210.0 | 630.0 | 51.13× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 50,525.0 | 930.0 | 54.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,705.0 | 890.0 | 56.97× faster |
| var | 3 elements | 9,334.0 | 163.0 | 57.26× faster |
| allclose | 3 elements | 16,967.0 | 280.5 | 60.49× faster |
| unique: axis=0, return counts | 8 × 2 | 39,280.0 | 630.0 | 62.35× faster |
| cross | 3 elements | 17,071.0 | 136.5 | 125.06× faster |
| 3D vector cross product | pre-existing rows | 17,569.5 | 133.8 | 131.31× faster |
| Array protocol: repr | 3 int64 elements | 21,421.0 | 104.6 | 204.79× faster |
| coplanar | 4 points | 22,671.0 | 70.5 | 321.57× faster |
| coplanar | 1,024 points | 1,377,634.0 | 2,088.5 | 659.63× faster |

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
