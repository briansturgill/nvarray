# nvarray full benchmark (amd64, windows)

**2026-12-16 06:06 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.35× faster** · Average nvarray vs NumPy: **5.42× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 93.0 | 98.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 98.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 96.0 | 98.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 96.0 | 97.5 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.2 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.2 | 52.7 | 1.01× faster |
| Array method: tobytes | 3 elements | 102.0 | 99.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,370.0 | 9,965.0 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,340.0 | 12,750.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 7,750.0 | 7,335.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 8,960.0 | 1.06× faster |
| arcsin | 1,024 elements | 6,802.5 | 6,389.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,360.0 | 8,770.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,255.0 | 18,870.0 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,835.0 | 25,830.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 28,105.0 | 26,020.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,980.0 | 7,340.0 | 1.09× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,530.0 | 11,520.0 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,945.0 | 9,070.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,761.0 | 80,001.5 | 1.10× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,660.0 | 7,865.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,377.5 | 5,779.5 | 1.10× faster |
| log1p | 1,024 elements | 7,756.5 | 7,021.5 | 1.10× faster |
| Array method: tolist | 3 elements | 144.7 | 130.6 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 273.3 | 246.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,891.5 | 60,968.5 | 1.11× faster |
| arcsinh | 1,024 elements | 18,825.0 | 16,897.5 | 1.11× faster |
| Output reuse: tan | 512 × 3, float64 | 6,540.0 | 5,840.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,081.5 | 67,888.5 | 1.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,350.0 | 1,200.0 | 1.12× faster |
| sinh | 1,024 elements | 8,819.5 | 7,823.5 | 1.13× faster |
| log10 | 1,024 elements | 6,054.0 | 5,357.5 | 1.13× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 2,600.0 | 2,300.0 | 1.13× faster |
| log2 | 1,024 elements | 9,302.0 | 8,221.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,100.8 | 2,732.2 | 1.13× faster |
| Array method: tolist | 1,024 elements | 18,152.0 | 15,953.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 342.0 | 300.1 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 2,100.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,140.0 | 7,110.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| sin out | 512 elements | 3,410.0 | 2,910.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,013.5 | 46,014.5 | 1.17× faster |
| log | 1,024 elements | 5,932.5 | 5,009.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| arctan | 1,024 elements | 5,882.0 | 4,895.5 | 1.20× faster |
| exp | 1,024 elements | 5,828.0 | 4,824.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 860.0 | 710.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.5 | 188.5 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 221.1 | 180.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,760.0 | 3,860.0 | 1.23× faster |
| Array method: transpose | 3 elements | 262.5 | 212.5 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 880.0 | 710.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 262.5 | 210.5 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,380.0 | 11,090.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,280.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,150.0 | 10,630.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 163.5 | 122.0 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,746.4 | 2,747.8 | 1.36× faster |
| Output reuse: sin | 512 × 3, float64 | 5,175.0 | 3,765.0 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Array method: reshape | 3 elements | 221.3 | 160.5 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 630.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 600.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| float64 | scalar 1,024 | 131.5 | 93.0 | 1.41× faster |
| maximum | 1,024 elements | 834.5 | 588.4 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,600.0 | 1.42× faster |
| minimum | 1,024 elements | 833.8 | 585.1 | 1.43× faster |
| divide | 1,024 elements | 1,022.9 | 716.4 | 1.43× faster |
| float64 | scalar 3 | 132.5 | 92.5 | 1.43× faster |
| logical not | 1,024 elements | 1,254.2 | 873.4 | 1.44× faster |
| isnan | 1,024 elements | 723.5 | 502.0 | 1.44× faster |
| iterable | 3 elements | 128.5 | 87.5 | 1.47× faster |
| true divide | 1,024 elements | 1,032.2 | 701.4 | 1.47× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,700.0 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 3,500.0 | 2,350.0 | 1.49× faster |
| iterable | 1,024 elements | 132.0 | 88.5 | 1.49× faster |
| pow | 3 elements | 492.1 | 326.5 | 1.51× faster |
| add | 3 elements | 431.6 | 285.2 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,500.0 | 1.52× faster |
| trunc | 1,024 elements | 784.5 | 516.0 | 1.52× faster |
| sign | 1,024 elements | 1,576.4 | 1,033.5 | 1.53× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,300.0 | 1.54× faster |
| power | 3 elements | 493.0 | 319.8 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,390.0 | 900.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,187.7 | 768.3 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.0 | 350.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 595.0 | 380.0 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 1,300.0 | 830.0 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 440.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,800.0 | 1.57× faster |
| isfinite | 1,024 elements | 746.5 | 475.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,000.0 | 1.58× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 930.0 | 580.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,800.0 | 1.61× faster |
| trunc | 3 elements | 413.0 | 257.0 | 1.61× faster |
| mod | 3 elements | 482.8 | 299.9 | 1.61× faster |
| integer minimum | 1,024 elements, int64 | 875.0 | 541.9 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,810.0 | 1,120.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,700.0 | 1.62× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 153.0 | 94.0 | 1.63× faster |
| Array method: ravel | 3 elements | 152.7 | 93.7 | 1.63× faster |
| integer maximum | 1,024 elements, int64 | 883.6 | 541.3 | 1.63× faster |
| nvarray | 3 elements | 194.3 | 118.0 | 1.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,650.0 | 1,000.0 | 1.65× faster |
| sinh | 3 elements | 434.0 | 263.0 | 1.65× faster |
| subtract | 3 elements | 430.2 | 260.6 | 1.65× faster |
| fmin.different | 1,024 elements | 832.0 | 503.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 1,530.0 | 920.0 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| floor | 1,024 elements | 751.5 | 446.9 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,500.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,300.0 | 770.0 | 1.69× faster |
| fmin | 1,024 elements | 915.5 | 542.0 | 1.69× faster |
| ceil | 1,024 elements | 758.2 | 447.9 | 1.69× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,150.0 | 7,760.0 | 1.69× faster |
| fmax | 3 elements | 463.5 | 273.5 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,870.0 | 1,690.0 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| remainder | 3 elements | 475.3 | 278.8 | 1.70× faster |
| Output reuse: isnan | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| multiply | 3 elements | 451.0 | 262.8 | 1.72× faster |
| empty | 3 elements | 177.4 | 103.1 | 1.72× faster |
| square | 3 elements | 374.5 | 217.5 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,284.7 | 2,486.1 | 1.72× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,550.0 | 3,790.0 | 1.73× faster |
| fmax | 1,024 elements | 944.5 | 545.5 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,062.2 | 612.4 | 1.73× faster |
| fabs | 3 elements | 402.5 | 232.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,450.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| var | 1,024 elements | 11,802.0 | 6,696.5 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| zeros | 3 elements | 188.3 | 106.4 | 1.77× faster |
| signbit | 1,024 elements | 714.5 | 403.5 | 1.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,705.0 | 7,720.0 | 1.78× faster |
| integer true divide | 1,024 elements, int64 | 2,651.2 | 1,491.8 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,250.0 | 3,500.0 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,800.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 3D vector addition | pre-existing rows | 453.5 | 252.7 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,642.5 | 1,468.5 | 1.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 570.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,363.7 | 4,074.8 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,790.0 | 15,370.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,150.0 | 3,400.0 | 1.81× faster |
| fmin | 3 elements | 490.0 | 270.5 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,600.0 | 15,235.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,900.0 | 1.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,320.0 | 725.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| negative | 1,024 elements | 721.3 | 395.9 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,300.0 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 475.0 | 260.0 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,119.5 | 611.8 | 1.83× faster |
| interp.periodic | 1,024 elements | 51,768.5 | 28,289.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| empty like | 3 elements | 332.5 | 181.0 | 1.84× faster |
| Output reuse: power | 8 × 3, float64 | 1,140.0 | 620.0 | 1.84× faster |
| 2D vector addition | pre-existing rows | 456.4 | 247.9 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,200.0 | 12,600.0 | 1.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| linalg.norm | 1,024 elements | 1,530.1 | 829.0 | 1.85× faster |
| logical and | 1,024 elements | 1,584.0 | 858.0 | 1.85× faster |
| floor divide | 3 elements | 478.8 | 258.5 | 1.85× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,500.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,050.0 | 3,800.0 | 1.86× faster |
| integer remainder | 1,024 elements, int64 | 8,132.7 | 4,383.3 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,712.3 | 1,461.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| in-place power | 1,024 elements | 1,300.0 | 700.0 | 1.86× faster |
| true divide | 3 elements | 417.9 | 224.2 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| zeros | 1,024 elements | 328.2 | 175.7 | 1.87× faster |
| where(condition): 1d | 8 elements | 430.0 | 230.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,900.0 | 1.87× faster |
| divide | 3 elements | 420.2 | 224.4 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 5,500.0 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,750.0 | 2,000.0 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 3,918.5 | 2,089.8 | 1.88× faster |
| size | 3 elements | 241.0 | 128.5 | 1.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,157.4 | 4,347.0 | 1.88× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,690.0 | 900.0 | 1.88× faster |
| ndim | 1,024 elements | 204.5 | 108.5 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,128.4 | 597.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 12,600.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,595.0 | 15,135.0 | 1.89× faster |
| integer mod | 1,024 elements, int64 | 8,276.4 | 4,378.0 | 1.89× faster |
| ndim | 3 elements | 200.5 | 106.0 | 1.89× faster |
| var | 3 elements | 9,916.0 | 5,208.0 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 457.3 | 239.6 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,400.0 | 11,200.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,400.0 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| nvarray | 1,024 elements | 333.3 | 173.5 | 1.92× faster |
| size | 1,024 elements | 249.0 | 129.5 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| absolute | 1,024 elements | 755.4 | 392.2 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,950.0 | 2,050.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 5,500.0 | 1.93× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| left shift | 3 elements | 424.7 | 219.7 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| fmin.different | 3 elements | 439.5 | 226.5 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 462.8 | 238.2 | 1.94× faster |
| abs | 1,024 elements | 753.7 | 387.9 | 1.94× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,750.0 | 900.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,700.0 | 12,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| not equal | 1,024 elements | 732.2 | 375.7 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 465.6 | 238.4 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,650.0 | 12,100.0 | 1.95× faster |
| Array method: max | 1,024 elements | 958.8 | 488.1 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 360.0 | 1.97× faster |
| arcsinh | 3 elements | 479.5 | 243.0 | 1.97× faster |
| multiply | 1,024 elements | 817.3 | 413.2 | 1.98× faster |
| less equal | 1,024 elements | 746.0 | 376.8 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 463.4 | 233.9 | 1.98× faster |
| isscalar | 1,024 elements | 647.0 | 326.5 | 1.98× faster |
| arctan | 3 elements | 407.0 | 205.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,850.0 | 12,000.0 | 1.99× faster |
| mod | 1,024 elements | 15,758.0 | 7,926.4 | 1.99× faster |
| integer add | 3 elements, int64 | 432.7 | 217.4 | 1.99× faster |
| remainder | 1,024 elements | 14,981.5 | 7,522.3 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 380.0 | 2.00× faster |
| log2 | 3 elements | 435.5 | 217.5 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,650.0 | 12,300.0 | 2.00× faster |
| square | 1,024 elements | 731.5 | 365.0 | 2.00× faster |
| empty | 1,024 elements | 222.9 | 111.1 | 2.01× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,830.0 | 1,410.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 11,400.0 | 2.01× faster |
| rint | 1,024 elements | 794.0 | 394.0 | 2.02× faster |
| log1p | 3 elements | 412.5 | 204.5 | 2.02× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,700.0 | 11,745.0 | 2.02× faster |
| expm1 | 3 elements | 427.0 | 211.5 | 2.02× faster |
| sin out | 8 elements | 505.0 | 250.0 | 2.02× faster |
| Array method: min | 1,024 elements | 972.8 | 481.1 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 380.0 | 2.03× faster |
| integer multiply | 3 elements, int64 | 433.5 | 213.2 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 2,800.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,800.0 | 2.04× faster |
| isscalar | 3 elements | 667.0 | 327.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,150.0 | 9,350.0 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,490.0 | 2,680.0 | 2.05× faster |
| log | 3 elements | 426.5 | 208.0 | 2.05× faster |
| arcsin | 3 elements | 428.0 | 208.5 | 2.05× faster |
| Array method: flatten | 3 elements | 290.0 | 141.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| right shift | 3 elements | 429.7 | 208.4 | 2.06× faster |
| log10 | 3 elements | 430.0 | 208.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| frombuffer.writable | 1,024 elements | 275.0 | 133.0 | 2.07× faster |
| isinf | 1,024 elements | 755.5 | 365.0 | 2.07× faster |
| frombuffer.writable | 3 elements | 276.5 | 133.5 | 2.07× faster |
| logical or | 3 elements | 451.1 | 217.8 | 2.07× faster |
| normalize | 1,024 elements | 3,409.9 | 1,645.8 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 9,300.0 | 2.08× faster |
| fromiter | 3 elements | 637.5 | 307.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 235.0 | 2.09× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,490.0 | 1,190.0 | 2.09× faster |
| logical xor | 3 elements | 446.2 | 213.2 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| Array method: copy | 3 elements | 285.3 | 136.1 | 2.10× faster |
| pow | 1,024 elements | 18,002.0 | 8,585.5 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| exp | 3 elements | 441.5 | 210.0 | 2.10× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,140.0 | 1,490.0 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,135.0 | 2,430.0 | 2.11× faster |
| power | 1,024 elements | 18,121.0 | 8,573.5 | 2.11× faster |
| greater | 1,024 elements | 735.5 | 347.1 | 2.12× faster |
| integer subtract | 3 elements, int64 | 428.0 | 201.5 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| equal | 1,024 elements | 734.1 | 344.9 | 2.13× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 380.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,450.0 | 4,900.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| arctan2 | 1,024 elements | 13,957.0 | 6,536.1 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| less | 1,024 elements | 733.5 | 342.2 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,150.0 | 1,000.0 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,150.0 | 1,000.0 | 2.15× faster |
| greater equal | 1,024 elements | 738.7 | 343.5 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 457.9 | 212.4 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 484.9 | 224.9 | 2.16× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 630.0 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,800.0 | 12,400.0 | 2.16× faster |
| argmax | 1,024 elements | 1,300.5 | 601.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,350.0 | 12,600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 9,300.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 8,700.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 4,700.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 12,550.0 | 2.18× faster |
| rint | 3 elements | 445.5 | 204.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,350.0 | 9,300.0 | 2.19× faster |
| isinf | 3 elements | 437.0 | 199.5 | 2.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,120.0 | 14,655.0 | 2.19× faster |
| deg2rad | 3 elements | 394.2 | 179.8 | 2.19× faster |
| array | 3 elements | 390.0 | 177.4 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,450.0 | 9,300.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 550.0 | 250.0 | 2.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,650.0 | 750.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 6,233.4 | 2,830.0 | 2.20× faster |
| isnan | 3 elements | 438.5 | 199.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| radians | 3 elements | 392.8 | 177.5 | 2.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,705.0 | 770.0 | 2.21× faster |
| arctan2 | 3 elements | 472.0 | 213.0 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,620.0 | 730.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 12,000.0 | 2.23× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 3D vector component-wise division | pre-existing rows | 448.9 | 201.5 | 2.23× faster |
| integer greater | 1,024 elements, int64 | 820.0 | 367.9 | 2.23× faster |
| isfinite | 3 elements | 435.5 | 194.5 | 2.24× faster |
| integer divmod | 3 elements, int64 | 1,095.6 | 488.1 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.0 | 12,250.0 | 2.24× faster |
| bitwise xor | 3 elements | 426.0 | 189.7 | 2.25× faster |
| rad2deg | 3 elements | 390.0 | 173.4 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,350.0 | 4,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,800.0 | 12,800.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| degrees | 3 elements | 393.1 | 174.4 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,600.0 | 4,700.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,200.0 | 9,400.0 | 2.26× faster |
| integer power | 3 elements, int64 | 426.1 | 188.9 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,950.0 | 2.26× faster |
| bitwise and | 3 elements | 439.8 | 194.8 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 2,500.0 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,750.0 | 2,100.0 | 2.26× faster |
| signbit | 3 elements | 444.5 | 196.5 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 8,700.0 | 2.26× faster |
| integer pow | 3 elements, int64 | 427.2 | 188.5 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 826.3 | 364.5 | 2.27× faster |
| operator.divmod | 3 elements | 1,181.8 | 520.8 | 2.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| matmul | 1,024 elements | 1,050.1 | 461.1 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| cumprod | 1,024 elements | 4,949.7 | 2,170.2 | 2.28× faster |
| integer remainder | 3 elements, int64 | 443.6 | 193.7 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,100.0 | 2.29× faster |
| 2D vector component-wise division | pre-existing rows | 447.1 | 195.2 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 11,700.0 | 2.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| integer greater equal | 1,024 elements, int64 | 827.6 | 360.9 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,700.0 | 12,500.0 | 2.30× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| frombuffer | 3 elements | 288.5 | 125.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| sqrt out | 8 elements | 460.0 | 200.0 | 2.30× faster |
| frombuffer | 1,024 elements | 290.0 | 126.0 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,300.0 | 2.30× faster |
| Output reuse: amax | 512 × 3, float64 | 15,940.0 | 6,920.0 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,800.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| integer mod | 3 elements, int64 | 449.0 | 193.8 | 2.32× faster |
| Array method: astype | 1,024 elements | 1,037.3 | 447.0 | 2.32× faster |
| integer less | 1,024 elements, int64 | 830.5 | 357.3 | 2.32× faster |
| floor divide | 1,024 elements | 15,072.0 | 6,473.1 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.0 | 480.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,150.0 | 2,200.0 | 2.34× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 850.0 | 2.34× faster |
| integer less | 3 elements, int64 | 437.8 | 186.8 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,600.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 436.4 | 186.1 | 2.34× faster |
| dot | 1,024 elements | 816.8 | 347.7 | 2.35× faster |
| Output reuse: amin | 512 × 3, float64 | 16,010.0 | 6,805.0 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| reshape | 1,024 elements | 768.5 | 325.5 | 2.36× faster |
| bitwise or | 3 elements | 454.3 | 192.3 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,100.0 | 2.36× faster |
| integer greater | 3 elements, int64 | 440.2 | 186.1 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,201.2 | 930.3 | 2.37× faster |
| hypot | 3 elements | 434.4 | 183.5 | 2.37× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,635.0 | 690.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| less equal | 3 elements | 448.8 | 188.9 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 437.5 | 183.9 | 2.38× faster |
| floor | 3 elements | 393.4 | 165.3 | 2.38× faster |
| integer not equal | 3 elements, int64 | 442.7 | 186.0 | 2.38× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,095.0 | 460.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 438.3 | 184.0 | 2.38× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,980.0 | 1,250.0 | 2.38× faster |
| bincount | 3 elements | 508.5 | 213.0 | 2.39× faster |
| ceil | 3 elements | 406.0 | 170.0 | 2.39× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,199.8 | 915.3 | 2.40× faster |
| copy | 3 elements | 524.0 | 218.0 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 472.8 | 196.4 | 2.41× faster |
| logical or | 1,024 elements | 1,609.2 | 668.4 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 280.0 | 2.43× faster |
| copysign | 3 elements | 449.5 | 184.5 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: astype | 3 elements | 409.1 | 167.8 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| not equal | 3 elements | 445.0 | 181.9 | 2.45× faster |
| less | 3 elements | 449.2 | 183.6 | 2.45× faster |
| column stack | 1,024 elements | 3,597.5 | 1,467.5 | 2.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,140.0 | 465.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,650.0 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 378.0 | 154.0 | 2.45× faster |
| greater | 3 elements | 450.4 | 183.4 | 2.46× faster |
| logical and | 3 elements | 439.1 | 178.7 | 2.46× faster |
| concatenate | 3 elements | 768.5 | 312.5 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,600.0 | 2.46× faster |
| integer operator.multiply | 3 elements, int64 | 488.2 | 198.2 | 2.46× faster |
| operator.right shift | 3 elements | 466.4 | 189.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,300.0 | 8,600.0 | 2.48× faster |
| greater equal | 3 elements | 452.5 | 182.6 | 2.48× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,835.0 | 740.0 | 2.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,590.0 | 640.0 | 2.48× faster |
| Output reuse: greater | 512 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| integer equal | 1,024 elements, int64 | 774.5 | 311.0 | 2.49× faster |
| equal | 3 elements | 452.2 | 181.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 300.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,050.0 | 7,600.0 | 2.51× faster |
| interp.unordered | 1,024 elements | 38,459.0 | 15,323.0 | 2.51× faster |
| around.decimals | 3 elements | 2,832.0 | 1,125.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 2,000.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,300.0 | 10,800.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 1,800.0 | 2.53× faster |
| integer negative | 1,024 elements, int64 | 727.9 | 287.8 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,500.0 | 8,500.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| nanmin | 1,024 elements, finite/NaN | 3,295.5 | 1,302.5 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,100.0 | 10,700.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,300.0 | 7,600.0 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 165.0 | 2.55× faster |
| operator.left shift | 3 elements | 464.3 | 182.4 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 479.1 | 188.2 | 2.55× faster |
| integer not equal | 1,024 elements, int64 | 793.3 | 310.9 | 2.55× faster |
| arccos | 3 elements | 412.3 | 161.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,700.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,500.0 | 10,750.0 | 2.56× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,200.0 | 10,550.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,000.0 | 7,750.0 | 2.58× faster |
| tan | 3 elements | 402.2 | 155.8 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,350.0 | 9,800.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,700.0 | 2.59× faster |
| Output reuse: signbit | 8 × 3, float64 | 415.0 | 160.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,700.0 | 11,050.0 | 2.60× faster |
| integer operator.power | 1,024 elements, int64 | 2,329.9 | 897.0 | 2.60× faster |
| operator.matmul | 1,024 elements | 1,094.0 | 421.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.0 | 1,750.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| sin | 3 elements | 396.5 | 152.5 | 2.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 883.1 | 339.1 | 2.60× faster |
| operator.floordiv | 3 elements | 483.4 | 185.5 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: fabs | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| cos | 3 elements | 400.0 | 152.6 | 2.62× faster |
| transpose | 1 × 3 | 409.0 | 156.0 | 2.62× faster |
| minimum | 3 elements | 448.7 | 171.1 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| round.decimals | 3 elements | 2,817.0 | 1,073.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: copy | 1,024 elements | 540.6 | 205.2 | 2.63× faster |
| logical not | 3 elements | 401.1 | 152.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,800.0 | 2.64× faster |
| integer positive | 3 elements, int64 | 397.3 | 150.5 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,850.0 | 700.0 | 2.64× faster |
| integer operator.greater | 1,024 elements, int64 | 912.1 | 345.1 | 2.64× faster |
| Array method: flatten | 1,024 elements | 553.3 | 209.2 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,200.0 | 3,100.0 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 635.0 | 240.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,450.0 | 10,750.0 | 2.65× faster |
| Output reuse: sign | 512 × 3, float64 | 1,535.0 | 580.0 | 2.65× faster |
| result type | 3 elements | 221.2 | 83.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| maximum | 3 elements | 447.4 | 168.8 | 2.65× faster |
| bitwise not | 3 elements | 396.1 | 149.3 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.5 | 152.0 | 2.65× faster |
| result type | 1,024 elements | 222.0 | 83.6 | 2.66× faster |
| where(condition): 2d | 512 × 2 | 6,590.0 | 2,480.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 1,900.0 | 2.66× faster |
| logical xor | 1,024 elements | 2,159.7 | 810.3 | 2.67× faster |
| invert | 3 elements | 394.6 | 148.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| shape | 3 elements | 233.5 | 87.5 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 10,000.0 | 2.67× faster |
| operator.xor | 3 elements | 466.8 | 174.7 | 2.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,070.0 | 400.0 | 2.68× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| bitwise invert | 3 elements | 396.8 | 148.2 | 2.68× faster |
| positive | 3 elements | 402.3 | 149.9 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,365.0 | 880.0 | 2.69× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,600.0 | 2.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 405.3 | 150.8 | 2.69× faster |
| nonzero | 3 elements | 618.5 | 230.0 | 2.69× faster |
| integer operator.less | 1,024 elements, int64 | 910.9 | 338.7 | 2.69× faster |
| atleast 1d | 3 elements | 301.5 | 112.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,945.0 | 1,465.0 | 2.69× faster |
| atleast 1d | 1,024 elements | 302.0 | 112.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,400.0 | 8,300.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,350.0 | 500.0 | 2.70× faster |
| unravel index | 3 elements | 898.0 | 332.5 | 2.70× faster |
| reshape | 3 elements | 743.0 | 275.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,000.0 | 7,400.0 | 2.70× faster |
| integer operator.bitwise and | 3 elements, int64 | 487.5 | 180.3 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| diagonal | 32 × 32 | 740.5 | 273.5 | 2.71× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 155.0 | 2.71× faster |
| sign | 3 elements | 404.7 | 149.2 | 2.71× faster |
| nanmax | 1,024 elements, finite/NaN | 3,472.0 | 1,280.0 | 2.71× faster |
| integer minimum | 3 elements, int64 | 442.1 | 162.8 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,800.0 | 4,700.0 | 2.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 932.2 | 342.2 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| integer maximum | 3 elements, int64 | 444.0 | 162.4 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,350.0 | 2.74× faster |
| integer operator.negative | 1,024 elements, int64 | 747.6 | 272.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 490.1 | 178.1 | 2.75× faster |
| integer operator.power | 3 elements, int64 | 480.8 | 174.7 | 2.75× faster |
| count nonzero | 3 elements | 323.0 | 117.0 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| squared length | 1,024 elements | 993.5 | 357.1 | 2.78× faster |
| integer operator.bitwise or | 3 elements, int64 | 494.5 | 177.5 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| concatenate | 1,024 elements | 1,322.5 | 474.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,820.0 | 1,720.0 | 2.80× faster |
| degrees | 1,024 elements | 2,068.0 | 737.9 | 2.80× faster |
| shape | 1,024 elements | 233.0 | 83.0 | 2.81× faster |
| invert | 1,024 elements | 1,072.5 | 381.9 | 2.81× faster |
| integer absolute | 3 elements, int64 | 399.2 | 142.1 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| integer abs | 3 elements, int64 | 401.9 | 142.5 | 2.82× faster |
| random.rand | 1,024 elements | 6,860.0 | 2,432.0 | 2.82× faster |
| bitwise invert | 1,024 elements | 1,072.5 | 378.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| empty like | 1,024 elements | 498.0 | 175.5 | 2.84× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 2,500.0 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 483.5 | 170.2 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 1,900.0 | 2.84× faster |
| bitwise not | 1,024 elements | 1,070.6 | 376.4 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 480.7 | 168.7 | 2.85× faster |
| Arguments: interp period | 512 elements | 22,660.0 | 7,950.0 | 2.85× faster |
| diagonal | 1 × 3 | 773.5 | 270.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 1,900.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 750.0 | 260.0 | 2.88× faster |
| inner | 1,024 elements | 1,181.5 | 409.5 | 2.89× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 350.0 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 490.7 | 169.9 | 2.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| operator.divmod | 1,024 elements | 10,092.7 | 3,493.1 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 486.3 | 168.0 | 2.89× faster |
| linspace: dtype=float64 | 512 samples | 6,855.0 | 2,365.0 | 2.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,580.0 | 890.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,200.0 | 4,550.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,550.0 | 2.90× faster |
| integer operator.less equal | 3 elements, int64 | 487.6 | 167.8 | 2.91× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,530.0 | 870.0 | 2.91× faster |
| Arguments: searchsorted right | 512 elements | 1,280.0 | 440.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 483.1 | 165.4 | 2.92× faster |
| Array method: prod | 3 elements | 734.5 | 251.0 | 2.93× faster |
| transpose | 16 × 64 | 465.5 | 159.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| add | 1,024 elements | 823.8 | 280.6 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| 3D vector absolute value | pre-existing rows | 386.0 | 131.0 | 2.95× faster |
| integer operator.not equal | 1,024 elements, int64 | 865.9 | 292.8 | 2.96× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 250.0 | 2.96× faster |
| atleast 2d | 1,024 elements | 613.0 | 207.0 | 2.96× faster |
| absolute | 3 elements | 410.2 | 138.2 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 2,000.0 | 2.97× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,390.0 | 800.0 | 2.99× faster |
| integer operator.invert | 1,024 elements, int64 | 1,090.5 | 364.1 | 3.00× faster |
| atleast 2d | 3 elements | 609.5 | 203.5 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,404.3 | 802.6 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,100.0 | 6,700.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 340.0 | 3.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,885.0 | 960.0 | 3.01× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,115.0 | 370.0 | 3.01× faster |
| integer operator.equal | 1,024 elements, int64 | 870.4 | 288.8 | 3.01× faster |
| squared distance | 1,024 elements | 2,135.7 | 707.0 | 3.02× faster |
| Output reuse: add | 8 × 3, float64 | 695.0 | 230.0 | 3.02× faster |
| abs | 3 elements | 415.9 | 137.2 | 3.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,430.8 | 471.5 | 3.03× faster |
| Output reuse: clip | 8 × 3, float64 | 2,130.0 | 700.0 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| sqrt | 3 elements | 393.8 | 129.0 | 3.05× faster |
| negative | 3 elements | 411.7 | 134.6 | 3.06× faster |
| bitwise or | 1,024 elements | 1,082.2 | 353.8 | 3.06× faster |
| integer subtract | 1,024 elements, int64 | 1,177.0 | 384.5 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 720.0 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 3D vector unary plus | pre-existing rows | 409.7 | 133.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| flip | 3 elements | 527.5 | 171.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,100.0 | 3.10× faster |
| argmin | 1,024 elements | 1,307.5 | 422.0 | 3.10× faster |
| copy | 1,024 elements | 880.0 | 284.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| where | 1,024 elements | 2,149.3 | 692.0 | 3.11× faster |
| 2D vector absolute value | pre-existing rows | 404.5 | 130.2 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,590.0 | 510.0 | 3.12× faster |
| linspace: retstep=True | 512 samples | 6,315.0 | 2,020.0 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 420.9 | 134.5 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,850.0 | 3.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,700.0 | 1,180.0 | 3.14× faster |
| integer operator.negative | 3 elements, int64 | 429.6 | 137.0 | 3.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,750.0 | 3.14× faster |
| integer operator.positive | 3 elements, int64 | 425.6 | 135.4 | 3.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,800.0 | 5,000.0 | 3.16× faster |
| round.decimals | 1,024 elements | 4,284.5 | 1,355.5 | 3.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| array equiv | 1,024 elements | 2,541.5 | 801.5 | 3.17× faster |
| 2D vector unary plus | pre-existing rows | 412.0 | 129.9 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Array method: prod | 1,024 elements | 1,946.5 | 611.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 611.5 | 191.5 | 3.19× faster |
| integer divmod | 1,024 elements, int64 | 9,289.0 | 2,908.7 | 3.19× faster |
| sort | 3 elements, non-monotonic | 995.0 | 311.5 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,000.0 | 5,300.0 | 3.21× faster |
| linspace: dtype=bool | 512 samples | 7,915.0 | 2,465.0 | 3.21× faster |
| bool | scalar 3 | 289.0 | 90.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 607.0 | 189.0 | 3.21× faster |
| indices | 32 × 32 | 4,238.0 | 1,318.5 | 3.21× faster |
| divmod | 1,024 elements | 14,415.0 | 4,477.0 | 3.22× faster |
| Output reuse: invert | 512 × 3, int64 | 1,290.0 | 400.0 | 3.23× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,650.0 | 1,440.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,150.0 | 1,900.0 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,300.0 | 3.24× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,620.0 | 500.0 | 3.24× faster |
| bool | scalar 1,024 | 282.0 | 87.0 | 3.24× faster |
| divmod | 3 elements | 1,135.5 | 350.3 | 3.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| column stack | 3 elements | 2,331.0 | 715.0 | 3.26× faster |
| linspace: dtype=int64 | 512 samples | 8,560.0 | 2,625.0 | 3.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,960.0 | 600.0 | 3.27× faster |
| take | 1,024 elements | 4,602.0 | 1,408.5 | 3.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,400.0 | 4,100.0 | 3.27× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,000.0 | 5,200.0 | 3.27× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,295.0 | 2,230.0 | 3.27× faster |
| diag | 3 elements | 1,405.5 | 429.5 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 4,000.0 | 3.27× faster |
| array equiv | 3 elements | 1,919.5 | 585.0 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| squeeze | 1 × 3 | 376.5 | 114.5 | 3.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,125.0 | 950.0 | 3.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,145.0 | 1,260.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 1,200.0 | 3.29× faster |
| around.decimals | 1,024 elements | 4,329.0 | 1,314.0 | 3.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,710.0 | 1,125.0 | 3.30× faster |
| Arguments: index range | 512 × 3, float64 | 30,275.0 | 9,175.0 | 3.30× faster |
| flip | 1,024 elements | 530.0 | 160.5 | 3.30× faster |
| bitwise xor | 1,024 elements | 1,149.3 | 348.0 | 3.30× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,900.0 | 4,800.0 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,600.0 | 3.31× faster |
| arange | 3 elements | 552.9 | 166.9 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| Array method: all | 1,024 elements | 2,809.3 | 846.9 | 3.32× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,290.0 | 990.0 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.0 | 1,700.0 | 3.32× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,030.0 | 910.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| unique: return counts | 512 elements | 15,560.0 | 4,660.0 | 3.34× faster |
| bitwise and | 1,024 elements | 1,185.2 | 354.3 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,300.0 | 3.36× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,885.0 | 2,940.0 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| vstack | 1,024 elements | 3,232.0 | 958.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| integer operator.absolute | 3 elements, int64 | 429.2 | 127.0 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,276.2 | 377.6 | 3.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,950.0 | 3.38× faster |
| bincount | 1,024 elements | 1,629.0 | 480.5 | 3.39× faster |
| diag | 32 elements | 1,841.0 | 543.0 | 3.39× faster |
| vecdot | 1,024 elements | 1,023.0 | 301.5 | 3.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,530.0 | 450.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,200.0 | 3.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 220.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| array equal | 3 elements | 1,491.0 | 436.5 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| integer multiply | 1,024 elements, int64 | 1,139.3 | 331.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,380.0 | 400.0 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,555.0 | 740.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| fromiter | 1,024 elements | 17,206.0 | 4,973.5 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,008.7 | 291.2 | 3.46× faster |
| count nonzero | 1,024 elements | 1,083.0 | 312.5 | 3.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 1,500.0 | 3.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Array method: min | 3 elements | 720.4 | 207.0 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.0 | 290.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 4,100.0 | 3.49× faster |
| integer floor divide | 1,024 elements, int64 | 8,537.3 | 2,447.3 | 3.49× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,169.4 | 335.0 | 3.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,050.0 | 300.0 | 3.50× faster |
| Output reuse: round | 512 × 3, float64 | 1,610.0 | 460.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 4,100.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,700.0 | 3.51× faster |
| subtract | 1,024 elements | 1,481.7 | 420.8 | 3.52× faster |
| eye | 32 × 32 | 1,727.5 | 490.0 | 3.53× faster |
| array equal | 1,024 elements | 2,131.0 | 603.5 | 3.53× faster |
| random.rand | 3 elements | 626.0 | 177.0 | 3.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 670.0 | 3.54× faster |
| Array method: max | 3 elements | 744.0 | 210.2 | 3.54× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,678.0 | 9,225.9 | 3.54× faster |
| Arguments: fromiter count | 512 Python integers | 9,680.0 | 2,730.0 | 3.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,700.0 | 3.57× faster |
| ptp | 1,024 elements | 3,034.5 | 850.0 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,029.8 | 287.8 | 3.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 430.0 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,079.2 | 300.7 | 3.59× faster |
| random.uniform | 1,024 elements | 9,130.5 | 2,542.5 | 3.59× faster |
| operator.floordiv | 1,024 elements | 7,963.7 | 2,216.5 | 3.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| ix  | 1,024 elements | 2,231.8 | 619.7 | 3.60× faster |
| Array method: sum | 1,024 elements | 1,006.2 | 278.9 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,019.3 | 282.3 | 3.61× faster |
| linspace: endpoint=False | 512 samples | 5,310.0 | 1,470.0 | 3.61× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.0 | 103.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,600.0 | 3.62× faster |
| trace | 32 × 32 | 1,295.0 | 357.0 | 3.63× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,043.0 | 287.5 | 3.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 220.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,030.7 | 283.2 | 3.64× faster |
| integer add | 1,024 elements, int64 | 1,171.1 | 321.7 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| fliplr | 3 elements | 452.0 | 124.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,016.2 | 278.6 | 3.65× faster |
| flatnonzero | 3 elements | 1,174.0 | 321.0 | 3.66× faster |
| cumsum | 1,024 elements | 4,340.5 | 1,186.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,550.0 | 3.68× faster |
| vstack | 3 elements | 2,509.0 | 681.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,011.5 | 273.9 | 3.69× faster |
| 2D vector negation | pre-existing rows | 425.2 | 115.1 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,600.0 | 3.69× faster |
| Output reuse: sum | 512 × 3, float64 | 7,430.0 | 2,010.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,010.7 | 273.1 | 3.70× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,054.4 | 284.8 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 1,700.0 | 3.71× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,840.0 | 2,115.0 | 3.71× faster |
| moveaxis | 1 × 3 | 2,465.0 | 664.5 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,500.0 | 3.71× faster |
| operator.xor | 1,024 elements | 1,191.5 | 320.4 | 3.72× faster |
| Array method: any | 3 elements | 1,479.0 | 397.5 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,800.0 | 3.72× faster |
| ix  | 3 elements | 2,235.1 | 600.1 | 3.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector negation | pre-existing rows | 425.5 | 114.1 | 3.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,620.0 | 970.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,056.3 | 282.3 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 3,500.0 | 3.74× faster |
| eye | 2 × 2 | 1,413.0 | 377.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,048.2 | 279.5 | 3.75× faster |
| moveaxis | 16 × 64 | 2,477.5 | 660.5 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,050.0 | 279.2 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,200.0 | 3.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,580.0 | 420.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,052.6 | 279.5 | 3.77× faster |
| allclose | 1,024 elements | 22,387.5 | 5,939.0 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,600.0 | 3.78× faster |
| isclose | 1,024 elements | 21,798.0 | 5,767.5 | 3.78× faster |
| Arguments: index range | 8 × 3, float64 | 2,420.0 | 640.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| amax | 1,024 elements | 1,623.9 | 428.9 | 3.79× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,880.0 | 760.0 | 3.79× faster |
| Output reuse: equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 4,100.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Array protocol: iter | 1,024 int64 elements | 33,867.0 | 8,891.8 | 3.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,660.0 | 960.0 | 3.81× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 550.0 | 3.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,490.0 | 390.0 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,083.7 | 283.6 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 1,700.0 | 3.82× faster |
| int64 | scalar 1,024 | 333.0 | 87.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,650.0 | 3,300.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,290.5 | 336.2 | 3.84× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,840.0 | 1,520.0 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,650.0 | 3,800.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| clip | 1,024 elements | 2,687.1 | 694.6 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,036.6 | 267.9 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,350.0 | 3,450.0 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,600.0 | 3,500.0 | 3.89× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,620.0 | 3,500.0 | 3.89× faster |
| isneginf | 1,024 elements | 2,785.5 | 715.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 1,900.0 | 3.89× faster |
| diff | 3 elements | 2,333.0 | 599.0 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,000.0 | 3.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,050.0 | 3.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,460.0 | 630.0 | 3.90× faster |
| intp | scalar 1,024 | 342.0 | 87.5 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,050.0 | 1,800.0 | 3.92× faster |
| amin | 1,024 elements | 1,593.3 | 406.3 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 4,000.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 750.0 | 3.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,260.0 | 320.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: less | 8 × 3, float64 | 750.0 | 190.0 | 3.95× faster |
| positive | 1,024 elements | 865.8 | 219.0 | 3.95× faster |
| int64 | scalar 3 | 332.5 | 84.0 | 3.96× faster |
| Array protocol: iter | 3 int64 elements | 621.9 | 156.8 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,100.0 | 3,800.0 | 3.97× faster |
| unique: return index | 512 elements | 17,630.0 | 4,430.0 | 3.98× faster |
| integer operator.add | 1,024 elements, int64 | 1,231.7 | 308.9 | 3.99× faster |
| intp | scalar 3 | 335.0 | 84.0 | 3.99× faster |
| distance | 1,024 elements | 2,777.6 | 695.3 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,240.0 | 310.0 | 4.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 180.0 | 4.00× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,260.5 | 312.6 | 4.03× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,290.0 | 2,550.0 | 4.04× faster |
| Arguments: searchsorted right | 8 elements | 1,130.0 | 280.0 | 4.04× faster |
| trace | 1 × 3 | 1,293.5 | 319.5 | 4.05× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 180.0 | 4.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,140.0 | 4.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.0 | 1,080.0 | 4.07× faster |
| stack | 1,024 elements | 3,343.5 | 820.0 | 4.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 950.3 | 232.5 | 4.09× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 670.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,180.0 | 530.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,000.0 | 3,400.0 | 4.12× faster |
| Arguments: take clip | 512 × 3, float64 | 6,140.0 | 1,490.0 | 4.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,070.0 | 1,715.0 | 4.12× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,365.0 | 330.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| rollaxis | 16 × 64 | 818.5 | 197.5 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| ravel multi index | 3 elements | 1,145.5 | 275.5 | 4.16× faster |
| determinant | 32 × 32 | 11,021.0 | 2,646.5 | 4.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 300.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| take | 3 elements | 1,136.0 | 271.5 | 4.18× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,590.0 | 380.0 | 4.18× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,800.0 | 430.0 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,400.0 | 3,200.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 1,800.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,950.0 | 3,800.0 | 4.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,890.0 | 450.0 | 4.20× faster |
| identity | 2 × 2 | 1,708.0 | 406.5 | 4.20× faster |
| broadcast arrays | 1,024 elements | 1,460.5 | 347.5 | 4.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 190.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D vector addition | existing row, tuple as right operand | 794.0 | 188.3 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,515.0 | 1,070.0 | 4.22× faster |
| cross | 1,024 × 3 | 25,619.5 | 6,058.5 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 3,750.0 | 4.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,285.0 | 1,010.0 | 4.24× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,570.0 | 370.0 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,500.0 | 4.26× faster |
| linalg.det | 32 × 32 | 11,287.0 | 2,650.3 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,000.0 | 4.27× faster |
| diff | 1,024 elements | 3,199.5 | 747.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,330.0 | 310.0 | 4.29× faster |
| copysign | 1,024 elements | 2,924.0 | 681.0 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,350.0 | 780.0 | 4.29× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 2,300.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 782.5 | 181.7 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 799.2 | 185.4 | 4.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,350.0 | 1,705.0 | 4.31× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,940.0 | 450.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as right operand | 829.0 | 192.1 | 4.32× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| identity | 32 × 32 | 2,244.5 | 519.5 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| rollaxis | 1 × 3 | 815.5 | 187.5 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 830.0 | 190.0 | 4.37× faster |
| all | 1,024 elements | 3,138.4 | 718.0 | 4.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 400.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 791.2 | 180.7 | 4.38× faster |
| full like | 3 elements | 1,180.0 | 269.0 | 4.39× faster |
| integer positive | 1,024 elements, int64 | 944.7 | 215.3 | 4.39× faster |
| full | 3 elements | 887.0 | 202.0 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 798.3 | 181.6 | 4.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,155.0 | 490.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 250.0 | 4.40× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,055.0 | 1,830.0 | 4.40× faster |
| Output reuse: stack | 8 × 3, float64 | 2,950.0 | 670.0 | 4.40× faster |
| 2D vector addition | existing row, tuple as left operand | 794.8 | 180.4 | 4.41× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,785.0 | 2,220.0 | 4.41× faster |
| interp.unordered | 3 elements | 955.5 | 216.5 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 840.0 | 190.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,080.0 | 4.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 1,200.0 | 4.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,400.0 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as right operand | 841.0 | 188.4 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as left operand | 833.2 | 186.4 | 4.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 4,850.0 | 4.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.0 | 540.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 1,850.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 824.9 | 183.3 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 783.1 | 173.8 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 849.7 | 188.4 | 4.51× faster |
| interp | 3 elements | 1,031.5 | 228.5 | 4.51× faster |
| broadcast arrays | 3 elements | 1,502.5 | 331.5 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,150.0 | 5,100.0 | 4.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,350.0 | 4,700.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 840.2 | 184.6 | 4.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 900.0 | 4.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 2,300.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,750.0 | 5,200.0 | 4.57× faster |
| round | 1,024 elements | 1,566.4 | 342.9 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,740.0 | 380.0 | 4.58× faster |
| 3D vector addition | existing row, tuple as left operand | 833.0 | 181.9 | 4.58× faster |
| expand dims | 1,024 elements | 1,527.5 | 333.5 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 823.6 | 179.4 | 4.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,550.0 | 4.59× faster |
| around | 1,024 elements | 1,769.5 | 385.0 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| outer | 1,024 elements | 16,975.5 | 3,680.5 | 4.61× faster |
| prod | 1,024 elements | 2,584.0 | 559.5 | 4.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,940.0 | 420.0 | 4.62× faster |
| vecdot | 3 elements | 882.5 | 191.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,450.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,500.0 | 5,300.0 | 4.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 800.0 | 4.62× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 832.7 | 180.0 | 4.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,750.0 | 4,900.0 | 4.64× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,695.0 | 4,670.0 | 4.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 4,600.0 | 4.65× faster |
| integer true divide | 3 elements, int64 | 1,020.1 | 219.1 | 4.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 5,000.0 | 4.66× faster |
| rad2deg | 1,024 elements | 2,103.9 | 451.4 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 900.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| arange | 1,024 elements | 914.0 | 195.4 | 4.68× faster |
| integer divide | 3 elements, int64 | 1,019.5 | 217.1 | 4.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,815.0 | 1,450.0 | 4.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,950.0 | 5,300.0 | 4.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,500.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 1,400.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 5,000.0 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,300.0 | 4,500.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,350.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,250.0 | 1,100.0 | 4.77× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,850.0 | 2,900.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 670.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,250.0 | 1,500.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| isposinf | 1,024 elements | 3,162.0 | 654.0 | 4.83× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 350.0 | 4.86× faster |
| meshgrid | two 32-element vectors | 14,813.0 | 3,049.0 | 4.86× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 2,900.0 | 4.86× faster |
| integer operator.positive | 1,024 elements, int64 | 968.7 | 199.2 | 4.86× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 590.0 | 4.86× faster |
| nonzero | 1,024 elements | 4,628.5 | 951.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,300.0 | 1,700.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,350.0 | 4.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Output reuse: std | 512 × 3, float64 | 29,920.0 | 6,090.0 | 4.91× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,300.0 | 2,300.0 | 4.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,550.0 | 720.0 | 4.93× faster |
| stack | 3 elements | 2,604.2 | 528.1 | 4.93× faster |
| matmul | 3 elements | 882.3 | 178.8 | 4.93× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,580.0 | 320.0 | 4.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,800.0 | 4,800.0 | 4.96× faster |
| broadcast shapes | 1,024 elements | 1,482.5 | 297.0 | 4.99× faster |
| expand dims | 3 elements | 1,617.5 | 324.0 | 4.99× faster |
| full like | 1,024 elements | 1,545.5 | 309.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.0 | 4,600.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,400.0 | 5.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,650.0 | 1,530.0 | 5.00× faster |
| broadcast shapes | 3 elements | 1,407.5 | 281.0 | 5.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,050.0 | 4,400.0 | 5.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,300.0 | 5.02× faster |
| full | 1,024 elements | 1,227.5 | 244.0 | 5.03× faster |
| flatnonzero | 1,024 elements | 5,248.0 | 1,042.5 | 5.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,815.0 | 360.0 | 5.04× faster |
| searchsorted | 1,024 elements | 15,810.5 | 3,134.5 | 5.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 220.0 | 5.05× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,205.0 | 2,220.0 | 5.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,070.0 | 410.0 | 5.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,750.0 | 4,900.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 850.0 | 5.06× faster |
| right shift | 1,024 elements | 1,949.0 | 385.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,850.0 | 4,500.0 | 5.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,455.0 | 680.0 | 5.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,250.0 | 5.08× faster |
| integer operator.matmul | 3 elements, int64 | 918.7 | 180.5 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,890.0 | 1,940.0 | 5.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,000.0 | 4,700.0 | 5.11× faster |
| where | 3 elements | 933.0 | 181.3 | 5.15× faster |
| Output reuse: mean | 512 × 3, float64 | 10,580.0 | 2,055.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,150.0 | 4,300.0 | 5.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,400.0 | 660.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,370.0 | 3,550.0 | 5.17× faster |
| random.randint | 1,024 elements | 17,270.5 | 3,334.5 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,750.0 | 1,300.0 | 5.19× faster |
| broadcast to | 3 elements | 2,461.5 | 474.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| hstack | 1,024 elements | 2,289.5 | 436.6 | 5.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: var | 512 × 3, float64 | 29,615.0 | 5,580.0 | 5.31× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,350.0 | 1,380.0 | 5.33× faster |
| Arguments: var correction | 512 × 3, float64 | 29,030.0 | 5,450.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 3,150.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,795.0 | 5,770.0 | 5.34× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 505.0 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 33,666.5 | 6,273.1 | 5.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,058.0 | 196.4 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| hypot | 1,024 elements | 5,453.6 | 1,005.7 | 5.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 350.0 | 5.43× faster |
| operator.right shift | 1,024 elements | 2,032.7 | 374.0 | 5.44× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,885.0 | 5,485.0 | 5.45× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,900.0 | 3,100.0 | 5.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,820.0 | 5,640.0 | 5.46× faster |
| Arguments: std correction | 512 × 3, float64 | 30,740.0 | 5,590.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,770.0 | 5,400.0 | 5.51× faster |
| Output reuse: stack | 512 × 3, float64 | 7,910.0 | 1,430.0 | 5.53× faster |
| 2D vector cross product | pre-existing rows | 461.7 | 83.4 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,000.0 | 5.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 790.0 | 5.55× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,170.0 | 570.0 | 5.56× faster |
| argmax | 3 elements | 1,046.0 | 188.0 | 5.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,250.0 | 3,100.0 | 5.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,675.0 | 660.0 | 5.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,405.0 | 790.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 1,700.0 | 5.59× faster |
| searchsorted | 3 elements | 1,121.0 | 200.5 | 5.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 1,800.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 1,700.0 | 5.65× faster |
| broadcast to | 1,024 elements | 2,714.5 | 480.0 | 5.66× faster |
| Array method: mean | 1,024 elements | 3,086.0 | 545.0 | 5.66× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,600.0 | 3,100.0 | 5.68× faster |
| fabs | 1,024 elements | 2,654.5 | 467.0 | 5.68× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,800.0 | 2,250.0 | 5.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 740.0 | 5.69× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| left shift | 1,024 elements | 1,635.2 | 284.9 | 5.74× faster |
| argmin | 3 elements | 1,070.5 | 186.5 | 5.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,700.0 | 5.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 18,450.0 | 3,200.0 | 5.77× faster |
| Arguments: unique equal nan | 512 elements | 14,575.0 | 2,520.0 | 5.78× faster |
| Output reuse: prod | 512 × 3, float64 | 6,685.0 | 1,155.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,600.0 | 3,200.0 | 5.81× faster |
| interp | 1,024 elements | 8,024.5 | 1,380.0 | 5.81× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 190.0 | 5.84× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,750.0 | 470.0 | 5.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,580.0 | 270.0 | 5.85× faster |
| repeat | 3 elements | 1,112.5 | 190.0 | 5.86× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 18,800.0 | 3,200.0 | 5.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,850.0 | 3,200.0 | 5.89× faster |
| around | 3 elements | 1,202.5 | 203.5 | 5.91× faster |
| sum | 1,024 elements | 1,774.5 | 296.7 | 5.98× faster |
| argsort | 3 elements, non-monotonic | 1,333.0 | 222.5 | 5.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Array method: sum | 3 elements | 681.2 | 113.4 | 6.01× faster |
| array | 1,024 elements | 34,271.0 | 5,694.3 | 6.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,405.0 | 730.0 | 6.03× faster |
| Array method: mean | 3 elements | 2,543.0 | 419.5 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 1,600.0 | 6.06× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,980.0 | 3,290.0 | 6.07× faster |
| ravel multi index | 1,024 elements | 6,269.5 | 1,031.0 | 6.08× faster |
| zeros like: dtype=bool | 512 elements | 1,280.0 | 210.0 | 6.10× faster |
| meshgrid | two 3-element vectors | 12,667.5 | 2,061.5 | 6.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,700.0 | 1,090.0 | 6.15× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,240.0 | 12,390.0 | 6.15× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,150.0 | 3,100.0 | 6.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,915.0 | 630.0 | 6.21× faster |
| interp.periodic | 3 elements | 11,992.0 | 1,928.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,080.0 | 11,550.0 | 6.24× faster |
| Output reuse: amax | 8 × 3, float64 | 2,230.0 | 355.0 | 6.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,750.0 | 1,230.0 | 6.30× faster |
| operator.left shift | 1,024 elements | 1,672.0 | 265.3 | 6.30× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,500.0 | 1,030.0 | 6.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,400.0 | 1,800.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,500.0 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 73,160.0 | 11,400.0 | 6.42× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 35,350.0 | 5,500.0 | 6.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,435.0 | 1,000.0 | 6.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,800.0 | 4,000.0 | 6.45× faster |
| zeros like: dtype=float | 512 elements | 1,420.0 | 220.0 | 6.45× faster |
| Array method: all | 3 elements | 1,350.6 | 209.2 | 6.46× faster |
| split | 1,024 elements | 8,581.5 | 1,328.5 | 6.46× faster |
| split | 3 elements | 7,156.0 | 1,104.5 | 6.48× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,180.0 | 490.0 | 6.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| array split | 3 elements | 6,718.0 | 1,032.5 | 6.51× faster |
| array split | 1,024 elements | 7,921.5 | 1,216.5 | 6.51× faster |
| Output reuse: amin | 8 × 3, float64 | 2,285.0 | 350.0 | 6.53× faster |
| std | 1,024 elements | 12,688.5 | 1,943.0 | 6.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,900.0 | 3,200.0 | 6.53× faster |
| radians | 1,024 elements | 2,068.7 | 314.1 | 6.59× faster |
| zeros like: dtype=int | 512 elements | 1,450.0 | 220.0 | 6.59× faster |
| deg2rad | 1,024 elements | 2,070.3 | 313.1 | 6.61× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,605.0 | 9,760.0 | 6.62× faster |
| Array method: any | 1,024 elements | 2,598.5 | 392.0 | 6.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,765.0 | 2,980.0 | 6.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 22,000.0 | 3,300.0 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,470.0 | 4,380.0 | 6.73× faster |
| nansum | 1,024 elements, finite/NaN | 10,240.5 | 1,518.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,245.0 | 480.0 | 6.76× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,355.0 | 940.0 | 6.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,720.0 | 550.0 | 6.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 22,450.0 | 3,300.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 2,800.0 | 6.80× faster |
| operator.matmul | 3 elements | 976.5 | 143.0 | 6.83× faster |
| Output reuse: sum | 8 × 3, float64 | 2,060.0 | 300.0 | 6.87× faster |
| argwhere | 1,024 elements | 7,154.2 | 1,038.8 | 6.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 23,450.0 | 3,400.0 | 6.90× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,470.0 | 930.0 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 700.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 700.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,140.0 | 590.0 | 7.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,700.0 | 2,800.0 | 7.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,790.0 | 680.0 | 7.04× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,140.0 | 860.0 | 7.14× faster |
| ones | 1,024 elements | 1,320.3 | 184.5 | 7.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,530.0 | 5,045.0 | 7.24× faster |
| ones like | 3 elements | 1,415.0 | 195.0 | 7.26× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,630.0 | 360.0 | 7.31× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 24,900.0 | 3,400.0 | 7.32× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,895.0 | 1,075.0 | 7.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,985.0 | 270.0 | 7.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 323,805.0 | 43,680.0 | 7.41× faster |
| round | 3 elements | 1,113.1 | 149.8 | 7.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,900.0 | 2,000.0 | 7.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 27,700.0 | 3,700.0 | 7.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| sin | 1,024 elements | 4,302.6 | 570.2 | 7.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,900.0 | 7.58× faster |
| prod | 3 elements | 1,478.0 | 194.5 | 7.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,400.0 | 4,000.0 | 7.60× faster |
| cos | 1,024 elements | 4,356.8 | 572.6 | 7.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,575.0 | 860.0 | 7.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,370.0 | 440.0 | 7.66× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,072.5 | 2,744.5 | 7.68× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,845.0 | 630.0 | 7.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 28,500.0 | 3,700.0 | 7.70× faster |
| zeros like | 1,024 elements | 1,373.3 | 178.1 | 7.71× faster |
| Arguments: unique options | 512 elements | 36,960.0 | 4,775.0 | 7.74× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,822.5 | 3,327.0 | 7.76× faster |
| inner | 3 elements | 1,035.0 | 133.0 | 7.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,350.0 | 430.0 | 7.79× faster |
| ones like | 1,024 elements | 1,883.5 | 241.5 | 7.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 500.0 | 7.80× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,920.0 | 630.0 | 7.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 1,600.0 | 7.81× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,805.0 | 230.0 | 7.85× faster |
| isneginf | 3 elements | 1,501.0 | 191.0 | 7.86× faster |
| ones | 3 elements | 981.1 | 124.1 | 7.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,980.0 | 620.0 | 8.03× faster |
| cumsum | 3 elements | 1,650.0 | 204.0 | 8.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,960.0 | 610.0 | 8.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,205.0 | 270.0 | 8.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,960.0 | 240.0 | 8.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 500.0 | 8.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,980.0 | 240.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| Arguments: interp period | 8 elements | 11,400.0 | 1,370.0 | 8.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,350.0 | 400.0 | 8.38× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,595.0 | 2,920.0 | 8.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,405.0 | 400.0 | 8.51× faster |
| mean | 1,024 elements | 3,364.5 | 389.5 | 8.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,160.0 | 250.0 | 8.64× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| zeros like | 3 elements | 1,083.0 | 124.4 | 8.71× faster |
| diagflat | 32 elements | 5,424.0 | 623.0 | 8.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,510.0 | 630.0 | 8.75× faster |
| random.uniform | 3 elements | 1,961.5 | 224.0 | 8.76× faster |
| unique: return index | 8 elements | 6,000.0 | 680.0 | 8.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| clip | 3 elements | 2,001.7 | 225.6 | 8.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 450.0 | 8.89× faster |
| indices | 2 × 2 | 3,018.5 | 339.0 | 8.90× faster |
| fliplr | 1,024 elements | 1,091.5 | 122.5 | 8.91× faster |
| outer | 3 elements | 2,326.0 | 260.5 | 8.93× faster |
| ptp | 3 elements | 2,437.0 | 271.5 | 8.98× faster |
| any | 3 elements | 2,247.5 | 250.0 | 8.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,710.0 | 190.0 | 9.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,260.0 | 250.0 | 9.04× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 160.0 | 9.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| 3D vector dot product | pre-existing rows | 755.4 | 82.3 | 9.18× faster |
| 2D vector dot product | pre-existing rows | 752.9 | 82.0 | 9.18× faster |
| hstack | 3 elements | 1,710.8 | 186.2 | 9.19× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,930.0 | 210.0 | 9.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,705.0 | 3,320.0 | 9.25× faster |
| repeat | 1,024 elements | 7,238.5 | 781.5 | 9.26× faster |
| Output reuse: take | 8 × 3, float64 | 1,960.0 | 210.0 | 9.33× faster |
| Output reuse: all | 8 × 3, float64 | 2,335.0 | 250.0 | 9.34× faster |
| linspace | 1,024 elements | 6,400.6 | 684.2 | 9.35× faster |
| amax | 3 elements | 1,357.2 | 144.5 | 9.39× faster |
| amin | 3 elements | 1,338.1 | 141.4 | 9.46× faster |
| dot | 3 elements | 732.9 | 76.6 | 9.57× faster |
| diagflat | 3 elements | 4,793.5 | 500.0 | 9.59× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,900.0 | 2,700.0 | 9.59× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,540.0 | 570.0 | 9.72× faster |
| linspace: dtype=int64 | 8 samples | 6,960.0 | 710.0 | 9.80× faster |
| Output reuse: take | 512 × 3, float64 | 6,340.0 | 640.0 | 9.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,045.0 | 610.0 | 9.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 2,600.0 | 9.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,495.0 | 550.0 | 9.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,050.0 | 400.0 | 10.12× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,870.0 | 480.0 | 10.15× faster |
| Output reuse: all | 512 × 3, float64 | 9,630.0 | 930.0 | 10.35× faster |
| cumprod | 3 elements | 1,466.4 | 140.7 | 10.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,705.0 | 5,520.0 | 10.45× faster |
| linspace: dtype=float64 | 8 samples | 6,080.0 | 580.0 | 10.48× faster |
| sum | 3 elements | 1,395.6 | 133.1 | 10.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,060.0 | 2,000.0 | 10.53× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,825.0 | 5,470.0 | 10.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,750.0 | 5,600.0 | 10.67× faster |
| arccos | 1,024 elements | 6,697.3 | 621.9 | 10.77× faster |
| isposinf | 3 elements | 1,820.5 | 168.0 | 10.84× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,170.0 | 200.0 | 10.85× faster |
| tan | 1,024 elements | 6,724.2 | 618.9 | 10.86× faster |
| unique: axis=0, return counts | 512 × 2 | 227,235.0 | 20,885.0 | 10.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,200.0 | 2,040.0 | 10.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,555.0 | 600.0 | 10.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,670.0 | 5,540.0 | 10.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,535.0 | 1,960.0 | 10.99× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,400.0 | 2,400.0 | 11.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,440.0 | 220.0 | 11.09× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,785.0 | 5,530.0 | 11.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.0 | 2,700.0 | 11.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,490.0 | 5,150.0 | 11.36× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 61,500.0 | 5,400.0 | 11.39× faster |
| 3D vector squared length | pre-existing rows | 830.0 | 72.1 | 11.51× faster |
| 2D vector squared length | pre-existing rows | 828.2 | 71.8 | 11.53× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 160.0 | 11.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,905.0 | 5,080.0 | 11.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 62,650.0 | 5,400.0 | 11.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,505.0 | 300.0 | 11.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,590.0 | 5,010.0 | 11.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,570.0 | 390.0 | 11.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,590.0 | 390.0 | 11.77× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,430.0 | 290.0 | 11.83× faster |
| squared length | 3 elements | 862.2 | 72.6 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.0 | 1,200.0 | 11.92× faster |
| unique: axis=0, return index | 512 × 2 | 242,800.0 | 20,335.0 | 11.94× faster |
| linspace: dtype=bool | 8 samples | 6,475.0 | 540.0 | 11.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.0 | 1,200.0 | 12.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,400.0 | 12.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,720.0 | 220.0 | 12.36× faster |
| nansum | 3 elements, finite/NaN | 4,517.0 | 362.5 | 12.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,750.0 | 1,000.0 | 12.75× faster |
| tile | 1,024 elements | 4,373.0 | 342.5 | 12.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,350.0 | 1,900.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 265,985.0 | 20,585.0 | 12.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,250.0 | 1,100.0 | 12.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,600.0 | 1,200.0 | 13.00× faster |
| mean | 3 elements | 2,898.0 | 220.0 | 13.17× faster |
| linspace: endpoint=False | 8 samples | 4,920.0 | 370.0 | 13.30× faster |
| linspace: retstep=True | 8 samples | 5,455.0 | 410.0 | 13.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,195.0 | 1,340.0 | 13.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| unravel index | 1,024 elements | 15,414.0 | 1,126.5 | 13.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,100.0 | 13.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| any | 1,024 elements | 3,507.0 | 250.0 | 14.03× faster |
| all | 3 elements | 2,097.1 | 147.7 | 14.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 57,150.0 | 4,000.0 | 14.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,870.0 | 550.0 | 14.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 900.0 | 14.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,900.0 | 1,100.0 | 14.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,200.0 | 14.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 300.0 | 14.50× faster |
| tile | 3 elements | 3,003.0 | 203.5 | 14.76× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,840.0 | 260.0 | 14.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,750.0 | 1,200.0 | 14.79× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,925.0 | 4,120.0 | 15.03× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,615.0 | 1,830.0 | 15.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,245.0 | 3,855.0 | 15.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,790.0 | 250.0 | 15.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,615.0 | 3,920.0 | 15.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| Output reuse: mean | 8 × 3, float64 | 4,680.0 | 305.0 | 15.34× faster |
| 3D vector distance | pre-existing rows | 2,147.2 | 139.4 | 15.40× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 58,550.0 | 3,800.0 | 15.41× faster |
| distance | 3 elements | 2,041.1 | 130.8 | 15.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,050.0 | 900.0 | 15.61× faster |
| 2D vector distance | pre-existing rows | 2,140.7 | 136.7 | 15.66× faster |
| random.seed | seed value | 1,658.0 | 105.0 | 15.79× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,020.0 | 190.0 | 15.89× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,935.0 | 3,760.0 | 15.94× faster |
| 3D vector squared distance | pre-existing rows | 1,420.9 | 88.7 | 16.02× faster |
| Output reuse: var | 8 × 3, float64 | 11,290.0 | 700.0 | 16.13× faster |
| linalg.norm | 3 elements | 1,382.0 | 85.3 | 16.20× faster |
| 3D vector length (norm) | pre-existing rows | 1,480.5 | 91.3 | 16.22× faster |
| 2D vector length (norm) | pre-existing rows | 1,474.5 | 90.2 | 16.35× faster |
| Output reuse: any | 512 × 3, float64 | 9,155.0 | 560.0 | 16.35× faster |
| squared distance | 3 elements | 1,459.0 | 89.1 | 16.37× faster |
| 2D vector squared distance | pre-existing rows | 1,427.3 | 86.8 | 16.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,800.0 | 900.0 | 16.44× faster |
| determinant | 3 × 3 | 3,043.5 | 183.5 | 16.59× faster |
| linalg.det | 3 × 3 | 3,068.3 | 183.4 | 16.73× faster |
| argwhere | 3 elements | 2,409.1 | 141.9 | 16.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,500.0 | 850.0 | 17.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,650.0 | 800.0 | 17.06× faster |
| roll | 1,024 elements | 9,614.5 | 551.0 | 17.45× faster |
| Output reuse: std | 8 × 3, float64 | 12,075.0 | 690.0 | 17.50× faster |
| random.randint | 3 elements | 4,910.5 | 280.5 | 17.51× faster |
| unique | 1,024 elements | 13,673.0 | 773.0 | 17.69× faster |
| in-place mod | 1,024 elements | 9,100.0 | 500.0 | 18.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| nanmin | 3 elements, finite/NaN | 3,054.5 | 165.0 | 18.51× faster |
| nanmax | 3 elements, finite/NaN | 2,971.5 | 160.0 | 18.57× faster |
| 3D vector normalization | pre-existing rows | 2,448.5 | 129.7 | 18.88× faster |
| normalize | 3 elements | 2,423.0 | 126.8 | 19.11× faster |
| unique: return counts | 8 elements | 11,520.0 | 600.0 | 19.20× faster |
| 2D vector normalization | pre-existing rows | 2,472.7 | 127.5 | 19.39× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,750.0 | 2,950.0 | 19.58× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,905.0 | 300.0 | 19.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 800.0 | 19.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,950.0 | 800.0 | 19.94× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,405.0 | 770.0 | 20.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 66,965.0 | 3,310.0 | 20.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 31,000.0 | 1,500.0 | 20.67× faster |
| roll | 3 elements | 8,643.0 | 416.0 | 20.78× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,550.0 | 700.0 | 20.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,570.0 | 3,665.0 | 20.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,250.0 | 2,680.0 | 21.36× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,740.0 | 220.0 | 21.55× faster |
| linspace | 3 elements | 5,169.5 | 232.4 | 22.24× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,690.0 | 2,485.0 | 22.41× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,450.0 | 600.0 | 22.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,450.0 | 600.0 | 22.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,790.0 | 965.0 | 22.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,950.0 | 700.0 | 22.79× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,935.0 | 740.0 | 22.89× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,830.0 | 3,370.0 | 23.39× faster |
| Arguments: unique equal nan | 8 elements | 10,545.0 | 450.0 | 23.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,340.0 | 3,380.0 | 23.47× faster |
| Arguments: var correction | 8 × 3, float64 | 11,315.0 | 480.0 | 23.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,015.0 | 2,570.0 | 23.74× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,620.0 | 480.0 | 24.21× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,950.0 | 600.0 | 24.92× faster |
| Array protocol: contains | 3 int64 elements | 1,794.4 | 70.3 | 25.52× faster |
| Arguments: unique options | 8 elements | 20,175.0 | 790.0 | 25.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,250.0 | 500.0 | 26.50× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,010.0 | 450.0 | 26.69× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,480.0 | 420.0 | 27.33× faster |
| Arguments: std correction | 8 × 3, float64 | 12,045.0 | 440.0 | 27.38× faster |
| unique | 3 elements | 7,900.0 | 285.2 | 27.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,940.0 | 430.0 | 27.77× faster |
| std | 3 elements | 10,549.5 | 306.0 | 34.48× faster |
| isclose | 3 elements | 16,496.0 | 471.5 | 34.99× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,465.0 | 980.0 | 46.39× faster |
| unique: axis=0, return index | 8 × 2 | 37,970.0 | 710.0 | 53.48× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,580.0 | 900.0 | 57.31× faster |
| allclose | 3 elements | 17,631.0 | 284.0 | 62.08× faster |
| unique: axis=0, return counts | 8 × 2 | 39,645.0 | 620.0 | 63.94× faster |
| cross | 3 elements | 17,143.5 | 133.2 | 128.70× faster |
| 3D vector cross product | pre-existing rows | 17,868.0 | 138.8 | 128.73× faster |
| Array protocol: repr | 3 int64 elements | 22,271.0 | 110.5 | 201.55× faster |
| coplanar | 4 points | 23,171.0 | 69.0 | 335.81× faster |
| coplanar | 1,024 points | 1,465,688.0 | 2,056.5 | 712.71× faster |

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
