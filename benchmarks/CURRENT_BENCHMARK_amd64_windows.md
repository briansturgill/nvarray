# nvarray full benchmark (amd64, windows)

**2026-12-16 15:53 Mountain Standard Time** · **4046 benchmark measurements** · **2023 NumPy comparisons**

nvarray faster than NumPy: **2013/2023**
Median nvarray vs NumPy: **3.58× faster** · Average nvarray vs NumPy: **5.72× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 91.5 | 188.5 | 2.06× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 31,405.0 | 51,026.0 | 1.62× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 31,407.0 | 36,845.5 | 1.17× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 59,258.5 | 66,482.0 | 1.12× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 97.5 | 1.04× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 18,505.0 | 18,870.0 | 1.02× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,090.0 | 25,510.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 89.0 | 90.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.0 | 1.01× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: log1p | 512 × 3, float64 | 10,340.0 | 10,330.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.7 | 51.2 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 52.9 | 51.7 | 1.02× faster |
| Array method: tobytes | 3 elements | 102.3 | 98.2 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| arcsinh | 1,024 elements | 18,708.5 | 17,338.5 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 253.3 | 233.5 | 1.08× faster |
| Array method: tolist | 3 elements | 136.9 | 125.2 | 1.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,585.0 | 7,850.0 | 1.09× faster |
| exp | 1,024 elements | 5,371.5 | 4,910.0 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,950.0 | 7,230.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,279.5 | 5,694.5 | 1.10× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,355.0 | 25,690.0 | 1.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,780.0 | 11,520.0 | 1.11× faster |
| sin out | 512 elements | 2,925.0 | 2,630.0 | 1.11× faster |
| Output reuse: log | 512 × 3, float64 | 7,970.0 | 7,160.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,359.0 | 80,261.5 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,490.0 | 8,515.0 | 1.11× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,540.0 | 8,550.0 | 1.12× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,645.0 | 12,190.0 | 1.12× faster |
| log2 | 1,024 elements | 9,211.5 | 8,209.5 | 1.12× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,930.0 | 8,840.0 | 1.12× faster |
| arcsin | 1,024 elements | 6,781.0 | 6,001.0 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,895.0 | 6,980.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,812.0 | 68,431.0 | 1.14× faster |
| log1p | 1,024 elements | 7,951.5 | 6,987.5 | 1.14× faster |
| sinh | 1,024 elements | 8,859.0 | 7,761.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,861.0 | 15,500.5 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 333.7 | 288.1 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| log | 1,024 elements | 5,861.5 | 5,011.0 | 1.17× faster |
| log10 | 1,024 elements | 6,260.0 | 5,340.5 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,700.0 | 5,710.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 214.5 | 181.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,690.9 | 2,264.4 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,412.0 | 46,641.0 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,498.0 | 58,098.0 | 1.21× faster |
| arctan | 1,024 elements | 5,996.0 | 4,912.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 59,428.5 | 48,407.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 220.8 | 179.6 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 256.0 | 204.5 | 1.25× faster |
| Array method: transpose | 3 elements | 258.5 | 206.0 | 1.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,760.0 | 3,780.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,275.0 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,830.0 | 10,065.0 | 1.27× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,945.0 | 9,660.0 | 1.34× faster |
| Array method: reshape | 3 elements | 219.6 | 161.5 | 1.36× faster |
| Output reuse: sin | 512 × 3, float64 | 5,120.0 | 3,750.0 | 1.37× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.5 | 127.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,750.0 | 2,000.0 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 855.0 | 620.0 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 610.0 | 1.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 810.0 | 1.41× faster |
| float64 | scalar 1,024 | 129.0 | 91.5 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,346.2 | 2,362.3 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 420.0 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| float64 | scalar 3 | 130.5 | 90.5 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 380.0 | 1.45× faster |
| iterable | 1,024 elements | 130.5 | 88.5 | 1.47× faster |
| multiply | 3 elements | 424.5 | 285.0 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| iterable | 3 elements | 133.5 | 89.0 | 1.50× faster |
| add | 3 elements | 415.9 | 276.9 | 1.50× faster |
| floor | 1,024 elements | 707.1 | 467.6 | 1.51× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| power | 3 elements | 476.3 | 313.2 | 1.52× faster |
| pow | 3 elements | 477.3 | 313.8 | 1.52× faster |
| ceil | 1,024 elements | 712.0 | 465.1 | 1.53× faster |
| sqrt | 1,024 elements | 1,159.4 | 754.2 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| trunc | 1,024 elements | 779.0 | 499.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,938.4 | 2,452.9 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Output reuse: signbit | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 1,510.0 | 920.0 | 1.64× faster |
| mod | 3 elements | 457.4 | 277.9 | 1.65× faster |
| Array method: ravel | 3 elements | 152.2 | 92.0 | 1.65× faster |
| Array method: ravel | 1,024 elements | 151.4 | 91.5 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| fmin | 1,024 elements | 878.5 | 530.5 | 1.66× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,598.0 | 1,565.5 | 1.66× faster |
| subtract | 3 elements | 415.8 | 250.3 | 1.66× faster |
| minimum | 1,024 elements | 797.0 | 473.6 | 1.68× faster |
| remainder | 3 elements | 460.9 | 273.4 | 1.69× faster |
| linalg.norm | 1,024 elements | 1,447.2 | 858.3 | 1.69× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| fmax | 1,024 elements | 887.5 | 525.5 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| fmin.different | 1,024 elements | 842.0 | 497.0 | 1.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,375.0 | 14,970.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| empty | 3 elements | 187.1 | 110.0 | 1.70× faster |
| zeros | 3 elements | 191.8 | 112.6 | 1.70× faster |
| sqrt out | 512 elements | 1,005.0 | 590.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| integer divide | 1,024 elements, int64 | 2,760.7 | 1,601.7 | 1.72× faster |
| nvarray | 3 elements | 188.2 | 109.1 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,735.7 | 3,874.9 | 1.74× faster |
| maximum | 1,024 elements | 826.9 | 474.4 | 1.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,960.0 | 14,860.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,340.0 | 14,985.0 | 1.76× faster |
| isfinite | 1,024 elements | 739.0 | 420.0 | 1.76× faster |
| abs | 1,024 elements | 715.5 | 405.3 | 1.77× faster |
| divide | 1,024 elements | 987.7 | 558.4 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 1,081.0 | 610.8 | 1.77× faster |
| true divide | 1,024 elements | 993.6 | 560.7 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 3,605.0 | 2,016.7 | 1.79× faster |
| negative | 1,024 elements | 686.9 | 383.4 | 1.79× faster |
| greater | 1,024 elements | 703.9 | 392.1 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,701.5 | 1,491.6 | 1.81× faster |
| ndim | 3 elements | 209.5 | 115.5 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 600.0 | 1.82× faster |
| logical and | 1,024 elements | 1,530.4 | 841.9 | 1.82× faster |
| ndim | 1,024 elements | 210.0 | 115.5 | 1.82× faster |
| integer abs | 1,024 elements, int64 | 1,084.2 | 596.2 | 1.82× faster |
| greater equal | 1,024 elements | 708.5 | 389.2 | 1.82× faster |
| 2D vector addition | pre-existing rows | 463.2 | 253.7 | 1.83× faster |
| 3D vector addition | pre-existing rows | 470.0 | 257.0 | 1.83× faster |
| trunc | 3 elements | 428.0 | 234.0 | 1.83× faster |
| fabs | 3 elements | 405.0 | 220.0 | 1.84× faster |
| zeros | 1,024 elements | 337.4 | 183.0 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| floor divide | 3 elements | 454.2 | 246.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: remainder | 512 × 3, float64 | 21,555.0 | 11,620.0 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Array method: max | 1,024 elements | 923.0 | 494.6 | 1.87× faster |
| normalize | 1,024 elements | 3,048.5 | 1,629.1 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 462.9 | 246.9 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| interp.periodic | 1,024 elements | 50,122.0 | 26,694.5 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,739.1 | 1,457.7 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 3,120.0 | 1,660.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,015.0 | 540.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 2,100.0 | 1.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 680.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,124.8 | 593.4 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| empty like | 3 elements | 318.0 | 166.5 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 2,174.7 | 1,134.8 | 1.92× faster |
| fromiter | 3 elements | 603.0 | 314.0 | 1.92× faster |
| size | 3 elements | 255.5 | 133.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 467.6 | 243.2 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,174.9 | 1,128.0 | 1.93× faster |
| integer add | 3 elements, int64 | 426.5 | 220.6 | 1.93× faster |
| arcsinh | 3 elements | 482.0 | 249.0 | 1.94× faster |
| less | 1,024 elements | 701.8 | 362.1 | 1.94× faster |
| equal | 1,024 elements | 704.2 | 362.7 | 1.94× faster |
| size | 1,024 elements | 257.5 | 132.5 | 1.94× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,750.0 | 900.0 | 1.94× faster |
| subtract | 1,024 elements | 758.4 | 387.0 | 1.96× faster |
| integer minimum | 1,024 elements, int64 | 823.5 | 419.0 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 478.4 | 243.3 | 1.97× faster |
| absolute | 1,024 elements | 755.3 | 383.5 | 1.97× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 44,915.0 | 22,754.0 | 1.97× faster |
| Array method: min | 1,024 elements | 942.9 | 475.3 | 1.98× faster |
| mod | 1,024 elements | 14,886.0 | 7,477.2 | 1.99× faster |
| isscalar | 3 elements | 661.5 | 331.0 | 2.00× faster |
| remainder | 1,024 elements | 14,556.0 | 7,281.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,460.0 | 730.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 740.0 | 370.0 | 2.00× faster |
| nvarray | 1,024 elements | 327.3 | 163.6 | 2.00× faster |
| multiply | 1,024 elements | 774.1 | 385.3 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 476.9 | 237.2 | 2.01× faster |
| empty | 1,024 elements | 238.9 | 118.2 | 2.02× faster |
| frombuffer.writable | 1,024 elements | 259.0 | 128.0 | 2.02× faster |
| integer mod | 1,024 elements, int64 | 8,222.2 | 4,053.4 | 2.03× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,260.0 | 620.0 | 2.03× faster |
| logical xor | 3 elements | 421.4 | 207.3 | 2.03× faster |
| integer multiply | 3 elements, int64 | 428.0 | 210.5 | 2.03× faster |
| not equal | 1,024 elements | 687.8 | 338.2 | 2.03× faster |
| integer remainder | 1,024 elements, int64 | 8,196.3 | 4,019.6 | 2.04× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,535.0 | 750.0 | 2.05× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 400.0 | 2.05× faster |
| array | 3 elements | 374.5 | 182.5 | 2.05× faster |
| radians | 3 elements | 381.4 | 185.8 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,850.0 | 900.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 360.0 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,975.0 | 2,420.0 | 2.06× faster |
| sinh | 3 elements | 447.0 | 217.0 | 2.06× faster |
| signbit | 1,024 elements | 685.0 | 332.5 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,291.7 | 1,111.7 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 690.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| Array method: astype | 1,024 elements | 1,044.4 | 502.0 | 2.08× faster |
| arcsin | 3 elements | 438.0 | 210.5 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 5,767.4 | 2,771.0 | 2.08× faster |
| expm1 | 3 elements | 427.0 | 205.0 | 2.08× faster |
| less equal | 1,024 elements | 701.5 | 336.2 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 9,200.0 | 2.09× faster |
| arctan | 3 elements | 408.5 | 195.5 | 2.09× faster |
| deg2rad | 3 elements | 378.1 | 180.6 | 2.09× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,300.0 | 620.0 | 2.10× faster |
| Output reuse: abs | 512 × 3, float64 | 860.0 | 410.0 | 2.10× faster |
| pow | 1,024 elements | 17,605.0 | 8,392.1 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 9,200.0 | 2.10× faster |
| power | 1,024 elements | 17,579.5 | 8,379.6 | 2.10× faster |
| isscalar | 1,024 elements | 679.0 | 323.5 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 690.0 | 2.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,424.4 | 3,999.8 | 2.11× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,201.5 | 4,361.0 | 2.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 34,291.0 | 16,249.5 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 450.0 | 2.11× faster |
| right shift | 3 elements | 413.8 | 196.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 429.0 | 202.6 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,568.0 | 6,405.3 | 2.12× faster |
| log1p | 3 elements | 424.0 | 200.0 | 2.12× faster |
| left shift | 3 elements | 413.5 | 195.0 | 2.12× faster |
| frombuffer.writable | 3 elements | 261.0 | 123.0 | 2.12× faster |
| log2 | 3 elements | 446.5 | 210.0 | 2.13× faster |
| log10 | 3 elements | 446.0 | 209.5 | 2.13× faster |
| square | 3 elements | 414.0 | 194.0 | 2.13× faster |
| logical or | 3 elements | 427.9 | 200.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,130.0 | 1,460.0 | 2.14× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 9,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 9,250.0 | 2.15× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| log | 3 elements | 437.0 | 202.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 890.0 | 410.0 | 2.17× faster |
| operator.matmul | 1,024 elements | 961.0 | 442.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 8,500.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 453.0 | 206.9 | 2.19× faster |
| integer maximum | 1,024 elements, int64 | 823.0 | 375.4 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 12,150.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,300.0 | 8,300.0 | 2.20× faster |
| rad2deg | 3 elements | 381.0 | 172.6 | 2.21× faster |
| degrees | 3 elements | 383.9 | 173.9 | 2.21× faster |
| Arguments: fromiter count | 8 Python integers | 840.0 | 380.0 | 2.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| exp | 3 elements | 458.0 | 207.0 | 2.21× faster |
| matmul | 1,024 elements | 1,031.1 | 464.8 | 2.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| integer less equal | 1,024 elements, int64 | 806.8 | 362.7 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,950.0 | 12,100.0 | 2.23× faster |
| integer power | 3 elements, int64 | 424.2 | 190.4 | 2.23× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,720.0 | 1,220.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,200.0 | 8,600.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,800.0 | 12,000.0 | 2.23× faster |
| integer greater equal | 1,024 elements, int64 | 808.7 | 362.1 | 2.23× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,785.0 | 2,590.0 | 2.23× faster |
| argmax | 1,024 elements | 1,313.5 | 588.0 | 2.23× faster |
| Output reuse: add | 512 × 3, float64 | 1,050.0 | 470.0 | 2.23× faster |
| where(condition): 1d | 8 elements | 470.0 | 210.0 | 2.24× faster |
| arctan2 | 3 elements | 457.1 | 204.2 | 2.24× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 515.0 | 230.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 410.0 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 802.2 | 357.4 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,950.0 | 12,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| integer less | 1,024 elements, int64 | 803.9 | 356.9 | 2.25× faster |
| cumprod | 1,024 elements | 5,145.1 | 2,284.2 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 225.0 | 2.27× faster |
| integer pow | 3 elements, int64 | 427.9 | 188.6 | 2.27× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,930.0 | 850.0 | 2.27× faster |
| bitwise and | 3 elements | 411.8 | 181.3 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| dot | 1,024 elements | 822.4 | 360.5 | 2.28× faster |
| isinf | 1,024 elements | 724.0 | 317.0 | 2.28× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: amax | 512 × 3, float64 | 15,065.0 | 6,565.0 | 2.29× faster |
| integer negative | 1,024 elements, int64 | 672.9 | 292.9 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,300.0 | 8,400.0 | 2.30× faster |
| bitwise xor | 3 elements | 417.4 | 181.6 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,750.0 | 2,500.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 454.3 | 197.3 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,200.0 | 2.30× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 360.0 | 2.31× faster |
| integer less equal | 3 elements, int64 | 431.7 | 186.9 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer not equal | 3 elements, int64 | 426.2 | 184.2 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,240.0 | 1,400.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 4,450.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| Array method: copy | 3 elements | 304.3 | 130.9 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,650.0 | 2,000.0 | 2.33× faster |
| integer mod | 3 elements, int64 | 454.6 | 195.3 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer less | 3 elements, int64 | 432.3 | 185.2 | 2.33× faster |
| integer greater | 3 elements, int64 | 432.6 | 185.2 | 2.34× faster |
| bitwise or | 3 elements | 423.5 | 181.2 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 435.5 | 185.7 | 2.35× faster |
| floor divide | 1,024 elements | 14,697.0 | 6,262.2 | 2.35× faster |
| frombuffer | 3 elements | 272.5 | 116.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| where(condition): 2d | 8 × 2 | 800.0 | 340.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.0 | 11,200.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 700.0 | 2.36× faster |
| hypot | 3 elements | 423.1 | 179.4 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 1,800.0 | 2.36× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 473.7 | 200.4 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.0 | 11,200.0 | 2.37× faster |
| Array method: flatten | 3 elements | 304.8 | 128.7 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| frombuffer | 1,024 elements | 278.5 | 117.5 | 2.37× faster |
| random.rand | 3 elements | 685.5 | 289.0 | 2.37× faster |
| Array method: astype | 3 elements | 384.6 | 162.1 | 2.37× faster |
| integer divmod | 3 elements, int64 | 1,109.7 | 467.4 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: less equal | 512 × 3, float64 | 880.0 | 370.0 | 2.38× faster |
| Output reuse: amin | 512 × 3, float64 | 14,705.0 | 6,180.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,700.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 11,300.0 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 468.8 | 196.2 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 474.9 | 198.6 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,200.0 | 5,100.0 | 2.39× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,125.0 | 470.0 | 2.39× faster |
| where(condition): 1d | 512 elements | 2,300.0 | 960.0 | 2.40× faster |
| ceil | 3 elements | 391.8 | 163.5 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 443.2 | 184.6 | 2.40× faster |
| Output reuse: not equal | 512 × 3, float64 | 880.0 | 365.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| column stack | 1,024 elements | 3,549.5 | 1,470.5 | 2.41× faster |
| squeeze | 1 × 16 × 64 | 379.5 | 157.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| floor | 3 elements | 402.2 | 165.5 | 2.43× faster |
| logical and | 3 elements | 426.8 | 175.3 | 2.43× faster |
| Output reuse: negative | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| integer not equal | 1,024 elements, int64 | 777.1 | 317.8 | 2.45× faster |
| rint | 1,024 elements | 797.0 | 325.5 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 475.8 | 194.0 | 2.45× faster |
| greater | 3 elements | 432.9 | 176.5 | 2.45× faster |
| Arguments: transpose axes | 8 × 3, float64 | 540.0 | 220.0 | 2.45× faster |
| rint | 3 elements | 431.5 | 175.5 | 2.46× faster |
| Output reuse: concatenate | 8 × 3, float64 | 960.0 | 390.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,850.0 | 4,400.0 | 2.47× faster |
| not equal | 3 elements | 442.7 | 179.5 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: equal | 512 × 3, float64 | 890.0 | 360.0 | 2.47× faster |
| copy | 3 elements | 509.5 | 205.5 | 2.48× faster |
| logical or | 1,024 elements | 1,531.6 | 616.8 | 2.48× faster |
| less equal | 3 elements | 439.1 | 176.7 | 2.49× faster |
| isfinite | 3 elements | 418.0 | 168.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,200.0 | 4,900.0 | 2.49× faster |
| signbit | 3 elements | 420.0 | 168.5 | 2.49× faster |
| copysign | 3 elements | 446.0 | 178.5 | 2.50× faster |
| integer equal | 1,024 elements, int64 | 774.7 | 309.9 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| greater equal | 3 elements | 437.0 | 174.7 | 2.50× faster |
| operator.divmod | 3 elements | 1,186.0 | 473.7 | 2.50× faster |
| equal | 3 elements | 438.9 | 175.3 | 2.50× faster |
| isnan | 3 elements | 398.0 | 158.5 | 2.51× faster |
| integer operator.less | 1,024 elements, int64 | 863.0 | 343.4 | 2.51× faster |
| reshape | 1,024 elements | 720.5 | 286.0 | 2.52× faster |
| less | 3 elements | 448.1 | 177.5 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 474.2 | 187.6 | 2.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 868.1 | 343.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,600.0 | 2.53× faster |
| inner | 1,024 elements | 1,092.5 | 431.5 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| sin | 3 elements | 381.3 | 149.8 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,600.0 | 10,450.0 | 2.55× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 440.0 | 2.55× faster |
| isinf | 3 elements | 408.0 | 160.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,150.0 | 450.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,950.0 | 7,400.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 540.0 | 210.0 | 2.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 990.0 | 385.0 | 2.57× faster |
| atleast 1d | 1,024 elements | 301.0 | 117.0 | 2.57× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,200.0 | 1,240.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: less | 512 × 3, float64 | 930.0 | 360.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 8,200.0 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 850.0 | 2.59× faster |
| minimum | 3 elements | 443.5 | 171.3 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.0 | 6,950.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 10,300.0 | 2.59× faster |
| tan | 3 elements | 399.5 | 154.1 | 2.59× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,148.5 | 443.0 | 2.59× faster |
| around.decimals | 3 elements | 2,733.5 | 1,054.0 | 2.59× faster |
| squared length | 1,024 elements | 913.6 | 351.9 | 2.60× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 46,917.0 | 18,069.5 | 2.60× faster |
| atleast 1d | 3 elements | 301.5 | 116.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,820.0 | 700.0 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,745.0 | 1,440.0 | 2.60× faster |
| logical not | 1,024 elements | 1,193.3 | 458.0 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,250.0 | 8,150.0 | 2.61× faster |
| arccos | 3 elements | 406.0 | 155.7 | 2.61× faster |
| cos | 3 elements | 384.8 | 147.4 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,900.0 | 10,300.0 | 2.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,560.0 | 980.0 | 2.61× faster |
| operator.left shift | 3 elements | 487.3 | 186.4 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,350.0 | 7,400.0 | 2.61× faster |
| integer operator.negative | 1,024 elements, int64 | 719.6 | 275.1 | 2.62× faster |
| operator.right shift | 3 elements | 487.0 | 186.0 | 2.62× faster |
| concatenate | 3 elements | 774.0 | 295.5 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 903.4 | 344.0 | 2.63× faster |
| fmin | 3 elements | 471.5 | 179.5 | 2.63× faster |
| operator.floordiv | 3 elements | 507.2 | 193.0 | 2.63× faster |
| maximum | 3 elements | 441.2 | 167.7 | 2.63× faster |
| integer operator.greater | 1,024 elements, int64 | 901.2 | 342.0 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| Arguments: astype dtype | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| logical xor | 1,024 elements | 2,087.9 | 788.3 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,700.0 | 9,700.0 | 2.65× faster |
| round.decimals | 3 elements | 2,768.0 | 1,044.5 | 2.65× faster |
| invert | 3 elements | 382.5 | 144.3 | 2.65× faster |
| concatenate | 1,024 elements | 1,323.0 | 499.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| integer maximum | 3 elements, int64 | 438.7 | 165.1 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,850.0 | 10,100.0 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 6,800.0 | 2.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 444.9 | 167.1 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 2,000.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,800.0 | 7,400.0 | 2.68× faster |
| Arguments: interp period | 512 elements | 21,675.0 | 8,100.0 | 2.68× faster |
| shape | 1,024 elements | 238.5 | 89.0 | 2.68× faster |
| transpose | 1 × 3 | 406.0 | 151.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| result type | 1,024 elements | 214.5 | 80.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,900.0 | 2.68× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 570.0 | 2.68× faster |
| integer minimum | 3 elements, int64 | 435.8 | 162.3 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,750.0 | 2.69× faster |
| interp.unordered | 1,024 elements | 37,716.5 | 14,034.5 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| reshape | 3 elements | 718.0 | 267.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| result type | 3 elements | 214.7 | 79.7 | 2.69× faster |
| Array method: copy | 1,024 elements | 540.4 | 200.5 | 2.70× faster |
| integer subtract | 1,024 elements, int64 | 1,064.0 | 394.3 | 2.70× faster |
| shape | 3 elements | 238.0 | 88.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| bitwise invert | 3 elements | 391.7 | 144.7 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 9,600.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 469.4 | 173.3 | 2.71× faster |
| nonzero | 3 elements | 607.0 | 224.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.remainder | 3 elements, int64 | 494.9 | 182.1 | 2.72× faster |
| Arguments: tobytes order | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| sign | 3 elements | 395.6 | 145.4 | 2.72× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,450.0 | 900.0 | 2.72× faster |
| fmax | 3 elements | 465.5 | 171.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 7,500.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| bincount | 3 elements | 418.5 | 152.5 | 2.74× faster |
| bitwise not | 3 elements | 392.9 | 143.1 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| integer negative | 3 elements, int64 | 407.7 | 148.2 | 2.75× faster |
| Array method: flatten | 1,024 elements | 543.9 | 197.4 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,400.0 | 9,550.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| unravel index | 3 elements | 957.0 | 346.0 | 2.77× faster |
| integer operator.bitwise and | 3 elements, int64 | 483.0 | 174.6 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| isnan | 1,024 elements | 681.5 | 246.0 | 2.77× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 155.0 | 2.77× faster |
| operator.xor | 3 elements | 481.0 | 173.0 | 2.78× faster |
| Output reuse: fabs | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| integer absolute | 3 elements, int64 | 402.7 | 144.6 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| Array protocol: contains | 1,024 int64 elements | 2,186.9 | 783.9 | 2.79× faster |
| integer abs | 3 elements, int64 | 399.4 | 142.7 | 2.80× faster |
| atleast 2d | 1,024 elements | 558.5 | 199.5 | 2.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 750.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| count nonzero | 3 elements | 315.0 | 112.5 | 2.80× faster |
| square | 1,024 elements | 738.5 | 263.5 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 7,485.0 | 2,670.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,650.0 | 9,500.0 | 2.81× faster |
| atleast 2d | 3 elements | 558.5 | 199.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| diagonal | 32 × 32 | 723.0 | 257.0 | 2.81× faster |
| squared distance | 1,024 elements | 1,913.4 | 679.8 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| Arguments: bincount weights | 8 elements | 650.0 | 230.0 | 2.83× faster |
| integer operator.bitwise or | 3 elements, int64 | 491.2 | 173.8 | 2.83× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 457.0 | 161.5 | 2.83× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,200.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 477.9 | 167.4 | 2.85× faster |
| diagonal | 1 × 3 | 728.0 | 255.0 | 2.85× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,158.5 | 1,105.5 | 2.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 245.0 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 480.2 | 167.7 | 2.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| integer operator.less equal | 3 elements, int64 | 480.9 | 167.4 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 481.9 | 167.7 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,065.0 | 370.0 | 2.88× faster |
| add | 1,024 elements | 767.8 | 266.2 | 2.88× faster |
| integer positive | 3 elements, int64 | 397.6 | 137.7 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| in-place power | 1,024 elements | 1,300.0 | 450.0 | 2.89× faster |
| positive | 3 elements | 386.8 | 133.7 | 2.89× faster |
| absolute | 3 elements | 403.6 | 139.3 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 841.3 | 289.1 | 2.91× faster |
| integer operator.equal | 3 elements, int64 | 483.4 | 165.9 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 488.6 | 167.6 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 403.2 | 138.3 | 2.92× faster |
| transpose | 16 × 64 | 454.0 | 155.5 | 2.92× faster |
| true divide | 3 elements | 415.5 | 142.1 | 2.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 41,746.5 | 14,238.5 | 2.93× faster |
| abs | 3 elements | 399.2 | 135.7 | 2.94× faster |
| divide | 3 elements | 417.0 | 141.7 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,340.0 | 1,810.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,510.0 | 510.0 | 2.96× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,155.0 | 390.0 | 2.96× faster |
| sqrt | 3 elements | 378.0 | 127.5 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,850.0 | 2.97× faster |
| 2D vector absolute value | pre-existing rows | 402.7 | 135.3 | 2.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 970.0 | 2.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,432.8 | 478.5 | 2.99× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| integer operator.equal | 1,024 elements, int64 | 871.4 | 289.9 | 3.01× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,840.0 | 610.0 | 3.02× faster |
| bitwise or | 1,024 elements | 1,014.9 | 336.4 | 3.02× faster |
| empty like | 1,024 elements | 472.0 | 156.0 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 1,800.0 | 3.03× faster |
| unique: return counts | 512 elements | 13,600.0 | 4,490.0 | 3.03× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.0 | 470.0 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: add | 8 × 3, float64 | 640.0 | 210.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| vstack | 1,024 elements | 3,064.0 | 1,000.0 | 3.06× faster |
| random.rand | 1,024 elements | 7,232.5 | 2,358.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 4,600.0 | 3.09× faster |
| flip | 1,024 elements | 486.5 | 157.5 | 3.09× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,100.0 | 3.09× faster |
| negative | 3 elements | 401.3 | 129.6 | 3.10× faster |
| linspace: dtype=float64 | 512 samples | 7,475.0 | 2,410.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,450.0 | 3.10× faster |
| logical not | 3 elements | 391.1 | 125.9 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,400.0 | 450.0 | 3.11× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,060.0 | 340.0 | 3.12× faster |
| argmin | 1,024 elements | 1,325.0 | 425.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,150.0 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,490.0 | 1,430.0 | 3.14× faster |
| integer operator.invert | 3 elements, int64 | 420.7 | 133.9 | 3.14× faster |
| fmin.different | 3 elements | 441.5 | 140.5 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,515.0 | 800.0 | 3.14× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| bitwise and | 1,024 elements | 1,067.2 | 338.1 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,170.0 | 370.0 | 3.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,845.0 | 2,160.0 | 3.17× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 325.0 | 3.17× faster |
| bool | scalar 1,024 | 279.0 | 88.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,450.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,500.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,580.0 | 810.0 | 3.19× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,230.0 | 700.0 | 3.19× faster |
| arange | 3 elements | 442.4 | 138.8 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 4,500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 4,000.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| vecdot | 1,024 elements | 914.0 | 285.5 | 3.20× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,610.0 | 3,000.0 | 3.20× faster |
| bool | scalar 3 | 279.0 | 87.0 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 432.6 | 134.7 | 3.21× faster |
| Array method: all | 1,024 elements | 2,649.3 | 824.5 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| Array method: prod | 3 elements | 711.0 | 221.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,150.0 | 3.22× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,480.0 | 770.0 | 3.22× faster |
| where | 1,024 elements | 2,240.7 | 695.7 | 3.22× faster |
| divmod | 1,024 elements | 14,051.0 | 4,354.6 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 4,400.0 | 3.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.0 | 660.0 | 3.23× faster |
| linspace: dtype=int64 | 512 samples | 7,845.0 | 2,430.0 | 3.23× faster |
| operator.divmod | 1,024 elements | 9,428.4 | 2,914.7 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 1,004.5 | 310.0 | 3.24× faster |
| nanmax | 1,024 elements, finite/NaN | 3,615.0 | 1,115.5 | 3.24× faster |
| nanmin | 1,024 elements, finite/NaN | 3,560.0 | 1,097.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 4,100.0 | 3.24× faster |
| integer divmod | 1,024 elements, int64 | 9,286.9 | 2,859.6 | 3.25× faster |
| flip | 3 elements | 510.0 | 157.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| fliplr | 1,024 elements | 409.0 | 125.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,340.0 | 410.0 | 3.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,216.9 | 372.3 | 3.27× faster |
| bitwise xor | 1,024 elements | 1,101.5 | 336.5 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 580.0 | 177.0 | 3.28× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,400.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 579.0 | 176.0 | 3.29× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,350.0 | 410.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 1,700.0 | 3.29× faster |
| array equal | 1,024 elements | 2,162.5 | 656.0 | 3.30× faster |
| squeeze | 1 × 3 | 371.0 | 112.5 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,900.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,450.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| round.decimals | 1,024 elements | 4,156.0 | 1,254.5 | 3.31× faster |
| vstack | 3 elements | 2,320.0 | 700.0 | 3.31× faster |
| Arguments: index range | 512 × 3, float64 | 30,015.0 | 9,030.0 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,650.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| operator.floordiv | 1,024 elements | 8,290.3 | 2,484.0 | 3.34× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,600.0 | 2,270.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| operator.xor | 1,024 elements | 1,176.6 | 351.1 | 3.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,356.0 | 9,650.5 | 3.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| copy | 1,024 elements | 915.0 | 272.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| linspace: dtype=bool | 512 samples | 8,840.0 | 2,630.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,800.0 | 3.37× faster |
| diag | 3 elements | 1,212.5 | 359.5 | 3.37× faster |
| fliplr | 3 elements | 403.5 | 119.5 | 3.38× faster |
| integer operator.positive | 3 elements, int64 | 425.5 | 126.0 | 3.38× faster |
| Arguments: index range | 8 × 3, float64 | 2,230.0 | 660.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,504.5 | 741.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,315.0 | 980.0 | 3.38× faster |
| around.decimals | 1,024 elements | 4,170.0 | 1,231.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: fromiter count | 512 Python integers | 9,155.0 | 2,700.0 | 3.39× faster |
| integer operator.absolute | 3 elements, int64 | 430.6 | 126.7 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 4,500.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,590.0 | 760.0 | 3.41× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,570.0 | 460.0 | 3.41× faster |
| random.uniform | 1,024 elements | 9,178.0 | 2,683.5 | 3.42× faster |
| integer multiply | 1,024 elements, int64 | 1,150.2 | 335.8 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 955.9 | 278.3 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 1,800.0 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,869.5 | 542.5 | 3.45× faster |
| 2D vector unary plus | pre-existing rows | 424.9 | 123.2 | 3.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| isclose | 1,024 elements | 19,767.0 | 5,727.5 | 3.45× faster |
| Array method: min | 3 elements | 712.7 | 206.0 | 3.46× faster |
| moveaxis | 1 × 3 | 2,457.5 | 710.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,250.0 | 4,400.0 | 3.47× faster |
| linspace: retstep=True | 512 samples | 5,855.0 | 1,685.0 | 3.47× faster |
| array equal | 3 elements | 1,575.0 | 452.5 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 8,126.2 | 2,332.5 | 3.48× faster |
| column stack | 3 elements | 2,202.5 | 632.0 | 3.48× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,400.0 | 2,120.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,330.0 | 380.0 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 32,184.0 | 9,188.4 | 3.50× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,680.0 | 1,050.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.0 | 3,600.0 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 992.6 | 282.4 | 3.51× faster |
| bincount | 1,024 elements | 1,518.5 | 431.5 | 3.52× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,002.8 | 284.9 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,400.0 | 3.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,185.0 | 620.0 | 3.52× faster |
| Array method: sum | 1,024 elements | 983.2 | 278.9 | 3.53× faster |
| diag | 32 elements | 1,616.0 | 458.0 | 3.53× faster |
| Array method: max | 3 elements | 722.3 | 204.7 | 3.53× faster |
| ptp | 1,024 elements | 3,019.0 | 855.5 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,820.0 | 515.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,950.0 | 1,400.0 | 3.54× faster |
| eye | 32 × 32 | 1,692.0 | 478.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 3D vector unary plus | pre-existing rows | 437.8 | 123.4 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 997.9 | 281.0 | 3.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 1,400.0 | 3.57× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,510.0 | 1,260.0 | 3.58× faster |
| fromiter | 1,024 elements | 18,079.0 | 5,048.0 | 3.58× faster |
| ix  | 1,024 elements | 2,131.9 | 595.2 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 998.7 | 278.6 | 3.58× faster |
| integer add | 1,024 elements, int64 | 1,146.5 | 319.8 | 3.59× faster |
| eye | 2 × 2 | 1,319.5 | 368.0 | 3.59× faster |
| divmod | 3 elements | 1,126.3 | 313.7 | 3.59× faster |
| count nonzero | 1,024 elements | 1,060.0 | 295.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as left operand | 992.2 | 275.5 | 3.60× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,850.0 | 790.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,034.3 | 286.5 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,038.9 | 287.1 | 3.62× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,580.0 | 2,090.0 | 3.63× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,265.0 | 900.0 | 3.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,000.0 | 3,300.0 | 3.64× faster |
| sign | 1,024 elements | 1,524.9 | 418.9 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 3,900.0 | 3.64× faster |
| 2D vector negation | pre-existing rows | 437.4 | 120.1 | 3.64× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,031.1 | 282.6 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 4,300.0 | 3.65× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| intp | scalar 1,024 | 314.5 | 86.0 | 3.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,203.2 | 328.8 | 3.66× faster |
| bitwise invert | 1,024 elements | 1,010.8 | 276.2 | 3.66× faster |
| flatnonzero | 3 elements | 1,150.0 | 314.0 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 988.8 | 269.8 | 3.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| bitwise not | 1,024 elements | 1,019.9 | 277.7 | 3.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,050.0 | 1,100.0 | 3.68× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| int64 | scalar 3 | 315.0 | 85.5 | 3.68× faster |
| ix  | 3 elements | 2,108.5 | 572.3 | 3.68× faster |
| Output reuse: positive | 512 × 3, float64 | 995.0 | 270.0 | 3.69× faster |
| array equiv | 3 elements | 2,028.0 | 549.5 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 3,900.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,021.0 | 276.3 | 3.70× faster |
| 3D vector negation | pre-existing rows | 435.7 | 117.9 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.0 | 3,800.0 | 3.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,775.0 | 480.0 | 3.70× faster |
| invert | 1,024 elements | 1,021.9 | 276.1 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,037.4 | 279.8 | 3.71× faster |
| distance | 1,024 elements | 2,705.8 | 729.6 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,530.0 | 950.0 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,067.0 | 286.7 | 3.72× faster |
| array equiv | 1,024 elements | 2,691.5 | 723.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,800.0 | 3.74× faster |
| Output reuse: clip | 8 × 3, float64 | 2,280.0 | 610.0 | 3.74× faster |
| Output reuse: invert | 512 × 3, int64 | 1,310.0 | 350.0 | 3.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,140.0 | 570.0 | 3.75× faster |
| intp | scalar 3 | 317.5 | 84.5 | 3.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,550.0 | 4,400.0 | 3.76× faster |
| stack | 1,024 elements | 3,023.1 | 803.4 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,450.0 | 3,300.0 | 3.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 406.0 | 107.5 | 3.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 450.0 | 3.78× faster |
| linspace: endpoint=False | 512 samples | 5,125.0 | 1,355.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,450.0 | 1,700.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| broadcast arrays | 1,024 elements | 1,328.0 | 349.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,031.6 | 270.7 | 3.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,800.0 | 4,400.0 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,040.4 | 272.2 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| cumsum | 1,024 elements | 4,012.0 | 1,047.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| unique: return index | 512 elements | 16,380.0 | 4,270.0 | 3.84× faster |
| arange | 1,024 elements | 780.8 | 203.4 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 700.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,061.5 | 276.1 | 3.84× faster |
| amax | 1,024 elements | 1,621.3 | 421.7 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 3,250.0 | 3.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,800.0 | 4,100.0 | 3.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,269.0 | 329.2 | 3.85× faster |
| trace | 32 × 32 | 1,280.0 | 332.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| amin | 1,024 elements | 1,590.9 | 410.5 | 3.88× faster |
| diff | 3 elements | 2,113.5 | 545.0 | 3.88× faster |
| take | 3 elements | 1,061.5 | 273.0 | 3.89× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| Array protocol: iter | 3 int64 elements | 595.9 | 153.2 | 3.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 3,900.0 | 3.90× faster |
| allclose | 1,024 elements | 22,179.5 | 5,690.0 | 3.90× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,270.0 | 325.0 | 3.91× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,221.0 | 312.2 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,622.5 | 412.5 | 3.93× faster |
| int64 | scalar 1,024 | 336.5 | 85.5 | 3.94× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| broadcast arrays | 3 elements | 1,383.5 | 350.5 | 3.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 190.0 | 3.95× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,285.0 | 830.0 | 3.96× faster |
| rollaxis | 16 × 64 | 712.5 | 180.0 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 290.0 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,950.0 | 1,500.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 3,800.0 | 3.97× faster |
| Output reuse: stack | 8 × 3, float64 | 2,630.0 | 660.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,950.0 | 3,500.0 | 3.99× faster |
| rollaxis | 1 × 3 | 727.5 | 182.5 | 3.99× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,550.0 | 890.0 | 3.99× faster |
| integer operator.invert | 1,024 elements, int64 | 1,087.2 | 272.1 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 180.0 | 4.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 190.0 | 4.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,850.0 | 5,200.0 | 4.01× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,850.0 | 5,200.0 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 872.3 | 217.3 | 4.01× faster |
| rad2deg | 1,024 elements | 2,006.8 | 499.4 | 4.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 5,300.0 | 4.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,100.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 2,500.0 | 4.04× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,080.0 | 3,480.0 | 4.05× faster |
| Output reuse: sum | 512 × 3, float64 | 7,125.0 | 1,760.0 | 4.05× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,255.0 | 310.0 | 4.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,650.0 | 5,100.0 | 4.05× faster |
| copysign | 1,024 elements | 2,728.5 | 673.5 | 4.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 190.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 3,750.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| clip | 1,024 elements | 2,826.8 | 695.6 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 3,100.0 | 4.06× faster |
| Array method: any | 3 elements | 1,474.5 | 362.5 | 4.07× faster |
| identity | 2 × 2 | 1,712.5 | 420.0 | 4.08× faster |
| searchsorted | 1,024 elements | 15,478.0 | 3,789.5 | 4.08× faster |
| degrees | 1,024 elements | 2,008.5 | 490.8 | 4.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,850.0 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,700.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,700.0 | 2,600.0 | 4.12× faster |
| positive | 1,024 elements | 827.4 | 201.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,930.0 | 1,440.0 | 4.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,730.0 | 420.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 2,500.0 | 4.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,160.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,700.0 | 3,800.0 | 4.13× faster |
| determinant | 32 × 32 | 11,070.5 | 2,679.4 | 4.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,450.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 1,700.0 | 4.15× faster |
| cross | 1,024 × 3 | 25,539.0 | 6,135.7 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 300.0 | 4.17× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 180.0 | 4.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 180.0 | 4.17× faster |
| trace | 1 × 3 | 1,224.5 | 293.5 | 4.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 5,200.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,340.0 | 320.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 1,800.0 | 4.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,400.0 | 4.21× faster |
| linalg.det | 32 × 32 | 11,247.5 | 2,664.5 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 781.5 | 185.1 | 4.22× faster |
| diff | 1,024 elements | 2,917.5 | 689.0 | 4.23× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,240.0 | 1,470.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 320.0 | 4.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,785.0 | 420.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 824.1 | 193.2 | 4.27× faster |
| ravel multi index | 3 elements | 1,196.5 | 280.5 | 4.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 560.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,420.0 | 330.0 | 4.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,150.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 789.3 | 183.3 | 4.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,530.0 | 1,050.0 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 776.9 | 179.9 | 4.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,550.0 | 4.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,525.0 | 1,045.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 2,100.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| full | 3 elements | 753.0 | 173.5 | 4.34× faster |
| stack | 3 elements | 2,283.3 | 526.0 | 4.34× faster |
| 2D vector subtraction | existing row, tuple as left operand | 792.5 | 182.4 | 4.34× faster |
| integer operator.add | 1,024 elements, int64 | 1,285.3 | 295.2 | 4.35× faster |
| 2D vector addition | existing row, tuple as right operand | 830.8 | 190.8 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,615.0 | 370.0 | 4.36× faster |
| Output reuse: round | 512 × 3, float64 | 1,790.0 | 410.0 | 4.37× faster |
| 2D vector addition | existing row, tuple as left operand | 787.5 | 180.1 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 823.3 | 187.8 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 2,500.0 | 4.40× faster |
| Output reuse: prod | 512 × 3, float64 | 6,480.0 | 1,470.0 | 4.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,810.0 | 410.0 | 4.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 950.0 | 4.42× faster |
| integer divide | 3 elements, int64 | 1,047.9 | 236.7 | 4.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 806.9 | 182.1 | 4.43× faster |
| identity | 32 × 32 | 2,304.5 | 519.5 | 4.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,420.0 | 320.0 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 900.0 | 4.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 900.0 | 4.44× faster |
| integer positive | 1,024 elements, int64 | 914.8 | 205.8 | 4.45× faster |
| meshgrid | two 32-element vectors | 13,321.0 | 2,996.5 | 4.45× faster |
| full like | 3 elements | 1,024.0 | 229.5 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 816.8 | 182.8 | 4.47× faster |
| isneginf | 1,024 elements | 2,666.0 | 596.5 | 4.47× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,755.0 | 840.0 | 4.47× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,731.5 | 834.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 836.4 | 186.6 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,650.0 | 5,050.0 | 4.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,660.0 | 370.0 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 831.9 | 185.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,950.0 | 5,100.0 | 4.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,000.0 | 5,100.0 | 4.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,150.0 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,550.0 | 4.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,650.0 | 5,000.0 | 4.53× faster |
| integer true divide | 3 elements, int64 | 1,050.4 | 231.8 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,150.0 | 5,100.0 | 4.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,700.0 | 5,000.0 | 4.54× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 839.7 | 184.9 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,750.0 | 5,000.0 | 4.55× faster |
| expand dims | 1,024 elements | 1,505.5 | 330.5 | 4.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 620.0 | 4.56× faster |
| expand dims | 3 elements | 1,511.0 | 331.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,450.0 | 5,100.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,450.0 | 5,100.0 | 4.60× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 802.2 | 174.4 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,000.0 | 5,000.0 | 4.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.0 | 5,100.0 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,150.0 | 5,000.0 | 4.63× faster |
| interp.unordered | 3 elements | 920.0 | 198.5 | 4.63× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,880.0 | 1,700.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,800.0 | 4,700.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| outer | 1,024 elements | 16,919.0 | 3,635.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 450.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| all | 1,024 elements | 3,354.0 | 717.4 | 4.68× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 833.9 | 178.2 | 4.68× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,650.0 | 776.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,160.0 | 670.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,700.0 | 4,600.0 | 4.72× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,092.5 | 655.5 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 990.0 | 4.73× faster |
| broadcast to | 1,024 elements | 2,311.0 | 488.5 | 4.73× faster |
| broadcast to | 3 elements | 2,377.5 | 501.0 | 4.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,780.0 | 375.0 | 4.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 200.0 | 4.75× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,650.0 | 345.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 3D vector addition | existing row, tuple as left operand | 873.2 | 182.3 | 4.79× faster |
| interp | 3 elements | 1,019.0 | 212.0 | 4.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,250.0 | 1,300.0 | 4.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 160.0 | 4.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| broadcast shapes | 1,024 elements | 1,334.5 | 276.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,340.0 | 1,720.0 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 4,800.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 350.0 | 4.86× faster |
| full like | 1,024 elements | 1,316.5 | 271.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,600.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: var correction | 512 × 3, float64 | 29,455.0 | 6,030.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,350.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| prod | 1,024 elements | 2,635.0 | 538.5 | 4.89× faster |
| nonzero | 1,024 elements | 4,667.5 | 953.5 | 4.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,500.0 | 510.0 | 4.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 4,700.0 | 4.91× faster |
| matmul | 3 elements | 900.2 | 183.1 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| full | 1,024 elements | 1,035.5 | 210.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,450.0 | 700.0 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.0 | 4,500.0 | 4.93× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,320.0 | 670.0 | 4.96× faster |
| where | 3 elements | 964.0 | 194.4 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 1,400.0 | 4.96× faster |
| Output reuse: var | 512 × 3, float64 | 29,760.0 | 5,980.0 | 4.98× faster |
| Output reuse: std | 512 × 3, float64 | 30,905.0 | 6,190.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| flatnonzero | 1,024 elements | 5,074.5 | 1,010.0 | 5.02× faster |
| integer operator.positive | 1,024 elements, int64 | 960.2 | 191.0 | 5.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,650.0 | 4,500.0 | 5.03× faster |
| broadcast shapes | 3 elements | 1,392.0 | 276.5 | 5.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 680.0 | 5.04× faster |
| searchsorted | 3 elements | 1,019.0 | 202.0 | 5.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,100.0 | 1,600.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,640.0 | 5,835.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 530.0 | 5.09× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,085.0 | 2,170.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,350.0 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,420.0 | 5,935.0 | 5.13× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,600.0 | 4,400.0 | 5.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 1,050.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,725.0 | 5,915.0 | 5.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,100.0 | 5.20× faster |
| hstack | 1,024 elements | 2,285.7 | 439.8 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,250.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: std correction | 512 × 3, float64 | 30,680.0 | 5,890.0 | 5.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,255.0 | 5,805.0 | 5.21× faster |
| isposinf | 1,024 elements | 3,206.5 | 614.5 | 5.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| argmax | 3 elements | 1,050.0 | 201.0 | 5.22× faster |
| integer operator.matmul | 3 elements, int64 | 935.3 | 179.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,560.0 | 680.0 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,700.0 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| Array protocol: repr | 1,024 int64 elements | 32,171.0 | 6,113.8 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 1,300.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| Array method: mean | 1,024 elements | 2,736.0 | 517.5 | 5.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,820.0 | 1,850.0 | 5.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,450.0 | 1,400.0 | 5.32× faster |
| repeat | 3 elements | 1,057.5 | 198.5 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| around | 1,024 elements | 1,780.0 | 332.0 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 1,100.0 | 5.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,220.0 | 600.0 | 5.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 2,150.0 | 400.0 | 5.38× faster |
| hypot | 1,024 elements | 5,211.6 | 968.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,100.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,700.0 | 5.41× faster |
| round | 1,024 elements | 1,592.3 | 293.6 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,000.0 | 5.42× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 2,300.0 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 4,000.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,250.0 | 5.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,000.0 | 5.45× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,800.0 | 5.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 750.0 | 5.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,435.0 | 810.0 | 5.48× faster |
| integer operator.true divide | 3 elements, int64 | 1,084.2 | 197.9 | 5.48× faster |
| random.randint | 1,024 elements | 12,045.5 | 2,191.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,905.0 | 1,800.0 | 5.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,050.0 | 1,280.0 | 5.51× faster |
| Output reuse: stack | 512 × 3, float64 | 7,790.0 | 1,410.0 | 5.52× faster |
| operator.matmul | 3 elements | 939.0 | 169.5 | 5.54× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,330.0 | 13,545.0 | 5.56× faster |
| meshgrid | two 3-element vectors | 11,775.5 | 2,116.5 | 5.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,510.0 | 630.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,900.0 | 4,100.0 | 5.59× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,212.0 | 752.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,040.0 | 1,790.0 | 5.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,540.0 | 630.0 | 5.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,800.0 | 5.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,365.0 | 2,190.0 | 5.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| indices | 32 × 32 | 3,861.5 | 683.5 | 5.65× faster |
| right shift | 1,024 elements | 1,882.3 | 332.8 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| interp | 1,024 elements | 7,813.0 | 1,369.5 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 1,700.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 1,700.0 | 5.71× faster |
| zeros like: dtype=bool | 8 elements | 1,370.0 | 240.0 | 5.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,750.0 | 5.71× faster |
| sum | 1,024 elements | 1,691.6 | 296.0 | 5.71× faster |
| fabs | 1,024 elements | 2,602.5 | 454.0 | 5.73× faster |
| left shift | 1,024 elements | 1,584.4 | 276.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,000.0 | 5.75× faster |
| Array method: all | 3 elements | 1,426.0 | 247.7 | 5.76× faster |
| Arguments: unique equal nan | 512 elements | 14,350.0 | 2,490.0 | 5.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.0 | 750.0 | 5.77× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,080.0 | 11,610.0 | 5.78× faster |
| Arguments: take clip | 512 × 3, float64 | 6,415.0 | 1,110.0 | 5.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 950.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,590.0 | 1,135.0 | 5.81× faster |
| argsort | 3 elements, non-monotonic | 1,326.5 | 228.0 | 5.82× faster |
| take | 1,024 elements | 4,561.0 | 782.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| array split | 1,024 elements | 6,867.5 | 1,174.5 | 5.85× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,030.0 | 1,030.0 | 5.85× faster |
| 2D vector cross product | pre-existing rows | 490.2 | 83.7 | 5.86× faster |
| argmin | 3 elements | 1,088.5 | 185.5 | 5.87× faster |
| split | 1,024 elements | 7,481.5 | 1,274.0 | 5.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,750.0 | 5.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,800.0 | 5.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,725.0 | 12,825.0 | 5.90× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,210.0 | 1,390.0 | 5.91× faster |
| vecdot | 3 elements | 1,042.5 | 176.5 | 5.91× faster |
| array split | 3 elements | 5,832.5 | 985.5 | 5.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 1,600.0 | 6.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 720.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 300.0 | 6.00× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,790.0 | 11,630.0 | 6.00× faster |
| split | 3 elements | 6,728.0 | 1,117.0 | 6.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,840.0 | 470.0 | 6.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,850.0 | 800.0 | 6.06× faster |
| Array method: sum | 3 elements | 693.4 | 114.0 | 6.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,170.0 | 2,160.0 | 6.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,470.0 | 3,660.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 1,480.0 | 240.0 | 6.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,290.0 | 1,020.0 | 6.17× faster |
| operator.right shift | 1,024 elements | 2,043.7 | 330.7 | 6.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,510.0 | 2,170.0 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,350.0 | 1,500.0 | 6.23× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,650.0 | 3,950.0 | 6.24× faster |
| ravel multi index | 1,024 elements | 6,439.0 | 1,031.5 | 6.24× faster |
| deg2rad | 1,024 elements | 1,976.2 | 316.4 | 6.25× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,750.0 | 600.0 | 6.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,020.0 | 1,120.0 | 6.27× faster |
| zeros like: dtype=int | 8 elements | 1,380.0 | 220.0 | 6.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,345.0 | 690.0 | 6.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 2,900.0 | 6.31× faster |
| radians | 1,024 elements | 2,015.5 | 319.1 | 6.32× faster |
| array | 1,024 elements | 35,819.5 | 5,663.6 | 6.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,088.5 | 643.0 | 6.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,000.0 | 1,100.0 | 6.36× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,150.0 | 6.38× faster |
| operator.left shift | 1,024 elements | 1,721.5 | 269.6 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Array method: mean | 3 elements | 2,258.0 | 352.5 | 6.41× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,450.0 | 3,190.0 | 6.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,650.0 | 1,500.0 | 6.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,610.0 | 2,890.0 | 6.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,400.0 | 3,160.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 1,500.0 | 6.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,150.0 | 2,800.0 | 6.48× faster |
| around | 3 elements | 1,220.5 | 188.0 | 6.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,400.0 | 1,600.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=float | 8 elements | 1,430.0 | 220.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,550.0 | 850.0 | 6.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| zeros like: dtype=int | 512 elements | 1,640.0 | 250.0 | 6.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 850.0 | 6.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,615.0 | 4,340.0 | 6.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Array method: any | 1,024 elements | 2,425.5 | 367.5 | 6.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,800.0 | 6.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,500.0 | 3,100.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| Output reuse: mean | 512 × 3, float64 | 10,170.0 | 1,530.0 | 6.65× faster |
| ones | 1,024 elements | 1,210.5 | 182.0 | 6.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,860.0 | 730.0 | 6.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,510.0 | 520.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 512 elements | 1,690.0 | 250.0 | 6.76× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,800.0 | 6.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,700.0 | 6.81× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,220.0 | 470.0 | 6.85× faster |
| Output reuse: amin | 8 × 3, float64 | 2,330.0 | 340.0 | 6.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| argwhere | 1,024 elements | 7,190.5 | 1,044.7 | 6.88× faster |
| Output reuse: amax | 8 × 3, float64 | 2,350.0 | 340.0 | 6.91× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,800.0 | 4,000.0 | 6.95× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 10,654.5 | 1,527.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: round | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,980.0 | 850.0 | 7.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 1,050.0 | 7.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,320.0 | 470.0 | 7.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,440.0 | 910.0 | 7.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 1,000.0 | 7.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,200.0 | 590.0 | 7.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,425.0 | 4,650.0 | 7.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,970.0 | 3,330.0 | 7.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,810.0 | 250.0 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| inner | 3 elements | 949.5 | 130.5 | 7.28× faster |
| sin | 1,024 elements | 4,186.8 | 574.5 | 7.29× faster |
| ones like | 3 elements | 1,216.0 | 166.5 | 7.30× faster |
| indices | 2 × 2 | 2,587.0 | 354.0 | 7.31× faster |
| cos | 1,024 elements | 4,222.0 | 575.5 | 7.34× faster |
| Arguments: unique options | 512 elements | 34,470.0 | 4,670.0 | 7.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,000.0 | 7.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,190.0 | 160.0 | 7.44× faster |
| prod | 3 elements | 1,443.0 | 194.0 | 7.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,680.0 | 360.0 | 7.44× faster |
| Output reuse: take | 8 × 3, float64 | 1,830.0 | 245.0 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 326,235.0 | 43,490.0 | 7.50× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,051.5 | 2,397.5 | 7.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,235.0 | 820.0 | 7.60× faster |
| zeros like | 1,024 elements | 1,436.6 | 188.7 | 7.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,885.0 | 640.0 | 7.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,065.0 | 270.0 | 7.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,685.0 | 220.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| ones like | 1,024 elements | 1,592.0 | 207.5 | 7.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,880.0 | 3,370.0 | 7.68× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| ones | 3 elements | 936.9 | 120.9 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| cumsum | 3 elements | 1,557.5 | 200.5 | 7.77× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,121.5 | 2,845.5 | 7.77× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,865.0 | 880.0 | 7.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,850.0 | 620.0 | 7.82× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,380.0 | 300.0 | 7.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: prod | 8 × 3, float64 | 2,080.0 | 260.0 | 8.00× faster |
| random.uniform | 3 elements | 1,966.0 | 244.0 | 8.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,200.0 | 8.06× faster |
| round | 3 elements | 1,164.5 | 144.4 | 8.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,275.0 | 900.0 | 8.08× faster |
| Output reuse: sum | 8 × 3, float64 | 2,210.0 | 270.0 | 8.19× faster |
| mean | 1,024 elements | 3,226.5 | 394.0 | 8.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,250.0 | 3,200.0 | 8.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 410.0 | 8.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,200.0 | 8.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 450.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,500.0 | 420.0 | 8.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,105.0 | 610.0 | 8.37× faster |
| dot | 3 elements | 703.9 | 84.1 | 8.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,265.0 | 270.0 | 8.39× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,035.0 | 240.0 | 8.48× faster |
| ptp | 3 elements | 2,495.5 | 294.0 | 8.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,300.0 | 270.0 | 8.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,885.0 | 220.0 | 8.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 350.0 | 8.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,830.0 | 560.0 | 8.62× faster |
| outer | 3 elements | 2,199.5 | 255.0 | 8.63× faster |
| tile | 1,024 elements | 3,218.0 | 373.0 | 8.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,700.0 | 8.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,955.0 | 3,810.0 | 8.65× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| linspace | 1,024 elements | 6,339.7 | 731.1 | 8.67× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,129.5 | 245.5 | 8.67× faster |
| zeros like | 3 elements | 1,134.1 | 130.5 | 8.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,935.0 | 680.0 | 8.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| isneginf | 3 elements | 1,431.5 | 163.5 | 8.76× faster |
| Arguments: interp period | 8 elements | 12,130.0 | 1,385.0 | 8.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,030.0 | 230.0 | 8.83× faster |
| unique: return index | 8 elements | 5,495.0 | 620.0 | 8.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,040.0 | 680.0 | 8.88× faster |
| repeat | 1,024 elements | 6,820.0 | 765.0 | 8.92× faster |
| hstack | 3 elements | 1,702.5 | 190.8 | 8.92× faster |
| 3D vector dot product | pre-existing rows | 732.2 | 81.5 | 8.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| diagflat | 32 elements | 4,849.0 | 538.5 | 9.00× faster |
| 2D vector dot product | pre-existing rows | 733.1 | 81.3 | 9.02× faster |
| clip | 3 elements | 2,174.7 | 238.8 | 9.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,370.0 | 260.0 | 9.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| any | 3 elements | 2,318.0 | 252.0 | 9.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,147.0 | 3,680.0 | 9.28× faster |
| linspace: dtype=int64 | 8 samples | 6,320.0 | 680.0 | 9.29× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,375.0 | 470.0 | 9.31× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,459.5 | 260.0 | 9.46× faster |
| cumprod | 3 elements | 1,526.8 | 161.0 | 9.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,520.0 | 160.0 | 9.50× faster |
| nansum | 1,024 elements, finite/NaN | 10,198.5 | 1,072.0 | 9.51× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,860.0 | 195.0 | 9.54× faster |
| Output reuse: all | 8 × 3, float64 | 2,385.0 | 250.0 | 9.54× faster |
| interp.periodic | 3 elements | 10,940.5 | 1,143.5 | 9.57× faster |
| Output reuse: all | 512 × 3, float64 | 10,055.0 | 1,050.0 | 9.58× faster |
| Output reuse: take | 512 × 3, float64 | 6,250.0 | 650.0 | 9.62× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,885.0 | 610.0 | 9.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,500.0 | 9.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,030.0 | 210.0 | 9.67× faster |
| amin | 3 elements | 1,369.4 | 141.3 | 9.69× faster |
| amax | 3 elements | 1,361.1 | 138.6 | 9.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| diagflat | 3 elements | 4,321.0 | 435.5 | 9.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| var | 1,024 elements | 11,612.5 | 1,153.5 | 10.07× faster |
| Output reuse: any | 8 × 3, float64 | 2,470.0 | 245.0 | 10.08× faster |
| linspace: dtype=float64 | 8 samples | 5,495.0 | 540.0 | 10.18× faster |
| tan | 1,024 elements | 6,473.4 | 632.0 | 10.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| std | 1,024 elements | 13,033.0 | 1,265.0 | 10.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| sum | 3 elements | 1,409.7 | 136.2 | 10.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,910.0 | 2,020.0 | 10.35× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,400.0 | 230.0 | 10.43× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,200.0 | 2,400.0 | 10.50× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,200.0 | 2,400.0 | 10.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,690.0 | 540.0 | 10.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,000.0 | 1,600.0 | 10.62× faster |
| arccos | 1,024 elements | 6,522.9 | 613.8 | 10.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 1,300.0 | 10.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,300.0 | 10.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,640.0 | 1,910.0 | 10.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,010.0 | 5,245.0 | 10.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,600.0 | 10.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,250.0 | 1,300.0 | 10.96× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 300.0 | 11.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,020.0 | 5,440.0 | 11.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,630.0 | 600.0 | 11.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,840.0 | 5,300.0 | 11.10× faster |
| squared length | 3 elements | 782.7 | 70.5 | 11.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 1,600.0 | 11.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,600.0 | 11.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,870.0 | 5,530.0 | 11.19× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,030.0 | 270.0 | 11.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,880.0 | 1,860.0 | 11.23× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,050.0 | 5,500.0 | 11.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,520.0 | 400.0 | 11.30× faster |
| 3D vector squared length | pre-existing rows | 815.0 | 72.1 | 11.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,735.0 | 5,000.0 | 11.35× faster |
| 2D vector squared length | pre-existing rows | 811.2 | 71.4 | 11.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,315.0 | 5,220.0 | 11.36× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,700.0 | 4,800.0 | 11.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,110.0 | 360.0 | 11.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,445.0 | 5,375.0 | 11.43× faster |
| linspace: dtype=bool | 8 samples | 6,990.0 | 610.0 | 11.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,200.0 | 11.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,900.0 | 4,700.0 | 11.68× faster |
| unique: axis=0, return counts | 512 × 2 | 233,505.0 | 19,570.0 | 11.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,910.0 | 160.0 | 11.94× faster |
| mean | 3 elements | 2,684.0 | 223.0 | 12.04× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,550.0 | 210.0 | 12.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,200.0 | 1,000.0 | 12.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| isposinf | 3 elements | 2,002.5 | 163.0 | 12.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,120.0 | 2,610.0 | 12.31× faster |
| tile | 3 elements | 2,803.5 | 227.5 | 12.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 300.0 | 12.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,600.0 | 210.0 | 12.38× faster |
| linspace: retstep=True | 8 samples | 5,100.0 | 410.0 | 12.44× faster |
| linspace: endpoint=False | 8 samples | 4,605.0 | 370.0 | 12.45× faster |
| unravel index | 1,024 elements | 16,129.0 | 1,286.5 | 12.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,050.0 | 1,200.0 | 12.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 1,200.0 | 12.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,150.0 | 1,200.0 | 12.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,150.0 | 1,200.0 | 12.62× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,647.5 | 209.0 | 12.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,500.0 | 2,000.0 | 12.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,740.0 | 290.0 | 12.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,775.0 | 290.0 | 13.02× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,050.0 | 2,150.0 | 13.05× faster |
| unique: axis=0, return index | 512 × 2 | 256,275.0 | 19,580.0 | 13.09× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,340.0 | 560.0 | 13.11× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 1,750.0 | 13.26× faster |
| any | 1,024 elements | 3,381.5 | 253.5 | 13.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 269,655.0 | 19,730.0 | 13.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,830.0 | 280.0 | 13.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 1,000.0 | 13.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,550.0 | 900.0 | 13.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| in-place mod | 1,024 elements | 8,400.0 | 600.0 | 14.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,355.0 | 1,450.0 | 14.04× faster |
| all | 3 elements | 2,161.0 | 153.5 | 14.08× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,950.0 | 1,700.0 | 14.09× faster |
| random.seed | seed value | 1,465.5 | 101.0 | 14.51× faster |
| 3D vector length (norm) | pre-existing rows | 1,370.9 | 93.8 | 14.62× faster |
| linalg.norm | 3 elements | 1,336.7 | 91.1 | 14.67× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,441.0 | 640.0 | 14.75× faster |
| 2D vector length (norm) | pre-existing rows | 1,366.1 | 92.0 | 14.85× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,980.0 | 4,000.0 | 14.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| distance | 3 elements | 2,039.3 | 135.9 | 15.01× faster |
| linspace: array endpoints, axis=1 | 512 samples | 29,745.0 | 1,980.0 | 15.02× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,910.0 | 4,120.0 | 15.03× faster |
| 3D vector distance | pre-existing rows | 2,094.8 | 139.1 | 15.06× faster |
| 2D vector distance | pre-existing rows | 2,068.0 | 136.5 | 15.15× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,200.0 | 3,970.0 | 15.16× faster |
| argwhere | 3 elements | 2,284.3 | 149.0 | 15.33× faster |
| roll | 1,024 elements | 8,415.5 | 545.5 | 15.43× faster |
| 3D vector squared distance | pre-existing rows | 1,369.6 | 88.7 | 15.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 900.0 | 15.44× faster |
| squared distance | 3 elements | 1,339.3 | 86.7 | 15.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,050.0 | 900.0 | 15.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,110.0 | 3,910.0 | 15.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 900.0 | 15.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,320.0 | 210.0 | 15.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,150.0 | 260.0 | 15.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| 2D vector squared distance | pre-existing rows | 1,381.6 | 86.3 | 16.01× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 400.0 | 16.12× faster |
| random.randint | 3 elements | 4,803.0 | 296.5 | 16.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 400.0 | 16.25× faster |
| determinant | 3 × 3 | 3,084.7 | 184.3 | 16.74× faster |
| linalg.det | 3 × 3 | 3,107.7 | 184.2 | 16.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,850.0 | 400.0 | 17.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,110.0 | 240.0 | 17.12× faster |
| Output reuse: mean | 8 × 3, float64 | 4,795.0 | 280.0 | 17.12× faster |
| Output reuse: any | 512 × 3, float64 | 9,120.0 | 525.0 | 17.37× faster |
| unique | 1,024 elements | 14,154.0 | 812.5 | 17.42× faster |
| normalize | 3 elements | 2,238.9 | 127.2 | 17.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 300.0 | 17.67× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,440.0 | 4,280.0 | 17.86× faster |
| Output reuse: var | 8 × 3, float64 | 11,490.0 | 640.0 | 17.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| Output reuse: std | 8 × 3, float64 | 11,615.0 | 635.0 | 18.29× faster |
| roll | 3 elements | 7,559.5 | 411.5 | 18.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 3D vector normalization | pre-existing rows | 2,347.4 | 126.9 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,850.0 | 800.0 | 18.56× faster |
| nanmin | 3 elements, finite/NaN | 3,156.5 | 170.0 | 18.57× faster |
| 2D vector normalization | pre-existing rows | 2,346.4 | 125.3 | 18.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,250.0 | 800.0 | 19.06× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,329.5 | 331.0 | 19.12× faster |
| unique: return counts | 8 elements | 10,425.0 | 530.0 | 19.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,350.0 | 3,710.0 | 19.77× faster |
| nanmax | 3 elements, finite/NaN | 3,081.0 | 154.5 | 19.94× faster |
| linspace: array endpoints, axis=1 | 8 samples | 18,855.0 | 930.0 | 20.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| linspace | 3 elements | 5,013.3 | 244.4 | 20.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,765.0 | 710.0 | 20.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.0 | 600.0 | 21.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| Arguments: unique equal nan | 8 elements | 9,785.0 | 460.0 | 21.27× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,475.0 | 210.0 | 21.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,090.0 | 280.0 | 21.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,200.0 | 600.0 | 22.00× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,910.0 | 2,540.0 | 22.01× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,540.0 | 885.0 | 22.08× faster |
| Arguments: var correction | 8 × 3, float64 | 11,360.0 | 510.0 | 22.27× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,145.0 | 2,520.0 | 22.28× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,020.0 | 3,750.0 | 22.41× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,510.0 | 3,635.0 | 22.42× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,250.0 | 2,560.0 | 22.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,650.0 | 2,630.0 | 23.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,480.0 | 540.0 | 23.11× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,200.0 | 600.0 | 23.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,450.0 | 600.0 | 24.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,390.0 | 470.0 | 24.23× faster |
| Array protocol: contains | 3 int64 elements | 1,698.3 | 67.8 | 25.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 500.0 | 25.20× faster |
| nansum | 3 elements, finite/NaN | 4,500.5 | 171.5 | 26.24× faster |
| Arguments: unique options | 8 elements | 20,775.0 | 785.0 | 26.46× faster |
| Arguments: std correction | 8 × 3, float64 | 11,850.0 | 440.0 | 26.93× faster |
| unique | 3 elements | 7,600.0 | 279.2 | 27.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,015.0 | 460.0 | 28.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,205.0 | 430.0 | 28.38× faster |
| isclose | 3 elements | 15,758.5 | 437.5 | 36.02× faster |
| std | 3 elements | 10,700.0 | 227.5 | 47.03× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 47,775.0 | 970.0 | 49.25× faster |
| unique: axis=0, return index | 8 × 2 | 33,425.0 | 650.0 | 51.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,905.0 | 910.0 | 55.94× faster |
| var | 3 elements | 9,732.5 | 168.5 | 57.76× faster |
| unique: axis=0, return counts | 8 × 2 | 40,470.0 | 650.0 | 62.26× faster |
| allclose | 3 elements | 17,602.5 | 263.5 | 66.80× faster |
| cross | 3 elements | 17,213.5 | 136.3 | 126.29× faster |
| 3D vector cross product | pre-existing rows | 18,254.0 | 140.7 | 129.74× faster |
| Array protocol: repr | 3 int64 elements | 21,522.5 | 103.3 | 208.35× faster |
| coplanar | 4 points | 23,550.0 | 68.0 | 346.32× faster |
| coplanar | 1,024 points | 1,423,374.5 | 2,177.0 | 653.82× faster |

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
