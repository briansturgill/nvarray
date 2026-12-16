# nvarray full benchmark (amd64, windows)

**2026-12-16 14:20 Mountain Standard Time** · **4006 benchmark measurements** · **2003 NumPy comparisons**

nvarray faster than NumPy: **2001/2003**
Median nvarray vs NumPy: **3.51× faster** · Average nvarray vs NumPy: **5.62× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 93.5 | 98.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 93.5 | 95.0 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 52.6 | 52.4 | 1.00× faster |
| ascontiguousarray | 3 elements | 98.0 | 97.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.1 | 52.4 | 1.01× faster |
| Output reuse: exp | 512 × 3, float64 | 7,580.0 | 7,420.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 101.1 | 98.5 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,905.0 | 19,325.0 | 1.03× faster |
| ascontiguousarray | 1,024 elements | 98.5 | 94.5 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,255.0 | 7,860.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,130.0 | 8,550.0 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 27,380.0 | 25,580.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,165.0 | 8,510.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,470.0 | 11,540.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,875.0 | 25,740.0 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,290.0 | 12,185.0 | 1.09× faster |
| Array method: tolist | 3 elements | 136.1 | 124.6 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,780.0 | 8,930.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 245.5 | 223.5 | 1.10× faster |
| Output reuse: log | 512 × 3, float64 | 7,880.0 | 7,170.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,955.5 | 16,876.0 | 1.12× faster |
| expm1 | 1,024 elements | 6,413.5 | 5,706.0 | 1.12× faster |
| arcsin | 1,024 elements | 6,803.0 | 6,048.5 | 1.12× faster |
| log2 | 1,024 elements | 9,274.5 | 8,204.0 | 1.13× faster |
| sinh | 1,024 elements | 8,810.0 | 7,787.0 | 1.13× faster |
| sin out | 512 elements | 2,930.0 | 2,585.0 | 1.13× faster |
| log | 1,024 elements | 5,836.0 | 5,135.0 | 1.14× faster |
| log10 | 1,024 elements | 6,117.0 | 5,359.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 335.5 | 292.6 | 1.15× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,270.0 | 9,825.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 17,167.0 | 14,965.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,105.0 | 7,005.0 | 1.16× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,427.5 | 78,496.5 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,348.5 | 58,416.0 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,993.0 | 66,400.5 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,630.0 | 5,615.0 | 1.18× faster |
| exp | 1,024 elements | 5,776.5 | 4,815.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,069.0 | 45,801.5 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,726.9 | 2,261.5 | 1.21× faster |
| log1p | 1,024 elements | 8,417.0 | 6,968.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 208.5 | 172.5 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,620.0 | 3,780.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 219.1 | 177.8 | 1.23× faster |
| arctan | 1,024 elements | 6,092.0 | 4,922.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 241.0 | 194.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,300.0 | 1.25× faster |
| Array method: transpose | 3 elements | 243.5 | 195.0 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 4,830.0 | 3,855.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,740.0 | 11,280.0 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,765.0 | 11,290.0 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,250.0 | 950.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 171.5 | 129.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| ceil | 1,024 elements | 728.3 | 540.3 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 845.0 | 620.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Array method: reshape | 3 elements | 220.7 | 158.5 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,155.0 | 825.0 | 1.40× faster |
| floor | 1,024 elements | 743.0 | 525.1 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,350.7 | 2,360.3 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 590.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 575.0 | 1.44× faster |
| add | 3 elements | 434.2 | 300.5 | 1.44× faster |
| float64 | scalar 1,024 | 133.0 | 92.0 | 1.45× faster |
| power | 3 elements | 485.7 | 335.0 | 1.45× faster |
| multiply | 3 elements | 421.7 | 287.2 | 1.47× faster |
| float64 | scalar 3 | 137.0 | 93.0 | 1.47× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 590.0 | 1.51× faster |
| pow | 3 elements | 483.1 | 319.7 | 1.51× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,176.9 | 760.8 | 1.55× faster |
| trunc | 1,024 elements | 778.5 | 500.5 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 610.0 | 390.0 | 1.56× faster |
| iterable | 1,024 elements | 142.5 | 90.0 | 1.58× faster |
| fmax | 1,024 elements | 859.0 | 538.5 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 920.0 | 1.61× faster |
| subtract | 3 elements | 426.7 | 265.0 | 1.61× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 415.0 | 1.61× faster |
| sqrt out | 512 elements | 840.0 | 520.0 | 1.62× faster |
| iterable | 3 elements | 142.5 | 88.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,131.9 | 2,498.9 | 1.65× faster |
| Array method: ravel | 3 elements | 152.9 | 91.7 | 1.67× faster |
| fmin | 1,024 elements | 884.0 | 530.0 | 1.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,250.0 | 15,735.0 | 1.67× faster |
| Array method: ravel | 1,024 elements | 152.9 | 91.6 | 1.67× faster |
| minimum | 1,024 elements | 802.2 | 479.4 | 1.67× faster |
| fmin.different | 1,024 elements | 828.0 | 492.5 | 1.68× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 380.0 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 1,027.9 | 610.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,380.0 | 15,570.0 | 1.69× faster |
| isfinite | 1,024 elements | 687.5 | 405.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| integer maximum | 1,024 elements, int64 | 835.2 | 488.2 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| divide | 1,024 elements | 1,082.8 | 630.2 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,870.0 | 1,670.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,958.6 | 4,044.4 | 1.72× faster |
| maximum | 1,024 elements | 814.6 | 473.2 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,057.5 | 610.4 | 1.73× faster |
| remainder | 3 elements | 488.0 | 281.3 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,491.9 | 853.1 | 1.75× faster |
| mod | 3 elements | 473.0 | 270.2 | 1.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,150.0 | 15,390.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 540.0 | 305.0 | 1.77× faster |
| trunc | 3 elements | 413.0 | 232.0 | 1.78× faster |
| integer true divide | 1,024 elements, int64 | 3,047.4 | 1,705.4 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,675.9 | 1,495.6 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,930.0 | 2,710.0 | 1.82× faster |
| fabs | 3 elements | 404.0 | 221.0 | 1.83× faster |
| nvarray | 3 elements | 203.7 | 111.3 | 1.83× faster |
| negative | 1,024 elements | 722.9 | 394.6 | 1.83× faster |
| true divide | 1,024 elements | 1,032.6 | 562.6 | 1.84× faster |
| zeros | 3 elements | 199.3 | 108.4 | 1.84× faster |
| empty | 3 elements | 197.9 | 107.3 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,450.0 | 2,400.0 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,110.0 | 1,675.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| interp.periodic | 1,024 elements | 50,756.0 | 27,239.5 | 1.86× faster |
| zeros | 1,024 elements | 343.9 | 184.5 | 1.86× faster |
| empty like | 3 elements | 328.5 | 176.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| normalize | 1,024 elements | 3,098.6 | 1,650.9 | 1.88× faster |
| absolute | 1,024 elements | 728.5 | 387.1 | 1.88× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,415.0 | 750.0 | 1.89× faster |
| logical and | 1,024 elements | 1,586.2 | 840.6 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,126.7 | 597.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| abs | 1,024 elements | 729.5 | 385.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| size | 3 elements | 248.5 | 131.0 | 1.90× faster |
| less equal | 1,024 elements | 718.8 | 377.5 | 1.90× faster |
| Output reuse: power | 8 × 3, float64 | 1,175.0 | 615.0 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,723.3 | 1,424.7 | 1.91× faster |
| ndim | 1,024 elements | 217.0 | 113.5 | 1.91× faster |
| Array method: min | 1,024 elements | 906.8 | 473.7 | 1.91× faster |
| size | 1,024 elements | 248.0 | 129.5 | 1.92× faster |
| Array method: max | 1,024 elements | 929.9 | 485.3 | 1.92× faster |
| not equal | 1,024 elements | 702.1 | 366.3 | 1.92× faster |
| floor divide | 3 elements | 483.7 | 251.9 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,870.6 | 2,014.1 | 1.92× faster |
| 3D vector addition | pre-existing rows | 468.6 | 243.6 | 1.92× faster |
| subtract | 1,024 elements | 786.1 | 407.4 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,365.1 | 1,224.8 | 1.93× faster |
| ndim | 3 elements | 217.5 | 112.5 | 1.93× faster |
| Output reuse: arctan | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 466.6 | 240.6 | 1.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 670.0 | 1.94× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 370.0 | 1.95× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 370.0 | 1.95× faster |
| arcsinh | 3 elements | 460.5 | 236.5 | 1.95× faster |
| Output reuse: abs | 512 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| isscalar | 3 elements | 642.0 | 328.5 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 620.0 | 1.97× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 380.0 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 486.7 | 246.3 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,500.0 | 9,350.0 | 1.98× faster |
| fromiter | 3 elements | 645.5 | 324.0 | 1.99× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,120.0 | 560.0 | 2.00× faster |
| arcsin | 3 elements | 438.5 | 219.0 | 2.00× faster |
| integer add | 3 elements, int64 | 428.1 | 213.7 | 2.00× faster |
| remainder | 1,024 elements | 14,886.0 | 7,428.8 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 2,257.4 | 1,126.2 | 2.00× faster |
| sinh | 3 elements | 423.0 | 211.0 | 2.00× faster |
| isscalar | 1,024 elements | 660.0 | 329.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,000.0 | 9,950.0 | 2.01× faster |
| integer multiply | 3 elements, int64 | 456.3 | 226.1 | 2.02× faster |
| mod | 1,024 elements | 14,727.5 | 7,285.4 | 2.02× faster |
| equal | 1,024 elements | 700.0 | 345.8 | 2.02× faster |
| array | 3 elements | 379.6 | 187.3 | 2.03× faster |
| less | 1,024 elements | 698.3 | 344.4 | 2.03× faster |
| right shift | 3 elements | 428.0 | 210.6 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 6,012.6 | 2,952.1 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| signbit | 1,024 elements | 676.0 | 331.0 | 2.04× faster |
| left shift | 3 elements | 427.9 | 209.4 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 485.4 | 237.4 | 2.04× faster |
| nvarray | 1,024 elements | 339.1 | 165.5 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,250.0 | 8,400.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| integer mod | 1,024 elements, int64 | 8,978.1 | 4,366.0 | 2.06× faster |
| arctan | 3 elements | 409.0 | 198.5 | 2.06× faster |
| log1p | 3 elements | 403.5 | 195.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,900.0 | 2.07× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,780.0 | 860.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,800.0 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,465.0 | 1,190.0 | 2.07× faster |
| log2 | 3 elements | 436.0 | 209.0 | 2.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,900.0 | 1,390.0 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,440.0 | 690.0 | 2.09× faster |
| expm1 | 3 elements | 428.0 | 205.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,850.0 | 2,800.0 | 2.09× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,472.2 | 4,044.1 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,335.0 | 11,135.0 | 2.10× faster |
| greater equal | 1,024 elements | 719.3 | 342.8 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,700.0 | 810.0 | 2.10× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,250.0 | 4,406.5 | 2.10× faster |
| exp | 3 elements | 431.5 | 205.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| frombuffer.writable | 1,024 elements | 268.0 | 127.5 | 2.10× faster |
| empty | 1,024 elements | 246.0 | 116.9 | 2.10× faster |
| multiply | 1,024 elements | 759.8 | 361.0 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,900.0 | 9,900.0 | 2.11× faster |
| arctan2 | 1,024 elements | 14,244.0 | 6,736.6 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,600.0 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,460.0 | 2,580.0 | 2.12× faster |
| integer power | 1,024 elements, int64 | 2,701.8 | 1,276.1 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| greater | 1,024 elements | 729.3 | 344.3 | 2.12× faster |
| integer subtract | 3 elements, int64 | 436.9 | 206.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,450.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,510.0 | 710.0 | 2.13× faster |
| pow | 1,024 elements | 18,500.0 | 8,688.4 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 9,200.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| rint | 1,024 elements | 751.5 | 351.5 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 750.0 | 350.0 | 2.14× faster |
| square | 3 elements | 410.5 | 191.5 | 2.14× faster |
| 3D vector subtraction | pre-existing rows | 487.3 | 227.2 | 2.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 880.0 | 410.0 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,700.0 | 11,500.0 | 2.15× faster |
| power | 1,024 elements | 19,570.0 | 9,103.6 | 2.15× faster |
| log | 3 elements | 430.5 | 200.0 | 2.15× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| frombuffer.writable | 3 elements | 272.0 | 126.0 | 2.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 475.0 | 220.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| matmul | 1,024 elements | 1,063.0 | 489.5 | 2.17× faster |
| deg2rad | 3 elements | 407.3 | 187.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,700.0 | 8,600.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,450.0 | 5,250.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| degrees | 3 elements | 394.3 | 180.7 | 2.18× faster |
| 2D vector subtraction | pre-existing rows | 487.0 | 223.1 | 2.18× faster |
| log10 | 3 elements | 434.5 | 199.0 | 2.18× faster |
| radians | 3 elements | 406.3 | 185.9 | 2.19× faster |
| integer minimum | 1,024 elements, int64 | 798.3 | 365.2 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| logical xor | 3 elements | 450.1 | 205.6 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,300.0 | 5,150.0 | 2.19× faster |
| Output reuse: add | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| integer less | 1,024 elements, int64 | 792.0 | 360.3 | 2.20× faster |
| rad2deg | 3 elements | 396.5 | 180.3 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| logical or | 3 elements | 452.1 | 205.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,200.0 | 8,700.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,100.0 | 11,800.0 | 2.21× faster |
| unravel index | 3 elements | 939.5 | 424.5 | 2.21× faster |
| dot | 1,024 elements | 818.1 | 369.1 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,100.0 | 5,000.0 | 2.22× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| arctan2 | 3 elements | 471.3 | 211.6 | 2.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| isinf | 1,024 elements | 657.0 | 294.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 850.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| bitwise and | 3 elements | 431.2 | 192.9 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,950.0 | 11,600.0 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 515.0 | 230.0 | 2.24× faster |
| bitwise or | 3 elements | 442.7 | 197.7 | 2.24× faster |
| Array method: copy | 3 elements | 282.9 | 126.2 | 2.24× faster |
| integer floor divide | 3 elements, int64 | 498.5 | 222.3 | 2.24× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 370.0 | 2.24× faster |
| integer greater equal | 1,024 elements, int64 | 809.0 | 360.2 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,800.0 | 12,800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 450.0 | 200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer greater | 1,024 elements, int64 | 797.4 | 353.0 | 2.26× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| integer power | 3 elements, int64 | 463.6 | 204.6 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 807.3 | 356.1 | 2.27× faster |
| integer pow | 3 elements, int64 | 461.5 | 203.3 | 2.27× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 34,492.0 | 15,163.0 | 2.27× faster |
| Array method: flatten | 3 elements | 281.4 | 123.5 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| bitwise xor | 3 elements | 436.0 | 191.1 | 2.28× faster |
| Output reuse: concatenate | 8 × 3, float64 | 890.0 | 390.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,000.0 | 12,700.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 483.2 | 211.5 | 2.28× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 210.0 | 2.29× faster |
| Output reuse: radians | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,750.0 | 1,200.0 | 2.29× faster |
| Output reuse: greater | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 2,120.0 | 920.0 | 2.30× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 1,800.0 | 2.31× faster |
| integer remainder | 1,024 elements, int64 | 9,308.0 | 4,032.9 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| argmax | 1,024 elements | 1,322.5 | 570.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,100.0 | 11,200.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,150.0 | 11,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,200.0 | 11,200.0 | 2.34× faster |
| integer not equal | 3 elements, int64 | 432.6 | 184.4 | 2.35× faster |
| Output reuse: amax | 512 × 3, float64 | 15,655.0 | 6,670.0 | 2.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,690.0 | 720.0 | 2.35× faster |
| integer equal | 3 elements, int64 | 439.5 | 186.9 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,650.0 | 5,800.0 | 2.35× faster |
| column stack | 1,024 elements | 3,511.5 | 1,492.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| logical or | 1,024 elements | 1,570.1 | 662.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| operator.matmul | 1,024 elements | 1,004.0 | 422.5 | 2.38× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| cumprod | 1,024 elements | 5,165.3 | 2,170.8 | 2.38× faster |
| integer operator.multiply | 3 elements, int64 | 474.6 | 199.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| sqrt out | 8 elements | 430.0 | 180.0 | 2.39× faster |
| integer less equal | 3 elements, int64 | 439.7 | 183.3 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 439.5 | 183.2 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| integer negative | 1,024 elements, int64 | 686.0 | 285.7 | 2.40× faster |
| not equal | 3 elements | 443.8 | 184.7 | 2.40× faster |
| Array method: astype | 3 elements | 384.3 | 159.9 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,850.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,650.0 | 1,100.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,000.0 | 8,300.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,050.0 | 9,150.0 | 2.41× faster |
| integer less | 3 elements, int64 | 438.6 | 181.9 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| ceil | 3 elements | 406.6 | 168.2 | 2.42× faster |
| floor divide | 1,024 elements | 15,091.5 | 6,242.2 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 465.7 | 192.2 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 210.0 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 386.5 | 159.0 | 2.43× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 370.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 2,300.0 | 2.43× faster |
| around.decimals | 3 elements | 2,768.5 | 1,136.5 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 1,700.0 | 2.44× faster |
| floor | 3 elements | 406.7 | 166.6 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,000.0 | 10,650.0 | 2.44× faster |
| integer greater | 3 elements, int64 | 438.0 | 179.4 | 2.44× faster |
| integer operator.add | 3 elements, int64 | 471.3 | 193.0 | 2.44× faster |
| integer equal | 1,024 elements, int64 | 772.6 | 316.1 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,200.0 | 5,400.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| hypot | 3 elements | 436.1 | 178.3 | 2.45× faster |
| integer divmod | 3 elements, int64 | 1,061.7 | 433.8 | 2.45× faster |
| isnan | 3 elements | 381.0 | 155.5 | 2.45× faster |
| logical and | 3 elements | 440.6 | 179.6 | 2.45× faster |
| copysign | 3 elements | 451.0 | 183.5 | 2.46× faster |
| equal | 3 elements | 449.5 | 182.6 | 2.46× faster |
| frombuffer | 1,024 elements | 305.5 | 124.0 | 2.46× faster |
| round.decimals | 3 elements | 2,799.5 | 1,134.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,500.0 | 8,300.0 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,500.0 | 7,850.0 | 2.48× faster |
| where(condition): 2d | 8 × 2 | 795.0 | 320.0 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 3,249.0 | 1,306.5 | 2.49× faster |
| greater | 3 elements | 451.5 | 181.5 | 2.49× faster |
| isfinite | 3 elements | 384.5 | 154.5 | 2.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,970.0 | 1,190.0 | 2.50× faster |
| Output reuse: amin | 512 × 3, float64 | 15,955.0 | 6,390.0 | 2.50× faster |
| reshape | 1,024 elements | 724.5 | 290.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,800.0 | 1,520.0 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| integer not equal | 1,024 elements, int64 | 790.0 | 315.1 | 2.51× faster |
| 2D vector component-wise division | pre-existing rows | 470.7 | 187.6 | 2.51× faster |
| less equal | 3 elements | 460.2 | 183.4 | 2.51× faster |
| less | 3 elements | 458.0 | 182.4 | 2.51× faster |
| nanmin | 1,024 elements, finite/NaN | 3,224.0 | 1,281.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 2,900.0 | 2.52× faster |
| operator.divmod | 3 elements | 1,180.0 | 468.3 | 2.52× faster |
| greater equal | 3 elements | 455.6 | 180.8 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,900.0 | 5,500.0 | 2.53× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 360.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| rint | 3 elements | 436.0 | 172.0 | 2.53× faster |
| inner | 1,024 elements | 1,060.0 | 418.0 | 2.54× faster |
| transpose | 16 × 64 | 406.0 | 160.0 | 2.54× faster |
| isinf | 3 elements | 384.5 | 151.5 | 2.54× faster |
| integer operator.less | 1,024 elements, int64 | 855.7 | 336.8 | 2.54× faster |
| squared length | 1,024 elements | 902.4 | 354.8 | 2.54× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| frombuffer | 3 elements | 308.5 | 121.0 | 2.55× faster |
| integer remainder | 3 elements, int64 | 480.1 | 188.3 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: equal | 512 × 3, float64 | 920.0 | 360.0 | 2.56× faster |
| signbit | 3 elements | 432.0 | 169.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,700.0 | 11,200.0 | 2.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,410.0 | 940.0 | 2.56× faster |
| transpose | 1 × 3 | 408.0 | 159.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,300.0 | 10,600.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 2,950.0 | 2.58× faster |
| logical not | 1,024 elements | 1,214.2 | 469.8 | 2.58× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,700.0 | 7,600.0 | 2.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 590.0 | 2.59× faster |
| operator.left shift | 3 elements | 476.1 | 183.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: bincount weights | 8 elements | 625.0 | 240.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,650.0 | 11,000.0 | 2.60× faster |
| sin | 3 elements | 398.4 | 152.6 | 2.61× faster |
| fmax | 3 elements | 476.5 | 182.5 | 2.61× faster |
| fmin | 3 elements | 476.5 | 182.5 | 2.61× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 360.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 7,700.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,850.0 | 6,800.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,650.0 | 10,900.0 | 2.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 892.6 | 339.5 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,300.0 | 10,000.0 | 2.63× faster |
| arccos | 3 elements | 412.6 | 156.4 | 2.64× faster |
| integer operator.negative | 1,024 elements, int64 | 722.0 | 273.5 | 2.64× faster |
| copy | 3 elements | 537.5 | 203.5 | 2.64× faster |
| maximum | 3 elements | 446.9 | 169.1 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,900.0 | 9,800.0 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| atleast 1d | 3 elements | 301.5 | 114.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,350.0 | 510.0 | 2.65× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| logical xor | 1,024 elements | 2,133.0 | 805.6 | 2.65× faster |
| minimum | 3 elements | 448.1 | 169.1 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| nonzero | 3 elements | 587.0 | 221.5 | 2.65× faster |
| atleast 1d | 1,024 elements | 301.0 | 113.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,100.0 | 2,300.0 | 2.65× faster |
| operator.right shift | 3 elements | 481.4 | 181.4 | 2.65× faster |
| concatenate | 1,024 elements | 1,311.5 | 493.0 | 2.66× faster |
| result type | 3 elements | 216.8 | 81.4 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 903.1 | 338.5 | 2.67× faster |
| count nonzero | 3 elements | 313.5 | 117.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,150.0 | 6,800.0 | 2.67× faster |
| operator.floordiv | 3 elements | 506.4 | 189.5 | 2.67× faster |
| Array method: flatten | 1,024 elements | 516.3 | 193.2 | 2.67× faster |
| shape | 1,024 elements | 232.5 | 87.0 | 2.67× faster |
| tan | 3 elements | 403.9 | 151.1 | 2.67× faster |
| integer operator.greater | 1,024 elements, int64 | 900.7 | 336.4 | 2.68× faster |
| Array method: astype | 1,024 elements | 1,105.0 | 411.9 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| where(condition): 2d | 512 × 2 | 7,015.0 | 2,610.0 | 2.69× faster |
| bitwise invert | 3 elements | 397.0 | 147.7 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 485.4 | 180.5 | 2.69× faster |
| result type | 1,024 elements | 216.7 | 80.3 | 2.70× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| invert | 3 elements | 397.5 | 146.7 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,150.0 | 1,900.0 | 2.71× faster |
| isnan | 1,024 elements | 638.5 | 235.5 | 2.71× faster |
| cos | 3 elements | 413.8 | 152.6 | 2.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 449.4 | 165.7 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| reshape | 3 elements | 748.0 | 275.5 | 2.72× faster |
| Array method: copy | 1,024 elements | 518.3 | 190.8 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,950.0 | 2.72× faster |
| interp.unordered | 1,024 elements | 38,389.5 | 14,108.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,715.0 | 630.0 | 2.72× faster |
| concatenate | 3 elements | 805.5 | 295.5 | 2.73× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| bitwise not | 3 elements | 398.8 | 146.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,950.0 | 9,500.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,670.0 | 610.0 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 437.5 | 159.5 | 2.74× faster |
| add | 1,024 elements | 797.5 | 290.5 | 2.75× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,052.0 | 1,111.0 | 2.75× faster |
| bincount | 3 elements | 433.0 | 157.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 410.0 | 2.76× faster |
| integer minimum | 3 elements, int64 | 437.2 | 158.5 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 490.6 | 177.4 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| squared distance | 1,024 elements | 1,912.2 | 690.3 | 2.77× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,110.0 | 400.0 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 475.9 | 171.4 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| integer negative | 3 elements, int64 | 410.7 | 146.2 | 2.81× faster |
| Array protocol: contains | 1,024 int64 elements | 2,258.0 | 803.7 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 160.0 | 2.81× faster |
| atleast 2d | 1,024 elements | 571.0 | 203.0 | 2.81× faster |
| sign | 3 elements | 421.1 | 149.7 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 476.9 | 169.4 | 2.82× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,745.0 | 975.0 | 2.82× faster |
| integer abs | 3 elements, int64 | 395.6 | 140.3 | 2.82× faster |
| shape | 3 elements | 244.0 | 86.5 | 2.82× faster |
| integer absolute | 3 elements, int64 | 396.1 | 140.3 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| integer maximum | 3 elements, int64 | 448.9 | 158.7 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| array equal | 3 elements | 1,438.5 | 505.0 | 2.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,170.0 | 410.0 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 487.8 | 170.5 | 2.86× faster |
| operator.xor | 3 elements | 482.4 | 168.4 | 2.86× faster |
| positive | 3 elements | 400.2 | 139.7 | 2.86× faster |
| square | 1,024 elements | 751.0 | 262.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,000.0 | 1,740.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 1,200.0 | 2.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| Arguments: interp period | 512 elements | 21,630.0 | 7,500.0 | 2.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 450.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 849.8 | 293.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| diagonal | 1 × 3 | 738.5 | 254.5 | 2.90× faster |
| divide | 3 elements | 422.7 | 145.4 | 2.91× faster |
| integer positive | 3 elements, int64 | 401.5 | 137.7 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| integer operator.equal | 1,024 elements, int64 | 852.4 | 290.7 | 2.93× faster |
| true divide | 3 elements | 420.0 | 143.1 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| diagonal | 32 × 32 | 750.5 | 254.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,409.6 | 476.4 | 2.96× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,380.0 | 1,140.0 | 2.96× faster |
| integer operator.equal | 3 elements, int64 | 480.1 | 161.8 | 2.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 934.2 | 314.8 | 2.97× faster |
| random.rand | 1,024 elements | 7,251.0 | 2,439.5 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,430.0 | 480.0 | 2.98× faster |
| integer operator.not equal | 3 elements, int64 | 482.1 | 161.5 | 2.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,150.0 | 720.0 | 2.99× faster |
| integer operator.greater | 3 elements, int64 | 482.6 | 161.2 | 2.99× faster |
| atleast 2d | 3 elements | 605.5 | 202.0 | 3.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 887.4 | 295.9 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 483.2 | 161.1 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| integer operator.less | 3 elements, int64 | 482.6 | 160.7 | 3.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,280.0 | 1,420.0 | 3.01× faster |
| sqrt | 3 elements | 396.0 | 131.3 | 3.02× faster |
| integer operator.greater equal | 3 elements, int64 | 491.0 | 162.3 | 3.03× faster |
| empty like | 1,024 elements | 510.5 | 168.5 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,600.0 | 3.03× faster |
| integer subtract | 1,024 elements, int64 | 1,262.8 | 415.8 | 3.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 982.8 | 323.1 | 3.04× faster |
| Array method: prod | 3 elements | 683.0 | 224.0 | 3.05× faster |
| flip | 3 elements | 481.0 | 157.5 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 946.9 | 309.8 | 3.06× faster |
| absolute | 3 elements | 414.6 | 135.6 | 3.06× faster |
| where | 1,024 elements | 2,168.6 | 709.2 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,700.0 | 3.06× faster |
| flip | 1,024 elements | 480.5 | 157.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| array equiv | 1,024 elements | 2,514.0 | 819.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,900.0 | 3.08× faster |
| unique: return counts | 512 elements | 13,510.0 | 4,385.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,850.0 | 3.08× faster |
| array equal | 1,024 elements | 2,061.5 | 669.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,580.0 | 835.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| abs | 3 elements | 415.3 | 134.2 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| fmin.different | 3 elements | 440.5 | 142.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,400.0 | 3,010.0 | 3.12× faster |
| bitwise and | 1,024 elements | 1,093.7 | 350.2 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 980.8 | 313.8 | 3.13× faster |
| logical not | 3 elements | 405.0 | 129.5 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,900.0 | 3.13× faster |
| negative | 3 elements | 415.8 | 132.6 | 3.14× faster |
| arange | 3 elements | 442.0 | 140.8 | 3.14× faster |
| 2D vector addition | indexed row, tuple as left operand | 924.5 | 294.5 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 6,390.0 | 2,030.0 | 3.15× faster |
| 3D vector addition | indexed row, tuple as right operand | 976.9 | 310.0 | 3.15× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,450.0 | 460.0 | 3.15× faster |
| Arguments: index range | 512 × 3, float64 | 29,695.0 | 9,415.0 | 3.15× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 950.0 | 300.8 | 3.16× faster |
| Array method: all | 1,024 elements | 2,488.3 | 786.7 | 3.16× faster |
| vstack | 1,024 elements | 3,168.0 | 1,001.5 | 3.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 416.3 | 131.4 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| argmin | 1,024 elements | 1,344.5 | 423.0 | 3.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 944.9 | 296.5 | 3.19× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 939.6 | 294.8 | 3.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 987.9 | 309.9 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,950.0 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 770.0 | 3.19× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 460.0 | 3.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,715.0 | 2,100.0 | 3.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,150.0 | 985.0 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 500.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| vecdot | 1,024 elements | 963.5 | 300.5 | 3.21× faster |
| fliplr | 1,024 elements | 410.5 | 128.0 | 3.21× faster |
| bool | scalar 1,024 | 277.5 | 86.5 | 3.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 770.0 | 240.0 | 3.21× faster |
| 3D vector absolute value | pre-existing rows | 405.9 | 126.3 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 946.8 | 294.3 | 3.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,990.0 | 2,170.0 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| round.decimals | 1,024 elements | 4,262.5 | 1,319.5 | 3.23× faster |
| copy | 1,024 elements | 876.5 | 271.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,394.9 | 2,894.3 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| integer operator.negative | 3 elements, int64 | 434.5 | 133.5 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 9,098.6 | 2,794.0 | 3.26× faster |
| Array method: prod | 1,024 elements | 1,792.5 | 550.0 | 3.26× faster |
| around.decimals | 1,024 elements | 4,214.5 | 1,292.5 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D vector absolute value | pre-existing rows | 406.6 | 124.4 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,100.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 973.0 | 297.0 | 3.28× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 979.5 | 298.9 | 3.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 3D vector addition | indexed row, tuple as left operand | 981.8 | 299.5 | 3.28× faster |
| bitwise or | 1,024 elements | 1,146.9 | 349.6 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 713.6 | 216.6 | 3.29× faster |
| bool | scalar 3 | 287.0 | 87.0 | 3.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| bitwise xor | 1,024 elements | 1,152.6 | 349.2 | 3.30× faster |
| Arguments: fromiter count | 512 Python integers | 8,880.0 | 2,690.0 | 3.30× faster |
| divmod | 1,024 elements | 14,237.0 | 4,306.2 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: divide | 8 × 3, float64 | 730.0 | 220.0 | 3.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,650.0 | 1,400.0 | 3.32× faster |
| isclose | 1,024 elements | 19,401.0 | 5,831.5 | 3.33× faster |
| diag | 3 elements | 1,198.5 | 360.0 | 3.33× faster |
| moveaxis | 1 × 3 | 2,390.0 | 717.5 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| moveaxis | 16 × 64 | 2,487.0 | 745.5 | 3.34× faster |
| squeeze | 1 × 3 | 375.5 | 112.5 | 3.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,770.0 | 530.0 | 3.34× faster |
| Output reuse: invert | 512 × 3, int64 | 1,205.0 | 360.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 1,700.0 | 3.35× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| vstack | 3 elements | 2,376.0 | 707.5 | 3.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,080.0 | 2,100.0 | 3.37× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 911.1 | 270.1 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,530.0 | 750.0 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| 2D vector addition | existing row, tuple as right operand | 711.7 | 210.6 | 3.38× faster |
| frombuffer.offset | 3 elements | 629.0 | 186.0 | 3.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,910.0 | 860.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,244.4 | 366.7 | 3.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,650.0 | 780.0 | 3.40× faster |
| linspace: dtype=bool | 512 samples | 7,290.0 | 2,145.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| fliplr | 3 elements | 433.5 | 127.5 | 3.40× faster |
| count nonzero | 1,024 elements | 1,054.0 | 309.5 | 3.41× faster |
| Output reuse: add | 8 × 3, float64 | 750.0 | 220.0 | 3.41× faster |
| integer operator.absolute | 3 elements, int64 | 423.8 | 123.9 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,330.0 | 680.0 | 3.43× faster |
| Array method: max | 3 elements | 705.2 | 205.8 | 3.43× faster |
| 2D vector addition | existing row, tuple as left operand | 717.2 | 209.1 | 3.43× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 947.0 | 275.9 | 3.43× faster |
| linspace: dtype=int64 | 512 samples | 8,265.0 | 2,405.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| Array method: min | 3 elements | 701.4 | 203.8 | 3.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 750.9 | 218.1 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,150.0 | 3,800.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,900.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,900.0 | 4,300.0 | 3.47× faster |
| diff | 3 elements | 2,003.5 | 578.0 | 3.47× faster |
| ptp | 1,024 elements | 2,959.5 | 853.0 | 3.47× faster |
| broadcast arrays | 3 elements | 1,333.5 | 384.0 | 3.47× faster |
| integer add | 1,024 elements, int64 | 1,437.5 | 413.9 | 3.47× faster |
| frombuffer.offset | 1,024 elements | 641.0 | 184.5 | 3.47× faster |
| linspace: retstep=True | 512 samples | 5,840.0 | 1,680.0 | 3.48× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 742.4 | 213.4 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,050.0 | 1,450.0 | 3.48× faster |
| column stack | 3 elements | 2,252.0 | 646.5 | 3.48× faster |
| random.uniform | 1,024 elements | 9,277.0 | 2,662.0 | 3.48× faster |
| integer multiply | 1,024 elements, int64 | 1,145.6 | 328.7 | 3.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,440.0 | 700.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,000.0 | 4,300.0 | 3.49× faster |
| integer operator.positive | 3 elements, int64 | 428.3 | 122.7 | 3.49× faster |
| array equiv | 3 elements | 1,919.0 | 549.5 | 3.49× faster |
| fromiter | 1,024 elements | 17,996.0 | 5,152.0 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,260.0 | 360.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,120.0 | 320.0 | 3.50× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,330.0 | 380.0 | 3.50× faster |
| Array method: sum | 1,024 elements | 958.9 | 273.9 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,900.0 | 4,250.0 | 3.51× faster |
| isneginf | 1,024 elements | 2,226.5 | 634.0 | 3.51× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,775.0 | 790.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,700.0 | 3,900.0 | 3.51× faster |
| Output reuse: subtract | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 1,500.0 | 3.53× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 430.0 | 3.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 1,750.0 | 3.54× faster |
| distance | 1,024 elements | 2,700.1 | 761.9 | 3.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,100.0 | 3.55× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,220.0 | 1,190.0 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 745.0 | 210.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,350.0 | 3.56× faster |
| eye | 32 × 32 | 1,684.0 | 473.5 | 3.56× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,596.0 | 9,152.7 | 3.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 3D vector addition | existing row, tuple as right operand | 758.9 | 212.0 | 3.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,220.0 | 620.0 | 3.58× faster |
| operator.floordiv | 1,024 elements | 8,319.4 | 2,321.6 | 3.58× faster |
| diag | 32 elements | 1,622.5 | 452.5 | 3.59× faster |
| Output reuse: round | 512 × 3, float64 | 1,580.0 | 440.0 | 3.59× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,145.0 | 318.6 | 3.59× faster |
| allclose | 1,024 elements | 21,843.0 | 6,074.0 | 3.60× faster |
| Output reuse: clip | 8 × 3, float64 | 2,230.0 | 620.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,845.0 | 3,565.0 | 3.60× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,060.0 | 570.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| integer true divide | 3 elements, int64 | 1,036.6 | 286.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.5 | 103.0 | 3.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,100.0 | 1,400.0 | 3.64× faster |
| divmod | 3 elements | 1,173.0 | 321.9 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 3,600.0 | 3.65× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 716.4 | 195.8 | 3.66× faster |
| linspace: endpoint=False | 512 samples | 5,130.0 | 1,400.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,430.0 | 390.0 | 3.67× faster |
| intp | scalar 1,024 | 315.5 | 86.0 | 3.67× faster |
| amax | 1,024 elements | 1,630.7 | 444.3 | 3.67× faster |
| sign | 1,024 elements | 1,575.4 | 429.1 | 3.67× faster |
| int64 | scalar 3 | 316.0 | 86.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,350.0 | 2,000.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 3,600.0 | 3.68× faster |
| bincount | 1,024 elements | 1,556.5 | 422.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,800.0 | 3,200.0 | 3.69× faster |
| bitwise invert | 1,024 elements | 1,049.5 | 283.5 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,850.0 | 3,200.0 | 3.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,138.2 | 306.6 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: searchsorted right | 8 elements | 1,040.0 | 280.0 | 3.71× faster |
| Output reuse: copysign | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| invert | 1,024 elements | 1,052.1 | 283.2 | 3.72× faster |
| random.rand | 3 elements | 714.0 | 192.0 | 3.72× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,050.0 | 820.0 | 3.72× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 1,800.0 | 3.72× faster |
| intp | scalar 3 | 316.5 | 85.0 | 3.72× faster |
| int64 | scalar 1,024 | 315.5 | 84.5 | 3.73× faster |
| bitwise not | 1,024 elements | 1,054.1 | 282.1 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,100.0 | 1,900.0 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,100.0 | 1,900.0 | 3.74× faster |
| ix  | 1,024 elements | 2,189.5 | 585.2 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,600.0 | 3,900.0 | 3.74× faster |
| Array protocol: iter | 1,024 int64 elements | 33,159.0 | 8,852.6 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,000.0 | 3,200.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector unary plus | pre-existing rows | 429.4 | 114.3 | 3.76× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,050.0 | 4,800.0 | 3.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.0 | 1,500.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,200.0 | 3,500.0 | 3.77× faster |
| rollaxis | 1 × 3 | 726.0 | 192.5 | 3.77× faster |
| 3D vector unary plus | pre-existing rows | 431.5 | 114.4 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,600.0 | 3,600.0 | 3.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,330.0 | 880.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,250.0 | 3,500.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,250.0 | 3,500.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,900.0 | 4,200.0 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 3,300.0 | 3.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,900.0 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,400.0 | 3,000.0 | 3.80× faster |
| unique: return index | 512 elements | 16,910.0 | 4,450.0 | 3.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: equal | 8 × 3, float64 | 760.0 | 200.0 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 930.0 | 3.81× faster |
| broadcast arrays | 1,024 elements | 1,299.0 | 341.0 | 3.81× faster |
| arange | 1,024 elements | 790.9 | 207.6 | 3.81× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,240.6 | 324.7 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 1,400.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 1,400.0 | 3.82× faster |
| clip | 1,024 elements | 2,770.0 | 724.8 | 3.82× faster |
| operator.xor | 1,024 elements | 1,240.7 | 324.4 | 3.82× faster |
| copysign | 1,024 elements | 2,744.0 | 717.0 | 3.83× faster |
| trace | 32 × 32 | 1,279.5 | 334.0 | 3.83× faster |
| stack | 1,024 elements | 3,132.2 | 817.4 | 3.83× faster |
| flatnonzero | 3 elements | 1,169.0 | 305.0 | 3.83× faster |
| Output reuse: sum | 512 × 3, float64 | 7,150.0 | 1,860.0 | 3.84× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,300.0 | 4,500.0 | 3.84× faster |
| rollaxis | 16 × 64 | 729.5 | 189.5 | 3.85× faster |
| Output reuse: minimum | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 780.5 | 202.6 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 4,100.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,950.0 | 3,100.0 | 3.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,200.0 | 4,200.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,770.0 | 1,495.0 | 3.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,200.0 | 2,900.0 | 3.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,600.0 | 3,000.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| Array method: any | 3 elements | 1,311.0 | 339.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 770.8 | 198.7 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,825.0 | 470.0 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 793.7 | 204.1 | 3.89× faster |
| integer operator.add | 1,024 elements, int64 | 1,146.5 | 294.4 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,850.0 | 1,500.0 | 3.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,625.0 | 670.0 | 3.92× faster |
| take | 3 elements | 1,048.5 | 267.5 | 3.92× faster |
| Output reuse: stack | 8 × 3, float64 | 2,510.0 | 640.0 | 3.92× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,295.0 | 330.0 | 3.92× faster |
| 2D vector subtraction | existing row, tuple as left operand | 744.2 | 189.4 | 3.93× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,300.0 | 4,400.0 | 3.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,180.0 | 300.0 | 3.93× faster |
| ix  | 3 elements | 2,225.8 | 565.5 | 3.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,700.0 | 1,700.0 | 3.94× faster |
| determinant | 32 × 32 | 10,966.0 | 2,782.4 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 190.0 | 3.95× faster |
| Output reuse: less | 8 × 3, float64 | 750.0 | 190.0 | 3.95× faster |
| amin | 1,024 elements | 1,597.1 | 403.6 | 3.96× faster |
| 3D vector addition | existing row, tuple as left operand | 758.9 | 191.6 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,700.0 | 3.97× faster |
| 3D vector negation | pre-existing rows | 439.3 | 110.4 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 250.0 | 4.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,200.0 | 300.0 | 4.00× faster |
| eye | 2 × 2 | 1,469.0 | 366.5 | 4.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,450.0 | 1,850.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 789.5 | 196.0 | 4.03× faster |
| linalg.det | 32 × 32 | 11,251.5 | 2,791.6 | 4.03× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,290.0 | 320.0 | 4.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,440.0 | 1,100.0 | 4.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 20,600.0 | 5,100.0 | 4.04× faster |
| ravel multi index | 3 elements | 1,104.5 | 273.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,200.0 | 3,500.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 2,950.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,800.0 | 2,900.0 | 4.07× faster |
| positive | 1,024 elements | 837.4 | 205.7 | 4.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,400.0 | 2,800.0 | 4.07× faster |
| meshgrid | two 32-element vectors | 13,174.0 | 3,232.0 | 4.08× faster |
| 2D vector negation | pre-existing rows | 448.6 | 110.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 887.7 | 217.2 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as right operand | 817.1 | 199.4 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,350.0 | 3,500.0 | 4.10× faster |
| Output reuse: greater | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| identity | 2 × 2 | 1,682.0 | 409.5 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 900.0 | 4.11× faster |
| integer operator.invert | 1,024 elements, int64 | 1,077.7 | 262.1 | 4.11× faster |
| Array protocol: iter | 3 int64 elements | 642.1 | 156.1 | 4.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,750.0 | 425.0 | 4.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 410.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,735.0 | 420.0 | 4.13× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,570.0 | 380.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,050.0 | 3,400.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 777.4 | 187.7 | 4.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,300.0 | 2,000.0 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 1,800.0 | 4.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,045.0 | 1,450.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,150.0 | 4.17× faster |
| diff | 1,024 elements | 2,890.5 | 692.0 | 4.18× faster |
| cross | 1,024 × 3 | 26,493.5 | 6,327.9 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,860.0 | 920.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,310.0 | 1,026.5 | 4.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 550.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: less equal | 8 × 3, float64 | 760.0 | 180.0 | 4.22× faster |
| Output reuse: greater equal | 8 × 3, float64 | 760.0 | 180.0 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 180.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,450.0 | 2,000.0 | 4.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,525.0 | 1,070.0 | 4.23× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,400.0 | 330.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,730.0 | 1,110.0 | 4.26× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 852.5 | 200.0 | 4.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,400.0 | 1,500.0 | 4.27× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,580.0 | 370.0 | 4.27× faster |
| searchsorted | 1,024 elements | 15,432.5 | 3,605.5 | 4.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,000.0 | 4.30× faster |
| integer divide | 3 elements, int64 | 1,018.4 | 236.5 | 4.31× faster |
| broadcast to | 1,024 elements | 2,382.5 | 550.5 | 4.33× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,645.0 | 380.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,210.0 | 1,660.0 | 4.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,850.0 | 5,000.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 800.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| identity | 32 × 32 | 2,286.5 | 521.5 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| expand dims | 3 elements | 1,464.5 | 333.5 | 4.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| rad2deg | 1,024 elements | 2,087.4 | 473.2 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,950.0 | 1,800.0 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,415.0 | 320.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| trace | 1 × 3 | 1,307.5 | 295.0 | 4.43× faster |
| full like | 3 elements | 1,140.0 | 257.0 | 4.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,200.0 | 5,000.0 | 4.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,380.0 | 760.0 | 4.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 845.0 | 190.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,491.5 | 335.0 | 4.45× faster |
| degrees | 1,024 elements | 2,068.7 | 464.3 | 4.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,345.0 | 1,420.0 | 4.47× faster |
| broadcast to | 3 elements | 2,295.5 | 512.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,100.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Arguments: take clip | 512 × 3, float64 | 6,345.0 | 1,410.0 | 4.50× faster |
| vecdot | 3 elements | 833.5 | 185.0 | 4.51× faster |
| isposinf | 1,024 elements | 2,879.0 | 638.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,550.0 | 4.52× faster |
| stack | 3 elements | 2,340.2 | 517.5 | 4.52× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 860.0 | 190.0 | 4.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 860.0 | 190.0 | 4.53× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 860.0 | 190.0 | 4.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 860.0 | 190.0 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,450.0 | 5,400.0 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,750.0 | 4,800.0 | 4.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,250.0 | 4,900.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,410.0 | 310.0 | 4.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 5,100.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,300.0 | 4,900.0 | 4.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,150.0 | 4.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,050.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,650.0 | 5,400.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,650.0 | 5,400.0 | 4.56× faster |
| broadcast shapes | 1,024 elements | 1,359.5 | 297.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 4,500.0 | 4.58× faster |
| integer positive | 1,024 elements, int64 | 927.1 | 202.2 | 4.59× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 170.0 | 4.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,400.0 | 4.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,100.0 | 2,200.0 | 4.59× faster |
| full | 3 elements | 886.5 | 193.0 | 4.59× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,815.0 | 1,700.0 | 4.60× faster |
| all | 1,024 elements | 3,317.0 | 721.4 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,650.0 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,515.0 | 760.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 1,500.0 | 4.63× faster |
| around | 1,024 elements | 1,802.5 | 388.5 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,600.0 | 5,300.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 4,800.0 | 4.65× faster |
| round | 1,024 elements | 1,588.4 | 340.8 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 4,800.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 900.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,900.0 | 4,900.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,100.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,500.0 | 4,800.0 | 4.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,500.0 | 4.69× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,005.5 | 640.5 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 850.0 | 4.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,650.0 | 1,200.0 | 4.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,950.0 | 1,900.0 | 4.71× faster |
| broadcast shapes | 3 elements | 1,350.5 | 286.5 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| interp.unordered | 3 elements | 938.0 | 198.5 | 4.73× faster |
| searchsorted | 3 elements | 960.0 | 203.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| matmul | 3 elements | 896.6 | 188.9 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,330.0 | 490.0 | 4.76× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| interp | 3 elements | 1,037.5 | 217.5 | 4.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,170.0 | 660.0 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 1,850.0 | 4.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,650.0 | 2,200.0 | 4.84× faster |
| prod | 1,024 elements | 2,576.5 | 532.0 | 4.84× faster |
| Output reuse: var | 512 × 3, float64 | 28,305.0 | 5,840.0 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,500.0 | 5,050.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,580.0 | 530.0 | 4.87× faster |
| full like | 1,024 elements | 1,481.5 | 304.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: std | 512 × 3, float64 | 29,430.0 | 6,020.0 | 4.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,350.0 | 480.0 | 4.90× faster |
| nonzero | 1,024 elements | 4,674.0 | 954.5 | 4.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.0 | 2,100.0 | 4.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 4,550.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 2,150.0 | 4.93× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,300.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| repeat | 3 elements | 990.0 | 198.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,550.0 | 4,300.0 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,895.0 | 5,755.0 | 5.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,100.0 | 4,600.0 | 5.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,300.0 | 5.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,550.0 | 2,100.0 | 5.02× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,200.0 | 5.02× faster |
| where | 3 elements | 936.8 | 186.4 | 5.03× faster |
| Output reuse: radians | 512 × 3, float64 | 2,620.0 | 520.0 | 5.04× faster |
| full | 1,024 elements | 1,195.5 | 237.0 | 5.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,190.0 | 630.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| flatnonzero | 1,024 elements | 5,155.0 | 1,014.0 | 5.08× faster |
| meshgrid | two 3-element vectors | 11,751.5 | 2,310.0 | 5.09× faster |
| right shift | 1,024 elements | 1,943.6 | 381.8 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| integer operator.positive | 1,024 elements, int64 | 957.2 | 187.4 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,300.0 | 5.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,300.0 | 5.12× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,290.0 | 1,620.0 | 5.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,500.0 | 2,050.0 | 5.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,180.0 | 620.0 | 5.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 4,400.0 | 5.14× faster |
| hstack | 1,024 elements | 2,382.3 | 463.6 | 5.14× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,100.0 | 2,160.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,700.0 | 4,400.0 | 5.16× faster |
| Arguments: var correction | 512 × 3, float64 | 28,505.0 | 5,525.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,085.0 | 5,815.0 | 5.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 2,300.0 | 5.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,750.0 | 1,495.0 | 5.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,880.0 | 1,900.0 | 5.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,810.0 | 5,730.0 | 5.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 1,150.0 | 5.22× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,720.0 | 1,860.0 | 5.23× faster |
| Output reuse: stack | 512 × 3, float64 | 7,540.0 | 1,435.0 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,658.5 | 505.0 | 5.26× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,440.0 | 4,065.0 | 5.27× faster |
| outer | 1,024 elements | 16,909.0 | 3,201.5 | 5.28× faster |
| Array protocol: repr | 1,024 int64 elements | 33,534.0 | 6,317.8 | 5.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,800.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,495.0 | 1,765.0 | 5.38× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,530.0 | 470.0 | 5.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,340.0 | 5,450.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.0 | 1,300.0 | 5.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,365.0 | 810.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 1,100.0 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 700.0 | 5.43× faster |
| hypot | 1,024 elements | 5,382.4 | 989.3 | 5.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 900.0 | 5.44× faster |
| integer operator.true divide | 3 elements, int64 | 1,060.5 | 194.7 | 5.45× faster |
| Arguments: std correction | 512 × 3, float64 | 30,110.0 | 5,525.0 | 5.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,100.0 | 5.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.0 | 820.0 | 5.46× faster |
| indices | 32 × 32 | 3,961.0 | 724.0 | 5.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,650.0 | 300.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,850.0 | 4,500.0 | 5.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,050.0 | 5.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,800.0 | 5.54× faster |
| integer floor divide | 1,024 elements, int64 | 14,328.0 | 2,581.6 | 5.55× faster |
| integer operator.matmul | 3 elements, int64 | 925.8 | 166.6 | 5.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,450.0 | 800.0 | 5.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: unique equal nan | 512 elements | 13,785.0 | 2,460.0 | 5.60× faster |
| operator.right shift | 1,024 elements | 2,091.6 | 373.2 | 5.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D vector cross product | pre-existing rows | 436.6 | 77.4 | 5.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,940.0 | 520.0 | 5.65× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,620.0 | 640.0 | 5.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,365.0 | 2,180.0 | 5.67× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,135.0 | 13,055.0 | 5.68× faster |
| fabs | 1,024 elements | 2,589.0 | 455.0 | 5.69× faster |
| random.randint | 1,024 elements | 11,965.5 | 2,102.0 | 5.69× faster |
| argmax | 3 elements | 1,064.5 | 187.0 | 5.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,000.0 | 5.70× faster |
| argsort | 3 elements, non-monotonic | 1,259.5 | 219.5 | 5.74× faster |
| sum | 1,024 elements | 1,713.6 | 297.8 | 5.75× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,090.0 | 12,850.0 | 5.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,550.0 | 2,000.0 | 5.78× faster |
| zeros like: dtype=bool | 8 elements | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: mean | 512 × 3, float64 | 10,540.0 | 1,820.0 | 5.79× faster |
| argmin | 3 elements | 1,081.5 | 186.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| interp | 1,024 elements | 7,999.0 | 1,377.0 | 5.81× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,700.0 | 5.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| left shift | 1,024 elements | 1,631.2 | 280.1 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,750.0 | 300.0 | 5.83× faster |
| Array method: sum | 3 elements | 663.3 | 112.9 | 5.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| take | 1,024 elements | 4,483.5 | 759.5 | 5.90× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,440.0 | 750.0 | 5.92× faster |
| array split | 1,024 elements | 6,842.0 | 1,155.5 | 5.92× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,665.0 | 11,220.0 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,700.0 | 1,800.0 | 5.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,700.0 | 5.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 740.0 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| split | 1,024 elements | 7,634.0 | 1,270.0 | 6.01× faster |
| around | 3 elements | 1,200.0 | 199.5 | 6.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,250.0 | 2,700.0 | 6.02× faster |
| array | 1,024 elements | 36,162.0 | 5,978.4 | 6.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,150.0 | 1,010.0 | 6.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,005.0 | 2,130.0 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,700.0 | 6.11× faster |
| array split | 3 elements | 5,955.5 | 971.0 | 6.13× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,950.0 | 970.0 | 6.13× faster |
| split | 3 elements | 6,650.5 | 1,083.0 | 6.14× faster |
| ravel multi index | 1,024 elements | 6,192.5 | 1,007.5 | 6.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,700.0 | 6.15× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,290.0 | 2,160.0 | 6.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,500.0 | 1,700.0 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,500.0 | 1,700.0 | 6.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,665.0 | 11,200.0 | 6.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 450.0 | 6.22× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,870.0 | 620.0 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,750.0 | 600.0 | 6.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Array method: all | 3 elements | 1,345.2 | 213.5 | 6.30× faster |
| radians | 1,024 elements | 2,048.4 | 324.7 | 6.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,320.0 | 3,050.0 | 6.33× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,250.0 | 4,445.0 | 6.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,800.0 | 6.36× faster |
| Array method: any | 1,024 elements | 2,266.5 | 356.0 | 6.37× faster |
| zeros like: dtype=int | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| operator.left shift | 1,024 elements | 1,729.6 | 269.6 | 6.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,705.0 | 1,200.0 | 6.42× faster |
| deg2rad | 1,024 elements | 2,054.4 | 319.9 | 6.42× faster |
| zeros like: dtype=float | 8 elements | 1,350.0 | 210.0 | 6.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 800.0 | 6.44× faster |
| zeros like: dtype=bool | 512 elements | 1,450.0 | 225.0 | 6.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,155.0 | 3,110.0 | 6.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 240.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,850.0 | 6.53× faster |
| Array method: mean | 3 elements | 2,313.0 | 354.0 | 6.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,780.0 | 730.0 | 6.55× faster |
| zeros like: dtype=int | 512 elements | 1,580.0 | 240.0 | 6.58× faster |
| Output reuse: round | 8 × 3, float64 | 1,190.0 | 180.0 | 6.61× faster |
| argwhere | 1,024 elements | 7,325.0 | 1,107.9 | 6.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,685.0 | 1,010.0 | 6.62× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,330.0 | 500.0 | 6.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 900.0 | 6.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,700.0 | 2,800.0 | 6.68× faster |
| ones | 1,024 elements | 1,240.3 | 185.5 | 6.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,150.0 | 470.0 | 6.70× faster |
| operator.matmul | 3 elements | 913.5 | 136.0 | 6.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,100.0 | 6.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,950.0 | 4,300.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 900.0 | 6.78× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,120.0 | 460.0 | 6.78× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,800.0 | 6.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 1,100.0 | 6.82× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,930.0 | 575.0 | 6.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 3,050.0 | 6.85× faster |
| ones like | 3 elements | 1,323.5 | 193.0 | 6.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,485.0 | 360.0 | 6.90× faster |
| Output reuse: prod | 512 × 3, float64 | 6,460.0 | 930.0 | 6.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,550.0 | 3,100.0 | 6.95× faster |
| Arguments: unique options | 512 elements | 33,405.0 | 4,800.0 | 6.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,750.0 | 4,845.0 | 6.97× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,140.0 | 880.0 | 6.98× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,010.0 | 860.0 | 6.99× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,784.0 | 1,684.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,455.0 | 2,635.0 | 7.00× faster |
| Output reuse: amin | 8 × 3, float64 | 2,455.0 | 350.0 | 7.01× faster |
| zeros like: dtype=float | 512 elements | 1,620.0 | 230.0 | 7.04× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,360.0 | 900.0 | 7.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 450.0 | 7.11× faster |
| inner | 3 elements | 923.0 | 129.5 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 700.0 | 7.14× faster |
| ones like | 1,024 elements | 1,728.0 | 240.5 | 7.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,350.0 | 880.0 | 7.22× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,600.0 | 7.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,120.0 | 430.0 | 7.26× faster |
| indices | 2 × 2 | 2,530.0 | 347.5 | 7.28× faster |
| prod | 3 elements | 1,369.0 | 188.0 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,100.0 | 700.0 | 7.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,170.0 | 160.0 | 7.31× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,830.0 | 250.0 | 7.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,350.0 | 1,000.0 | 7.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,000.0 | 7.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,000.0 | 270.0 | 7.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,300.0 | 7.42× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 315,810.0 | 42,490.0 | 7.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,280.0 | 970.0 | 7.51× faster |
| Output reuse: amax | 8 × 3, float64 | 2,480.0 | 330.0 | 7.52× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,746.0 | 3,403.5 | 7.56× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,670.0 | 615.0 | 7.59× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| sin | 1,024 elements | 4,312.4 | 567.4 | 7.60× faster |
| cos | 1,024 elements | 4,372.0 | 573.1 | 7.63× faster |
| ones | 3 elements | 938.8 | 122.8 | 7.64× faster |
| zeros like | 1,024 elements | 1,418.7 | 185.5 | 7.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,750.0 | 4,150.0 | 7.65× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,245.0 | 2,767.5 | 7.68× faster |
| Output reuse: sum | 8 × 3, float64 | 2,150.0 | 280.0 | 7.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,700.0 | 220.0 | 7.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,985.0 | 640.0 | 7.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| mean | 1,024 elements | 3,083.0 | 394.5 | 7.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,650.0 | 590.0 | 7.88× faster |
| round | 3 elements | 1,173.0 | 148.6 | 7.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,200.0 | 7.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,140.0 | 270.0 | 7.93× faster |
| random.uniform | 3 elements | 1,945.5 | 243.5 | 7.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 10,965.0 | 1,370.0 | 8.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,910.0 | 610.0 | 8.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,200.0 | 3,200.0 | 8.19× faster |
| Output reuse: prod | 8 × 3, float64 | 2,130.0 | 260.0 | 8.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,200.0 | 8.25× faster |
| ptp | 3 elements | 2,422.0 | 293.0 | 8.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,070.0 | 250.0 | 8.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| linspace | 1,024 elements | 6,191.1 | 741.6 | 8.35× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,050.0 | 600.0 | 8.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,780.0 | 3,655.0 | 8.42× faster |
| clip | 3 elements | 2,059.8 | 244.3 | 8.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,700.0 | 8.47× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 400.0 | 8.47× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,670.0 | 2,910.0 | 8.48× faster |
| hstack | 3 elements | 1,676.2 | 197.7 | 8.48× faster |
| cumsum | 3 elements | 1,677.0 | 197.5 | 8.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,040.0 | 240.0 | 8.50× faster |
| repeat | 1,024 elements | 6,695.0 | 781.5 | 8.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,490.0 | 640.0 | 8.58× faster |
| isneginf | 3 elements | 1,441.5 | 166.5 | 8.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,820.0 | 210.0 | 8.67× faster |
| dot | 3 elements | 718.4 | 82.5 | 8.71× faster |
| outer | 3 elements | 2,105.5 | 241.0 | 8.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| zeros like | 3 elements | 1,122.5 | 128.0 | 8.77× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,020.0 | 230.0 | 8.78× faster |
| diagflat | 32 elements | 4,723.0 | 537.5 | 8.79× faster |
| 3D vector dot product | pre-existing rows | 663.3 | 75.3 | 8.81× faster |
| tile | 1,024 elements | 3,281.0 | 368.5 | 8.90× faster |
| 2D vector dot product | pre-existing rows | 666.7 | 74.8 | 8.91× faster |
| interp.periodic | 3 elements | 10,759.0 | 1,207.0 | 8.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,300.0 | 1,600.0 | 8.94× faster |
| unique: return index | 8 elements | 5,555.0 | 620.0 | 8.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| any | 3 elements | 2,261.5 | 249.5 | 9.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,260.0 | 580.0 | 9.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,200.0 | 900.0 | 9.11× faster |
| linspace: dtype=int64 | 8 samples | 6,475.0 | 710.0 | 9.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 900.0 | 9.22× faster |
| Output reuse: all | 8 × 3, float64 | 2,310.0 | 250.0 | 9.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| amax | 3 elements | 1,351.4 | 143.3 | 9.43× faster |
| amin | 3 elements | 1,335.1 | 141.5 | 9.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,450.0 | 1,400.0 | 9.61× faster |
| Output reuse: take | 512 × 3, float64 | 6,060.0 | 630.0 | 9.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,760.0 | 180.0 | 9.78× faster |
| Output reuse: any | 8 × 3, float64 | 2,450.0 | 250.0 | 9.80× faster |
| diagflat | 3 elements | 4,252.0 | 433.5 | 9.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,635.0 | 470.0 | 9.86× faster |
| linspace: dtype=float64 | 8 samples | 5,540.0 | 560.0 | 9.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,585.0 | 160.0 | 9.91× faster |
| sum | 3 elements | 1,360.8 | 137.3 | 9.91× faster |
| nansum | 1,024 elements, finite/NaN | 10,061.5 | 1,013.0 | 9.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,700.0 | 9.94× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,040.0 | 205.0 | 9.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,475.0 | 550.0 | 9.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,000.0 | 800.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 300.0 | 10.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,100.0 | 800.0 | 10.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,685.0 | 2,040.0 | 10.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,500.0 | 2,500.0 | 10.20× faster |
| var | 1,024 elements | 11,349.0 | 1,111.0 | 10.22× faster |
| std | 1,024 elements | 11,945.0 | 1,167.0 | 10.24× faster |
| tan | 1,024 elements | 6,299.7 | 615.1 | 10.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,285.0 | 2,060.0 | 10.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,495.0 | 530.0 | 10.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,445.0 | 620.0 | 10.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,100.0 | 2,500.0 | 10.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,195.0 | 210.0 | 10.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,680.0 | 5,420.0 | 10.46× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,210.0 | 210.0 | 10.52× faster |
| cumprod | 3 elements | 1,579.5 | 149.2 | 10.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,050.0 | 1,980.0 | 10.63× faster |
| Output reuse: all | 512 × 3, float64 | 10,105.0 | 950.0 | 10.64× faster |
| unique: axis=0, return counts | 512 × 2 | 234,485.0 | 21,760.0 | 10.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,850.0 | 1,650.0 | 10.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 300.0 | 10.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,550.0 | 420.0 | 10.83× faster |
| arccos | 1,024 elements | 6,690.1 | 617.4 | 10.84× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,390.0 | 5,290.0 | 10.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,930.0 | 270.0 | 10.85× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,660.0 | 5,580.0 | 11.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 1,600.0 | 11.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,030.0 | 5,390.0 | 11.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,580.0 | 410.0 | 11.17× faster |
| 3D vector squared length | pre-existing rows | 739.0 | 66.0 | 11.20× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,435.0 | 5,290.0 | 11.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,890.0 | 5,330.0 | 11.24× faster |
| squared length | 3 elements | 792.7 | 70.3 | 11.28× faster |
| linspace: dtype=bool | 8 samples | 6,550.0 | 580.0 | 11.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,310.0 | 5,325.0 | 11.33× faster |
| 2D vector squared length | pre-existing rows | 736.7 | 64.6 | 11.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,260.0 | 5,215.0 | 11.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,200.0 | 11.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 300.0 | 11.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 4,700.0 | 11.77× faster |
| linspace: endpoint=False | 8 samples | 4,720.0 | 400.0 | 11.80× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 4,600.0 | 11.85× faster |
| mean | 3 elements | 2,655.0 | 222.5 | 11.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,030.0 | 170.0 | 11.94× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,750.0 | 1,150.0 | 11.96× faster |
| unique: axis=0, return index | 512 × 2 | 255,690.0 | 21,325.0 | 11.99× faster |
| isposinf | 3 elements | 1,900.5 | 158.5 | 11.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 400.0 | 12.00× faster |
| linspace: retstep=True | 8 samples | 5,185.0 | 430.0 | 12.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,650.0 | 1,200.0 | 12.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,820.0 | 230.0 | 12.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,900.0 | 1,200.0 | 12.42× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,045.0 | 560.0 | 12.58× faster |
| unravel index | 1,024 elements | 15,603.5 | 1,235.5 | 12.63× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,488.0 | 748.0 | 12.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,400.0 | 2,300.0 | 12.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 1,000.0 | 12.80× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 286,660.0 | 22,335.0 | 12.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,670.0 | 280.0 | 13.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,800.0 | 1,200.0 | 13.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 31,800.0 | 2,400.0 | 13.25× faster |
| tile | 3 elements | 2,747.0 | 206.0 | 13.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,050.0 | 1,200.0 | 13.38× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,780.0 | 280.0 | 13.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,785.0 | 1,390.0 | 13.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 1,100.0 | 13.55× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,940.0 | 1,890.0 | 13.72× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,575.0 | 260.0 | 13.75× faster |
| any | 1,024 elements | 3,476.5 | 250.5 | 13.88× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,100.0 | 1,800.0 | 13.94× faster |
| all | 3 elements | 2,145.3 | 150.8 | 14.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| random.seed | seed value | 1,397.5 | 98.0 | 14.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 300.0 | 14.33× faster |
| distance | 3 elements | 2,021.3 | 140.3 | 14.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 900.0 | 14.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 900.0 | 14.44× faster |
| linalg.norm | 3 elements | 1,338.7 | 92.4 | 14.49× faster |
| 2D vector length (norm) | pre-existing rows | 1,242.8 | 85.3 | 14.57× faster |
| 2D vector distance | pre-existing rows | 1,854.7 | 126.8 | 14.63× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,960.0 | 270.0 | 14.67× faster |
| 3D vector length (norm) | pre-existing rows | 1,265.0 | 85.9 | 14.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 3D vector distance | pre-existing rows | 1,907.3 | 128.6 | 14.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 1,000.0 | 14.85× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,390.0 | 4,060.0 | 14.87× faster |
| argwhere | 3 elements | 2,293.7 | 152.9 | 15.00× faster |
| squared distance | 3 elements | 1,317.0 | 87.5 | 15.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,355.0 | 3,975.0 | 15.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,540.0 | 3,970.0 | 15.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,260.0 | 3,950.0 | 15.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,150.0 | 850.0 | 15.47× faster |
| 3D vector squared distance | pre-existing rows | 1,245.8 | 80.5 | 15.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| determinant | 3 × 3 | 2,898.1 | 186.2 | 15.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,120.0 | 200.0 | 15.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| roll | 1,024 elements | 8,294.5 | 524.0 | 15.83× faster |
| 2D vector squared distance | pre-existing rows | 1,235.1 | 77.9 | 15.85× faster |
| linalg.det | 3 × 3 | 2,937.1 | 184.5 | 15.92× faster |
| random.randint | 3 elements | 4,779.5 | 299.0 | 15.98× faster |
| roll | 3 elements | 7,291.5 | 453.5 | 16.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,835.0 | 230.0 | 16.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,750.0 | 400.0 | 16.88× faster |
| nanmax | 3 elements, finite/NaN | 2,810.5 | 166.5 | 16.88× faster |
| Output reuse: var | 8 × 3, float64 | 11,685.0 | 690.0 | 16.93× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,795.0 | 1,870.0 | 17.00× faster |
| Output reuse: mean | 8 × 3, float64 | 4,775.0 | 280.0 | 17.05× faster |
| unique | 1,024 elements | 13,574.0 | 794.4 | 17.09× faster |
| Output reuse: any | 512 × 3, float64 | 9,060.0 | 530.0 | 17.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| normalize | 3 elements | 2,304.2 | 131.4 | 17.54× faster |
| nanmin | 3 elements, finite/NaN | 2,889.0 | 164.5 | 17.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,200.0 | 800.0 | 17.75× faster |
| unique: return counts | 8 elements | 9,790.0 | 550.0 | 17.80× faster |
| in-place mod | 1,024 elements | 8,900.0 | 500.0 | 17.80× faster |
| 2D vector normalization | pre-existing rows | 2,142.4 | 118.8 | 18.03× faster |
| 3D vector normalization | pre-existing rows | 2,165.4 | 119.7 | 18.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,720.0 | 865.0 | 18.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,050.0 | 750.0 | 18.73× faster |
| linspace | 3 elements | 4,898.5 | 251.9 | 19.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,750.0 | 600.0 | 19.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,760.0 | 2,940.0 | 19.65× faster |
| Output reuse: std | 8 × 3, float64 | 12,240.0 | 620.0 | 19.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,165.0 | 710.0 | 19.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,825.0 | 540.0 | 20.05× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,010.0 | 3,655.0 | 20.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,580.0 | 220.0 | 20.82× faster |
| Arguments: unique equal nan | 8 elements | 9,725.0 | 460.0 | 21.14× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,240.0 | 910.0 | 21.14× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,175.0 | 2,640.0 | 21.28× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,050.0 | 700.0 | 21.50× faster |
| Arguments: var correction | 8 × 3, float64 | 10,880.0 | 500.0 | 21.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,565.0 | 3,730.0 | 21.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,190.0 | 280.0 | 22.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 550.0 | 22.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,350.0 | 600.0 | 22.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,625.0 | 2,625.0 | 22.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,200.0 | 500.0 | 22.40× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,650.0 | 3,630.0 | 22.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,645.0 | 3,340.0 | 22.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,350.0 | 700.0 | 23.36× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,405.0 | 2,490.0 | 23.46× faster |
| Arguments: unique options | 8 elements | 18,540.0 | 790.0 | 23.47× faster |
| Array protocol: contains | 3 int64 elements | 1,708.6 | 71.7 | 23.83× faster |
| nansum | 3 elements, finite/NaN | 4,267.0 | 179.0 | 23.84× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,100.0 | 600.0 | 25.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,755.0 | 460.0 | 25.55× faster |
| unique with inverse indices | 8 elements, float64, reversed | 18,100.0 | 700.0 | 25.86× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,900.0 | 420.0 | 25.95× faster |
| Arguments: std correction | 8 × 3, float64 | 11,455.0 | 430.0 | 26.64× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,480.0 | 410.0 | 28.00× faster |
| unique | 3 elements | 7,700.0 | 266.9 | 28.85× faster |
| isclose | 3 elements | 14,942.5 | 425.0 | 35.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,875.0 | 970.0 | 43.17× faster |
| std | 3 elements | 10,160.0 | 215.5 | 47.15× faster |
| allclose | 3 elements | 16,912.0 | 349.5 | 48.39× faster |
| unique: axis=0, return index | 8 × 2 | 33,915.0 | 660.0 | 51.39× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,060.0 | 920.0 | 55.50× faster |
| var | 3 elements | 9,496.0 | 158.5 | 59.91× faster |
| unique: axis=0, return counts | 8 × 2 | 40,425.0 | 650.0 | 62.19× faster |
| 3D vector cross product | pre-existing rows | 16,105.0 | 129.6 | 124.27× faster |
| cross | 3 elements | 17,286.5 | 139.1 | 124.27× faster |
| Array protocol: repr | 3 int64 elements | 22,112.5 | 106.9 | 206.85× faster |
| coplanar | 4 points | 23,276.0 | 72.0 | 323.28× faster |
| coplanar | 1,024 points | 1,427,528.0 | 2,215.5 | 644.34× faster |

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
