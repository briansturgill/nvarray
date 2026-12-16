# nvarray full benchmark (amd64, windows)

**2026-12-16 12:08 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.66× faster** · Average nvarray vs NumPy: **5.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 95.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 95.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 94.5 | 95.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.7 | 53.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 54.5 | 53.3 | 1.02× faster |
| Array method: tobytes | 3 elements | 101.5 | 99.2 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,220.0 | 9,770.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 236.7 | 225.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,430.0 | 19,320.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,705.0 | 25,970.0 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 7,805.0 | 7,180.0 | 1.09× faster |
| Array method: tolist | 3 elements | 137.0 | 125.6 | 1.09× faster |
| arcsinh | 1,024 elements | 18,446.5 | 16,837.0 | 1.10× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,335.0 | 12,090.0 | 1.10× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,860.0 | 25,240.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,800.0 | 11,490.0 | 1.11× faster |
| log2 | 1,024 elements | 9,173.5 | 8,199.0 | 1.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,360.0 | 8,350.0 | 1.12× faster |
| log1p | 1,024 elements | 7,811.0 | 6,963.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,404.0 | 80,487.5 | 1.12× faster |
| sinh | 1,024 elements | 8,731.0 | 7,747.0 | 1.13× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,975.0 | 8,820.0 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 8,370.0 | 1.13× faster |
| expm1 | 1,024 elements | 6,447.5 | 5,679.5 | 1.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 5,100.0 | 1.14× faster |
| arcsin | 1,024 elements | 6,988.5 | 6,144.0 | 1.14× faster |
| log | 1,024 elements | 5,723.0 | 5,026.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,816.5 | 68,225.0 | 1.14× faster |
| log10 | 1,024 elements | 6,093.5 | 5,339.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,997.5 | 15,539.5 | 1.16× faster |
| sin out | 512 elements | 3,160.0 | 2,720.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 341.6 | 293.7 | 1.16× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,820.0 | 7,520.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,716.9 | 2,304.7 | 1.18× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,400.0 | 7,090.0 | 1.18× faster |
| Output reuse: tan | 512 × 3, float64 | 6,650.0 | 5,600.0 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| exp | 1,024 elements | 5,779.0 | 4,815.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 209.5 | 174.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 219.9 | 181.3 | 1.21× faster |
| Array method: transpose | 1,024 elements | 241.5 | 198.0 | 1.22× faster |
| fmin | 1,024 elements | 885.5 | 720.5 | 1.23× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,694.0 | 58,330.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| arctan | 1,024 elements | 6,009.5 | 4,879.5 | 1.23× faster |
| Array method: transpose | 3 elements | 242.0 | 194.5 | 1.24× faster |
| Output reuse: exp | 512 × 3, float64 | 8,940.0 | 7,100.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 135.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,195.0 | 11,270.0 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,336.0 | 46,837.5 | 1.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,710.0 | 3,710.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,490.0 | 11,280.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.0 | 600.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,660.0 | 1,270.0 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,404.0 | 2,595.1 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 171.5 | 127.5 | 1.35× faster |
| Output reuse: sin | 512 × 3, float64 | 5,110.0 | 3,740.0 | 1.37× faster |
| Array method: reshape | 3 elements | 218.7 | 159.4 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 900.0 | 640.0 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 860.0 | 590.0 | 1.46× faster |
| float64 | scalar 3 | 136.0 | 93.0 | 1.46× faster |
| float64 | scalar 1,024 | 135.5 | 92.5 | 1.46× faster |
| iterable | 1,024 elements | 130.5 | 87.5 | 1.49× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| iterable | 3 elements | 130.5 | 87.0 | 1.50× faster |
| Arguments: bincount weights | 512 elements | 1,235.0 | 815.0 | 1.52× faster |
| pow | 3 elements | 500.0 | 328.0 | 1.52× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 345.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,184.5 | 769.8 | 1.54× faster |
| power | 3 elements | 494.8 | 321.2 | 1.54× faster |
| add | 3 elements | 436.7 | 282.8 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 610.0 | 390.0 | 1.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 870.0 | 550.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| integer minimum | 1,024 elements, int64 | 825.7 | 520.7 | 1.59× faster |
| Array method: ravel | 1,024 elements | 152.2 | 95.4 | 1.60× faster |
| Array method: ravel | 3 elements | 152.0 | 95.1 | 1.60× faster |
| Output reuse: arctan | 8 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| trunc | 1,024 elements | 794.0 | 492.0 | 1.61× faster |
| sqrt out | 512 elements | 890.0 | 550.0 | 1.62× faster |
| multiply | 3 elements | 438.0 | 265.6 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| isfinite | 1,024 elements | 734.0 | 441.0 | 1.66× faster |
| integer divide | 1,024 elements, int64 | 2,657.6 | 1,595.4 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| floor | 1,024 elements | 743.3 | 445.4 | 1.67× faster |
| fmax | 1,024 elements | 901.5 | 538.0 | 1.68× faster |
| subtract | 3 elements | 435.7 | 258.8 | 1.68× faster |
| Output reuse: log10 | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| ceil | 1,024 elements | 751.4 | 444.7 | 1.69× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| multiply | 1,024 elements | 811.3 | 476.5 | 1.70× faster |
| zeros | 3 elements | 192.4 | 111.8 | 1.72× faster |
| empty | 3 elements | 188.7 | 109.6 | 1.72× faster |
| mod | 3 elements | 481.1 | 279.3 | 1.72× faster |
| nvarray | 3 elements | 190.7 | 110.7 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 1,540.0 | 890.0 | 1.73× faster |
| remainder | 3 elements | 482.9 | 277.7 | 1.74× faster |
| minimum | 1,024 elements | 837.6 | 481.3 | 1.74× faster |
| maximum | 1,024 elements | 833.3 | 478.6 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,317.5 | 2,465.7 | 1.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,035.0 | 15,910.0 | 1.76× faster |
| true divide | 1,024 elements | 1,018.1 | 573.2 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 3,010.0 | 1,690.0 | 1.78× faster |
| negative | 1,024 elements | 712.0 | 399.6 | 1.78× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,100.0 | 15,645.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| trunc | 3 elements | 422.5 | 233.5 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,779.1 | 1,532.9 | 1.81× faster |
| interp.periodic | 1,024 elements | 51,706.5 | 28,352.0 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,143.6 | 3,914.4 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 730.0 | 400.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| divide | 1,024 elements | 1,047.7 | 571.4 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,080.0 | 15,725.0 | 1.85× faster |
| logical and | 1,024 elements | 1,629.5 | 880.4 | 1.85× faster |
| Output reuse: power | 8 × 3, float64 | 1,130.0 | 610.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 485.0 | 260.0 | 1.87× faster |
| fabs | 3 elements | 407.0 | 218.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,800.0 | 1.87× faster |
| linalg.norm | 1,024 elements | 1,630.2 | 871.1 | 1.87× faster |
| greater | 1,024 elements | 754.7 | 402.9 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| floor divide | 3 elements | 481.9 | 256.0 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 8,197.6 | 4,346.8 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,745.3 | 1,453.7 | 1.89× faster |
| 3D vector addition | pre-existing rows | 476.0 | 252.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,209.1 | 4,336.3 | 1.89× faster |
| integer abs | 1,024 elements, int64 | 1,100.9 | 581.1 | 1.89× faster |
| ndim | 1,024 elements | 216.0 | 114.0 | 1.89× faster |
| empty like | 3 elements | 333.5 | 176.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,850.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 473.9 | 249.8 | 1.90× faster |
| integer remainder | 1,024 elements, int64 | 8,147.2 | 4,293.5 | 1.90× faster |
| greater equal | 1,024 elements | 757.7 | 399.2 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| abs | 1,024 elements | 752.7 | 395.9 | 1.90× faster |
| Output reuse: log | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| absolute | 1,024 elements | 752.7 | 395.2 | 1.90× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| ndim | 3 elements | 217.5 | 113.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,916.3 | 2,023.8 | 1.94× faster |
| pow | 1,024 elements | 16,464.0 | 8,500.8 | 1.94× faster |
| integer absolute | 1,024 elements, int64 | 1,120.8 | 578.6 | 1.94× faster |
| size | 1,024 elements | 251.5 | 129.5 | 1.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,680.0 | 865.0 | 1.94× faster |
| arcsinh | 3 elements | 466.0 | 239.5 | 1.95× faster |
| size | 3 elements | 252.5 | 129.5 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 410.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| fmin.different | 1,024 elements | 918.5 | 469.5 | 1.96× faster |
| Array method: max | 1,024 elements | 961.8 | 490.2 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,700.0 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 475.3 | 240.9 | 1.97× faster |
| Output reuse: isfinite | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,470.0 | 11,875.0 | 1.98× faster |
| Array method: astype | 1,024 elements | 1,110.6 | 561.5 | 1.98× faster |
| isscalar | 1,024 elements | 653.0 | 329.5 | 1.98× faster |
| Array method: min | 1,024 elements | 956.9 | 482.0 | 1.99× faster |
| isscalar | 3 elements | 641.5 | 323.0 | 1.99× faster |
| mod | 1,024 elements | 14,938.5 | 7,507.4 | 1.99× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,139.5 | 572.3 | 1.99× faster |
| zeros | 1,024 elements | 332.6 | 167.0 | 1.99× faster |
| remainder | 1,024 elements | 15,069.5 | 7,549.6 | 2.00× faster |
| empty | 1,024 elements | 236.5 | 118.4 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 464.7 | 232.5 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,105.0 | 550.0 | 2.01× faster |
| nvarray | 1,024 elements | 335.1 | 166.7 | 2.01× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,670.0 | 830.0 | 2.01× faster |
| deg2rad | 3 elements | 394.8 | 196.2 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,250.0 | 3,600.0 | 2.01× faster |
| frombuffer.writable | 1,024 elements | 268.5 | 133.0 | 2.02× faster |
| frombuffer.writable | 3 elements | 268.0 | 132.5 | 2.02× faster |
| sinh | 3 elements | 438.0 | 216.5 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 464.5 | 229.5 | 2.02× faster |
| arctan | 3 elements | 404.5 | 199.5 | 2.03× faster |
| radians | 3 elements | 394.2 | 194.4 | 2.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 480.7 | 236.9 | 2.03× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,280.0 | 630.0 | 2.03× faster |
| less | 1,024 elements | 755.8 | 370.5 | 2.04× faster |
| equal | 1,024 elements | 758.8 | 371.3 | 2.04× faster |
| integer add | 3 elements, int64 | 432.2 | 210.9 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| rad2deg | 3 elements | 392.6 | 191.5 | 2.05× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 390.0 | 2.05× faster |
| log2 | 3 elements | 440.5 | 214.5 | 2.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 370.0 | 2.05× faster |
| power | 1,024 elements | 17,796.5 | 8,660.4 | 2.05× faster |
| degrees | 3 elements | 395.1 | 192.2 | 2.06× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,470.0 | 715.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,050.0 | 2.07× faster |
| arcsin | 3 elements | 435.5 | 210.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| expm1 | 3 elements | 435.5 | 209.5 | 2.08× faster |
| log1p | 3 elements | 411.5 | 197.5 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| subtract | 1,024 elements | 804.5 | 385.8 | 2.09× faster |
| sin out | 8 elements | 480.0 | 230.0 | 2.09× faster |
| normalize | 1,024 elements | 3,423.9 | 1,638.4 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,480.0 | 2,620.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| logical xor | 3 elements | 442.8 | 211.2 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| exp | 3 elements | 434.0 | 206.5 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| log10 | 3 elements | 429.5 | 204.0 | 2.11× faster |
| right shift | 3 elements | 430.4 | 204.4 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| left shift | 3 elements | 431.1 | 204.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,050.0 | 9,000.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 400.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,911.0 | 6,545.2 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,250.0 | 9,050.0 | 2.13× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 443.9 | 207.2 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| square | 3 elements | 419.0 | 195.5 | 2.14× faster |
| log | 3 elements | 421.5 | 196.5 | 2.15× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 410.0 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| array | 3 elements | 411.5 | 190.9 | 2.16× faster |
| signbit | 1,024 elements | 706.5 | 326.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 2,100.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 700.0 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,500.0 | 1,150.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,960.0 | 1,360.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| less equal | 1,024 elements | 753.4 | 344.9 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| frombuffer | 1,024 elements | 279.0 | 127.5 | 2.19× faster |
| Output reuse: tan | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| logical or | 3 elements | 450.6 | 205.4 | 2.19× faster |
| integer subtract | 3 elements, int64 | 425.5 | 193.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| Output reuse: rint | 512 × 3, float64 | 880.0 | 400.0 | 2.20× faster |
| not equal | 1,024 elements | 761.5 | 346.1 | 2.20× faster |
| Array method: copy | 3 elements | 281.4 | 127.8 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 450.4 | 204.4 | 2.20× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,470.0 | 1,570.0 | 2.21× faster |
| where(condition): 1d | 8 elements | 420.0 | 190.0 | 2.21× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| bitwise and | 3 elements | 429.3 | 194.1 | 2.21× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,505.0 | 680.0 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| arctan2 | 3 elements | 467.6 | 211.1 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 2,550.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,550.0 | 12,400.0 | 2.22× faster |
| Array protocol: pickle | 3 int64 elements | 6,323.1 | 2,842.7 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,500.0 | 9,200.0 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,240.0 | 2,350.0 | 2.23× faster |
| matmul | 1,024 elements | 1,064.7 | 476.8 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 850.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,950.0 | 9,350.0 | 2.24× faster |
| fromiter | 3 elements | 707.0 | 315.0 | 2.24× faster |
| empty like | 1,024 elements | 379.0 | 168.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,550.0 | 2.26× faster |
| integer multiply | 3 elements, int64 | 458.8 | 202.9 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 804.3 | 355.6 | 2.26× faster |
| argmax | 1,024 elements | 1,311.0 | 577.5 | 2.27× faster |
| Array method: flatten | 3 elements | 282.9 | 124.3 | 2.28× faster |
| frombuffer | 3 elements | 291.5 | 128.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| integer less | 1,024 elements, int64 | 805.0 | 351.7 | 2.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,910.0 | 1,270.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,500.0 | 4,550.0 | 2.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,970.0 | 13,850.0 | 2.31× faster |
| bitwise or | 3 elements | 441.9 | 191.3 | 2.31× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 225.0 | 2.31× faster |
| integer maximum | 1,024 elements, int64 | 863.4 | 373.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| bitwise xor | 3 elements | 444.0 | 191.8 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| sqrt out | 8 elements | 440.0 | 190.0 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,600.0 | 11,900.0 | 2.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,810.0 | 780.0 | 2.32× faster |
| cumprod | 1,024 elements | 5,168.6 | 2,221.5 | 2.33× faster |
| integer power | 3 elements, int64 | 430.7 | 184.6 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,200.0 | 4,800.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| column stack | 1,024 elements | 3,553.5 | 1,519.0 | 2.34× faster |
| integer pow | 3 elements, int64 | 429.3 | 183.1 | 2.34× faster |
| integer mod | 3 elements, int64 | 446.0 | 190.1 | 2.35× faster |
| Output reuse: cos | 8 × 3, float64 | 540.0 | 230.0 | 2.35× faster |
| integer greater equal | 1,024 elements, int64 | 829.5 | 352.6 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.0 | 8,200.0 | 2.35× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 310.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,600.0 | 4,500.0 | 2.36× faster |
| Array method: astype | 3 elements | 380.6 | 161.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 8,400.0 | 2.36× faster |
| integer operator.negative | 1,024 elements, int64 | 772.7 | 327.6 | 2.36× faster |
| floor divide | 1,024 elements | 15,038.0 | 6,366.4 | 2.36× faster |
| where(condition): 1d | 512 elements | 2,080.0 | 880.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 8,150.0 | 2.37× faster |
| rint | 3 elements | 408.0 | 172.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,300.0 | 11,500.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,750.0 | 2,000.0 | 2.38× faster |
| integer remainder | 3 elements, int64 | 450.7 | 189.7 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 457.7 | 192.5 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 725.0 | 304.7 | 2.38× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 210.0 | 2.38× faster |
| integer less equal | 1,024 elements, int64 | 836.7 | 350.8 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,188.4 | 917.0 | 2.39× faster |
| Output reuse: add | 512 × 3, float64 | 1,170.0 | 490.0 | 2.39× faster |
| integer less | 3 elements, int64 | 436.1 | 182.6 | 2.39× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 1,900.0 | 2.39× faster |
| isinf | 1,024 elements | 782.0 | 326.5 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 434.3 | 181.3 | 2.40× faster |
| nanmax | 1,024 elements, finite/NaN | 3,433.5 | 1,432.5 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,050.0 | 11,700.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,150.0 | 8,400.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,600.0 | 11,500.0 | 2.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 720.0 | 300.0 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,194.6 | 913.8 | 2.40× faster |
| Output reuse: greater equal | 512 × 3, float64 | 985.0 | 410.0 | 2.40× faster |
| nanmin | 1,024 elements, finite/NaN | 3,394.5 | 1,412.5 | 2.40× faster |
| integer greater | 3 elements, int64 | 434.7 | 180.8 | 2.40× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| hypot | 3 elements | 439.4 | 182.3 | 2.41× faster |
| integer not equal | 3 elements, int64 | 435.3 | 180.5 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 457.7 | 188.5 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| operator.divmod | 3 elements | 1,140.3 | 468.9 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,500.0 | 11,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| squeeze | 1 × 16 × 64 | 378.0 | 154.5 | 2.45× faster |
| isfinite | 3 elements | 434.5 | 177.5 | 2.45× faster |
| Output reuse: amax | 512 × 3, float64 | 16,105.0 | 6,575.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,250.0 | 11,100.0 | 2.45× faster |
| ceil | 3 elements | 407.7 | 166.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 10,850.0 | 2.46× faster |
| floor | 3 elements | 404.5 | 164.3 | 2.46× faster |
| not equal | 3 elements | 432.4 | 175.6 | 2.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,170.0 | 475.0 | 2.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,770.0 | 1,530.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 471.7 | 191.3 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,800.0 | 2.47× faster |
| integer equal | 3 elements, int64 | 452.4 | 182.9 | 2.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,100.0 | 2.48× faster |
| less | 3 elements | 456.6 | 184.3 | 2.48× faster |
| equal | 3 elements | 451.5 | 181.9 | 2.48× faster |
| reshape | 1,024 elements | 721.0 | 290.0 | 2.49× faster |
| copysign | 3 elements | 444.0 | 178.5 | 2.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,170.0 | 470.0 | 2.49× faster |
| copy | 3 elements | 510.5 | 205.0 | 2.49× faster |
| logical and | 3 elements | 451.5 | 180.8 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: greater | 512 × 3, float64 | 1,000.0 | 400.0 | 2.50× faster |
| integer less equal | 3 elements, int64 | 451.9 | 180.0 | 2.51× faster |
| Output reuse: amin | 512 × 3, float64 | 16,005.0 | 6,375.0 | 2.51× faster |
| integer divmod | 3 elements, int64 | 1,086.6 | 432.8 | 2.51× faster |
| logical or | 1,024 elements | 1,594.0 | 633.1 | 2.52× faster |
| isnan | 3 elements | 397.0 | 157.5 | 2.52× faster |
| less equal | 3 elements | 461.7 | 182.9 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 6,200.0 | 2,450.0 | 2.53× faster |
| greater | 3 elements | 457.4 | 180.4 | 2.54× faster |
| dot | 1,024 elements | 915.4 | 360.7 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,830.0 | 720.0 | 2.54× faster |
| signbit | 3 elements | 424.5 | 167.0 | 2.54× faster |
| greater equal | 3 elements | 457.7 | 180.0 | 2.54× faster |
| round.decimals | 3 elements | 2,814.5 | 1,106.0 | 2.54× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| integer not equal | 1,024 elements, int64 | 799.3 | 312.2 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| arccos | 3 elements | 412.3 | 160.7 | 2.57× faster |
| operator.matmul | 1,024 elements | 1,060.5 | 412.5 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| integer operator.less | 1,024 elements, int64 | 863.3 | 335.0 | 2.58× faster |
| integer operator.power | 1,024 elements, int64 | 2,330.7 | 903.4 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| integer operator.less equal | 1,024 elements, int64 | 854.5 | 330.7 | 2.58× faster |
| operator.left shift | 3 elements | 483.7 | 186.6 | 2.59× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| isinf | 3 elements | 416.5 | 160.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 165.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| operator.floordiv | 3 elements | 500.6 | 191.7 | 2.61× faster |
| rint | 1,024 elements | 807.0 | 309.0 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,950.0 | 2.62× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 520.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,150.0 | 7,700.0 | 2.62× faster |
| interp.unordered | 1,024 elements | 37,809.5 | 14,439.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| logical not | 1,024 elements | 1,230.3 | 469.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 160.0 | 2.62× faster |
| integer equal | 1,024 elements, int64 | 797.2 | 303.6 | 2.63× faster |
| Output reuse: sign | 512 × 3, float64 | 1,580.0 | 600.0 | 2.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 900.3 | 341.2 | 2.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,610.0 | 610.0 | 2.64× faster |
| cos | 3 elements | 399.4 | 151.2 | 2.64× faster |
| shape | 3 elements | 228.5 | 86.5 | 2.64× faster |
| sin | 3 elements | 400.0 | 151.4 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| operator.right shift | 3 elements | 484.0 | 182.5 | 2.65× faster |
| Arguments: interp period | 512 elements | 22,140.0 | 8,345.0 | 2.65× faster |
| result type | 3 elements | 219.3 | 82.6 | 2.65× faster |
| transpose | 16 × 64 | 399.0 | 150.0 | 2.66× faster |
| shape | 1,024 elements | 227.5 | 85.5 | 2.66× faster |
| logical xor | 1,024 elements | 2,170.0 | 815.4 | 2.66× faster |
| integer operator.subtract | 3 elements, int64 | 482.8 | 181.1 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 450.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| count nonzero | 3 elements | 312.0 | 117.0 | 2.67× faster |
| minimum | 3 elements | 462.5 | 173.1 | 2.67× faster |
| tan | 3 elements | 407.8 | 152.6 | 2.67× faster |
| transpose | 1 × 3 | 410.5 | 153.5 | 2.67× faster |
| result type | 1,024 elements | 221.6 | 82.8 | 2.68× faster |
| atleast 1d | 1,024 elements | 302.5 | 113.0 | 2.68× faster |
| concatenate | 3 elements | 799.5 | 298.5 | 2.68× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 440.0 | 2.68× faster |
| integer operator.multiply | 3 elements, int64 | 512.0 | 190.9 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 907.4 | 338.3 | 2.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,335.0 | 870.0 | 2.68× faster |
| around.decimals | 3 elements | 2,513.5 | 936.5 | 2.68× faster |
| Array method: flatten | 1,024 elements | 535.3 | 199.4 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: ceil | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,050.0 | 390.0 | 2.69× faster |
| bitwise not | 3 elements | 398.2 | 147.8 | 2.69× faster |
| indices | 32 × 32 | 4,227.5 | 1,568.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| maximum | 3 elements | 463.8 | 171.7 | 2.70× faster |
| invert | 3 elements | 399.1 | 147.7 | 2.70× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| squared length | 1,024 elements | 944.7 | 349.5 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,900.0 | 8,100.0 | 2.70× faster |
| atleast 1d | 3 elements | 303.0 | 112.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| bitwise invert | 3 elements | 401.0 | 147.9 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| where(condition): 2d | 512 × 2 | 6,660.0 | 2,450.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,200.0 | 10,000.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,600.0 | 7,200.0 | 2.72× faster |
| fmax | 3 elements | 471.0 | 173.0 | 2.72× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,090.0 | 400.0 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| sign | 3 elements | 406.4 | 148.8 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| Array method: copy | 1,024 elements | 545.4 | 199.3 | 2.74× faster |
| integer negative | 3 elements, int64 | 405.1 | 148.0 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 438.0 | 160.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 2,500.0 | 2.74× faster |
| reshape | 3 elements | 746.0 | 272.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,600.0 | 10,050.0 | 2.75× faster |
| diagonal | 32 × 32 | 703.5 | 256.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,550.0 | 4,200.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| nonzero | 3 elements | 611.0 | 222.0 | 2.75× faster |
| fmin | 3 elements | 473.5 | 172.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,700.0 | 10,050.0 | 2.76× faster |
| isnan | 1,024 elements | 671.0 | 243.0 | 2.76× faster |
| integer maximum | 3 elements, int64 | 438.9 | 158.9 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| operator.xor | 3 elements | 485.0 | 174.5 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 490.9 | 176.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,600.0 | 9,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,150.0 | 4,700.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| unravel index | 3 elements | 911.5 | 325.5 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| inner | 1,024 elements | 1,147.5 | 409.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,300.0 | 2.81× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,640.0 | 940.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,350.0 | 2.81× faster |
| integer positive | 3 elements, int64 | 383.9 | 136.2 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,950.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.bitwise or | 3 elements, int64 | 491.4 | 172.6 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 484.6 | 170.2 | 2.85× faster |
| integer operator.power | 3 elements, int64 | 491.0 | 172.3 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,000.0 | 2.85× faster |
| diagonal | 1 × 3 | 712.5 | 250.0 | 2.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,000.0 | 7,700.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 4,050.0 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 7,400.0 | 2.86× faster |
| positive | 3 elements | 400.6 | 139.6 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,250.0 | 6,700.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer minimum | 3 elements, int64 | 454.2 | 157.6 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,900.0 | 9,300.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,650.0 | 9,200.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| square | 1,024 elements | 766.0 | 264.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 9,200.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,550.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,300.0 | 9,400.0 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,165.0 | 400.0 | 2.91× faster |
| Array method: prod | 3 elements | 705.0 | 242.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,750.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,800.0 | 2.92× faster |
| integer operator.less | 3 elements, int64 | 481.0 | 164.5 | 2.92× faster |
| integer subtract | 1,024 elements, int64 | 1,185.5 | 404.6 | 2.93× faster |
| add | 1,024 elements | 809.3 | 276.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| divide | 3 elements | 426.3 | 144.7 | 2.95× faster |
| true divide | 3 elements | 429.0 | 145.6 | 2.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,900.0 | 6,400.0 | 2.95× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,650.0 | 7,300.0 | 2.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,424.6 | 479.8 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,050.0 | 1,700.0 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 485.4 | 163.4 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,750.0 | 2.97× faster |
| integer abs | 3 elements, int64 | 413.4 | 138.7 | 2.98× faster |
| random.rand | 1,024 elements | 7,219.0 | 2,421.5 | 2.98× faster |
| linspace: dtype=float64 | 512 samples | 7,230.0 | 2,425.0 | 2.98× faster |
| integer operator.not equal | 3 elements, int64 | 485.6 | 162.6 | 2.99× faster |
| integer operator.not equal | 1,024 elements, int64 | 866.6 | 289.9 | 2.99× faster |
| integer absolute | 3 elements, int64 | 415.7 | 138.6 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| absolute | 3 elements | 410.6 | 136.8 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 489.1 | 162.6 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,800.0 | 5,250.0 | 3.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,970.0 | 1,650.0 | 3.01× faster |
| abs | 3 elements | 412.3 | 136.5 | 3.02× faster |
| atleast 2d | 1,024 elements | 613.5 | 202.0 | 3.04× faster |
| sqrt | 3 elements | 396.1 | 130.3 | 3.04× faster |
| integer operator.equal | 3 elements, int64 | 487.3 | 160.0 | 3.05× faster |
| concatenate | 1,024 elements | 1,495.5 | 490.0 | 3.05× faster |
| integer operator.equal | 1,024 elements, int64 | 879.1 | 288.0 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 1,900.0 | 3.05× faster |
| atleast 2d | 3 elements | 617.0 | 202.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| squared distance | 1,024 elements | 2,113.8 | 689.4 | 3.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,640.0 | 860.0 | 3.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 370.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,445.0 | 1,440.0 | 3.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 550.0 | 3.09× faster |
| negative | 3 elements | 414.3 | 134.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 450.0 | 3.11× faster |
| 3D vector absolute value | pre-existing rows | 410.1 | 131.7 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 1,700.0 | 3.12× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,000.0 | 5,450.0 | 3.12× faster |
| integer operator.less equal | 3 elements, int64 | 511.1 | 163.7 | 3.12× faster |
| 2D vector absolute value | pre-existing rows | 407.2 | 130.2 | 3.13× faster |
| bitwise and | 1,024 elements | 1,071.3 | 342.5 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| linspace: retstep=True | 512 samples | 6,560.0 | 2,090.0 | 3.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,610.0 | 1,150.0 | 3.14× faster |
| bincount | 3 elements | 524.5 | 167.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| linspace: dtype=int64 | 512 samples | 8,770.0 | 2,780.0 | 3.15× faster |
| linspace: dtype=bool | 512 samples | 8,050.0 | 2,550.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| logical not | 3 elements | 407.4 | 128.5 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,450.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 610.0 | 192.0 | 3.18× faster |
| integer divmod | 1,024 elements, int64 | 9,167.6 | 2,883.2 | 3.18× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 220.0 | 3.18× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| bool | scalar 3 | 278.5 | 87.5 | 3.18× faster |
| variable-count repeat | 512 elements, float64, contiguous | 16,400.0 | 5,150.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,900.0 | 5,300.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| integer operator.invert | 3 elements, int64 | 424.8 | 132.7 | 3.20× faster |
| Arguments: index range | 512 × 3, float64 | 30,030.0 | 9,360.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 430.1 | 133.9 | 3.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| fmin.different | 3 elements | 476.5 | 148.0 | 3.22× faster |
| operator.divmod | 1,024 elements | 9,346.8 | 2,898.8 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,100.0 | 3.23× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| argmin | 1,024 elements | 1,307.5 | 403.0 | 3.24× faster |
| bool | scalar 1,024 | 282.5 | 87.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,970.0 | 2,140.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 613.0 | 188.0 | 3.26× faster |
| where | 1,024 elements | 2,271.0 | 695.2 | 3.27× faster |
| squeeze | 1 × 3 | 376.5 | 115.0 | 3.27× faster |
| copy | 1,024 elements | 894.0 | 272.0 | 3.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,170.0 | 660.0 | 3.29× faster |
| moveaxis | 1 × 3 | 2,404.0 | 731.0 | 3.29× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,260.0 | 990.0 | 3.29× faster |
| flip | 3 elements | 517.5 | 157.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 1,500.0 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| divmod | 1,024 elements | 14,538.0 | 4,396.7 | 3.31× faster |
| sort | 3 elements, non-monotonic | 964.5 | 291.5 | 3.31× faster |
| flip | 1,024 elements | 521.5 | 157.5 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 2,650.0 | 800.0 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| Array method: all | 1,024 elements | 2,610.4 | 787.1 | 3.32× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 370.0 | 3.32× faster |
| array equal | 3 elements | 1,478.0 | 444.0 | 3.33× faster |
| arange | 3 elements | 477.4 | 143.4 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,575.0 | 770.0 | 3.34× faster |
| bitwise xor | 1,024 elements | 1,148.5 | 342.8 | 3.35× faster |
| Array method: min | 3 elements | 703.3 | 209.8 | 3.35× faster |
| around.decimals | 1,024 elements | 4,183.5 | 1,247.5 | 3.35× faster |
| integer operator.positive | 3 elements, int64 | 425.3 | 126.6 | 3.36× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 470.0 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 300.0 | 3.37× faster |
| unique: return counts | 512 elements | 14,680.0 | 4,360.0 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,530.0 | 750.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,430.0 | 720.0 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 370.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 1,450.0 | 3.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,891.0 | 10,028.5 | 3.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 455.0 | 3.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| vecdot | 1,024 elements | 1,005.5 | 295.5 | 3.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,110.0 | 620.0 | 3.40× faster |
| divmod | 3 elements | 1,164.9 | 341.1 | 3.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,180.0 | 2,100.0 | 3.42× faster |
| 2D vector unary plus | pre-existing rows | 415.3 | 121.4 | 3.42× faster |
| 3D vector unary plus | pre-existing rows | 415.4 | 121.4 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| count nonzero | 1,024 elements | 1,053.5 | 307.0 | 3.43× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,640.0 | 3,100.0 | 3.43× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,040.0 | 2,050.0 | 3.43× faster |
| eye | 32 × 32 | 1,652.5 | 481.0 | 3.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,450.0 | 3.45× faster |
| bitwise or | 1,024 elements | 1,176.0 | 341.0 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,590.0 | 460.0 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,912.0 | 553.0 | 3.46× faster |
| integer floor divide | 1,024 elements, int64 | 7,976.2 | 2,304.7 | 3.46× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,277.1 | 368.8 | 3.46× faster |
| Arguments: fromiter count | 512 Python integers | 9,370.0 | 2,705.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| Array protocol: iter | 1,024 int64 elements | 33,647.0 | 9,690.1 | 3.47× faster |
| column stack | 3 elements | 2,318.5 | 666.5 | 3.48× faster |
| integer operator.absolute | 3 elements, int64 | 446.9 | 128.2 | 3.49× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,570.0 | 450.0 | 3.49× faster |
| vstack | 3 elements | 2,518.5 | 720.5 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| array equiv | 3 elements | 1,875.0 | 534.5 | 3.51× faster |
| integer multiply | 1,024 elements, int64 | 1,139.3 | 323.9 | 3.52× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,700.0 | 1,050.0 | 3.52× faster |
| isclose | 1,024 elements | 20,141.0 | 5,700.5 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,300.0 | 3.54× faster |
| random.rand | 3 elements | 678.5 | 191.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,750.0 | 1,900.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,050.0 | 1,700.0 | 3.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 205.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,600.0 | 3.56× faster |
| vstack | 1,024 elements | 3,412.0 | 957.5 | 3.56× faster |
| random.uniform | 1,024 elements | 9,340.0 | 2,618.5 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,026.6 | 287.6 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,400.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,293.4 | 2,319.1 | 3.58× faster |
| Array method: max | 3 elements | 730.8 | 204.1 | 3.58× faster |
| array equal | 1,024 elements | 2,272.0 | 633.5 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,700.0 | 3.59× faster |
| Array method: sum | 1,024 elements | 1,009.2 | 281.2 | 3.59× faster |
| round.decimals | 1,024 elements | 4,361.5 | 1,215.0 | 3.59× faster |
| moveaxis | 16 × 64 | 2,525.5 | 703.5 | 3.59× faster |
| fromiter | 1,024 elements | 17,901.0 | 4,984.0 | 3.59× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 381.0 | 106.0 | 3.59× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,265.0 | 630.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,100.0 | 860.0 | 3.60× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.0 | 280.0 | 3.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,515.0 | 420.0 | 3.61× faster |
| Arguments: index range | 8 × 3, float64 | 2,420.0 | 670.0 | 3.61× faster |
| array equiv | 1,024 elements | 2,679.0 | 740.0 | 3.62× faster |
| linspace: endpoint=False | 512 samples | 5,580.0 | 1,540.0 | 3.62× faster |
| diag | 32 elements | 1,699.5 | 468.5 | 3.63× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,870.0 | 790.0 | 3.63× faster |
| 2D vector negation | pre-existing rows | 417.6 | 114.9 | 3.63× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,400.0 | 385.0 | 3.64× faster |
| fliplr | 3 elements | 455.5 | 125.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,000.0 | 3.65× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,030.0 | 830.0 | 3.65× faster |
| flatnonzero | 3 elements | 1,115.0 | 305.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,028.5 | 281.3 | 3.66× faster |
| Output reuse: clip | 8 × 3, float64 | 2,195.0 | 600.0 | 3.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| integer add | 1,024 elements, int64 | 1,165.3 | 317.6 | 3.67× faster |
| diag | 3 elements | 1,390.0 | 378.0 | 3.68× faster |
| outer | 1,024 elements | 16,749.0 | 4,536.5 | 3.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,960.0 | 530.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,650.0 | 3.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,550.0 | 1,500.0 | 3.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,850.0 | 500.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 1,700.0 | 3.71× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,069.5 | 288.5 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,029.5 | 277.6 | 3.71× faster |
| ix  | 1,024 elements | 2,233.4 | 602.0 | 3.71× faster |
| Output reuse: sum | 512 × 3, float64 | 7,330.0 | 1,975.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| eye | 2 × 2 | 1,436.0 | 385.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,002.5 | 268.3 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,600.0 | 3,900.0 | 3.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,270.0 | 1,140.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,500.0 | 3,600.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,750.0 | 1,800.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,067.0 | 284.5 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,026.8 | 273.4 | 3.76× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,055.5 | 280.0 | 3.77× faster |
| sign | 1,024 elements | 1,618.6 | 429.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,034.0 | 274.0 | 3.77× faster |
| ptp | 1,024 elements | 2,923.0 | 774.5 | 3.77× faster |
| 3D vector negation | pre-existing rows | 433.0 | 114.7 | 3.78× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,650.0 | 700.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,037.7 | 273.9 | 3.79× faster |
| trace | 32 × 32 | 1,255.5 | 331.0 | 3.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 1,700.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,000.0 | 3.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.0 | 955.0 | 3.80× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,695.0 | 1,495.0 | 3.81× faster |
| bitwise not | 1,024 elements | 1,068.2 | 280.4 | 3.81× faster |
| bitwise invert | 1,024 elements | 1,068.7 | 280.2 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,067.1 | 279.6 | 3.82× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,360.0 | 880.0 | 3.82× faster |
| invert | 1,024 elements | 1,072.6 | 280.6 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| int64 | scalar 1,024 | 327.0 | 85.5 | 3.82× faster |
| amax | 1,024 elements | 1,634.1 | 426.9 | 3.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,202.1 | 313.7 | 3.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 600.0 | 3.83× faster |
| allclose | 1,024 elements | 22,075.5 | 5,752.5 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,014.2 | 263.4 | 3.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,620.0 | 940.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| ix  | 3 elements | 2,252.0 | 583.3 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,450.0 | 3.86× faster |
| Array method: any | 3 elements | 1,440.0 | 372.5 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 750.0 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,074.5 | 277.8 | 3.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,300.0 | 3,950.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| intp | scalar 3 | 330.0 | 85.0 | 3.88× faster |
| int64 | scalar 3 | 332.5 | 85.5 | 3.89× faster |
| operator.xor | 1,024 elements | 1,273.4 | 327.4 | 3.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 3,700.0 | 3.89× faster |
| intp | scalar 1,024 | 331.0 | 85.0 | 3.89× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| amin | 1,024 elements | 1,613.2 | 413.7 | 3.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,284.0 | 329.1 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,400.0 | 3.91× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,800.0 | 460.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,700.0 | 3,500.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,085.9 | 277.3 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| copysign | 1,024 elements | 2,832.5 | 723.0 | 3.92× faster |
| unique: return index | 512 elements | 16,595.0 | 4,230.0 | 3.92× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,040.0 | 3,575.0 | 3.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,950.0 | 3,800.0 | 3.93× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 5,400.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,700.0 | 1,700.0 | 3.94× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,380.0 | 350.0 | 3.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,293.1 | 327.9 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 1,900.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,077.8 | 273.0 | 3.95× faster |
| bincount | 1,024 elements | 1,691.5 | 426.5 | 3.97× faster |
| arange | 1,024 elements | 828.7 | 208.9 | 3.97× faster |
| Array protocol: iter | 3 int64 elements | 626.8 | 157.4 | 3.98× faster |
| cumsum | 1,024 elements | 4,163.0 | 1,045.0 | 3.98× faster |
| clip | 1,024 elements | 2,905.8 | 729.2 | 3.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 5,300.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 180.0 | 4.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 180.0 | 4.00× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 180.0 | 4.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 180.0 | 4.00× faster |
| fliplr | 1,024 elements | 469.0 | 117.0 | 4.01× faster |
| diff | 3 elements | 2,258.0 | 562.5 | 4.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 670.0 | 4.01× faster |
| integer operator.add | 1,024 elements, int64 | 1,216.1 | 302.4 | 4.02× faster |
| take | 3 elements | 1,066.0 | 265.0 | 4.02× faster |
| Output reuse: round | 512 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,075.8 | 267.2 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,700.0 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,850.0 | 1,700.0 | 4.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,250.0 | 310.0 | 4.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,500.0 | 2,600.0 | 4.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 5,000.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,100.0 | 2,000.0 | 4.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,050.0 | 1,000.0 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 3,900.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 180.0 | 4.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,500.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 1,180.0 | 290.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 2,600.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 2,500.0 | 4.08× faster |
| searchsorted | 1,024 elements | 15,676.5 | 3,835.0 | 4.09× faster |
| distance | 1,024 elements | 3,043.2 | 744.1 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 3,200.0 | 4.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 887.2 | 216.7 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,000.0 | 1,950.0 | 4.10× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 180.0 | 4.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 5,200.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 2,500.0 | 4.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,450.0 | 3,750.0 | 4.12× faster |
| determinant | 32 × 32 | 10,882.0 | 2,641.0 | 4.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 400.0 | 4.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,950.0 | 3,850.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 803.6 | 193.9 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,050.0 | 1,700.0 | 4.15× faster |
| stack | 1,024 elements | 3,386.0 | 816.3 | 4.15× faster |
| broadcast arrays | 3 elements | 1,459.0 | 351.5 | 4.15× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.0 | 195.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,200.0 | 4.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,300.0 | 3,200.0 | 4.16× faster |
| broadcast arrays | 1,024 elements | 1,477.0 | 355.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 300.0 | 4.17× faster |
| identity | 32 × 32 | 2,169.5 | 520.5 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 5,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,100.0 | 4.18× faster |
| identity | 2 × 2 | 1,706.5 | 407.5 | 4.19× faster |
| isneginf | 1,024 elements | 2,717.5 | 648.0 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,600.0 | 3,700.0 | 4.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,560.0 | 1,080.0 | 4.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 900.0 | 4.22× faster |
| integer operator.invert | 1,024 elements, int64 | 1,108.8 | 262.1 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,650.0 | 4.24× faster |
| 3D vector addition | existing row, tuple as right operand | 839.6 | 197.9 | 4.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| positive | 1,024 elements | 887.3 | 208.2 | 4.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 3,400.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 796.2 | 186.6 | 4.27× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,200.0 | 4.27× faster |
| linalg.det | 32 × 32 | 11,295.0 | 2,643.4 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 800.0 | 187.2 | 4.27× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,310.0 | 1,710.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| cross | 1,024 × 3 | 27,822.5 | 6,478.1 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,725.0 | 1,100.0 | 4.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,500.0 | 5,000.0 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 786.6 | 182.4 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 799.3 | 185.1 | 4.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,340.0 | 310.0 | 4.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.0 | 1,080.0 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 799.4 | 184.8 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,390.0 | 1,470.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,150.0 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D vector addition | existing row, tuple as left operand | 797.7 | 183.1 | 4.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 560.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 2,450.1 | 561.1 | 4.37× faster |
| trace | 1 × 3 | 1,297.0 | 297.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 400.0 | 4.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,400.0 | 320.0 | 4.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,050.0 | 4.38× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,710.0 | 390.0 | 4.38× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,080.0 | 930.0 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,300.0 | 4,850.0 | 4.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 841.7 | 191.6 | 4.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| integer divide | 3 elements, int64 | 995.8 | 225.3 | 4.42× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,100.0 | 5,000.0 | 4.42× faster |
| integer true divide | 3 elements, int64 | 1,020.5 | 230.7 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 838.4 | 189.4 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 831.4 | 187.2 | 4.44× faster |
| 3D vector subtraction | existing row, tuple as right operand | 835.9 | 188.2 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,095.0 | 1,820.0 | 4.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 2,900.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,450.0 | 1,000.0 | 4.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,000.0 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 846.0 | 189.0 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 794.3 | 176.8 | 4.49× faster |
| rad2deg | 1,024 elements | 2,105.5 | 468.5 | 4.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,850.0 | 3,300.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 180.0 | 4.50× faster |
| rollaxis | 16 × 64 | 810.5 | 180.0 | 4.50× faster |
| degrees | 1,024 elements | 2,102.9 | 466.1 | 4.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 5,000.0 | 4.52× faster |
| rollaxis | 1 × 3 | 823.0 | 182.0 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,040.0 | 4.54× faster |
| 3D vector addition | existing row, tuple as left operand | 845.8 | 186.2 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 180.0 | 4.56× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 180.0 | 4.56× faster |
| full | 3 elements | 907.0 | 199.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,920.0 | 420.0 | 4.57× faster |
| diff | 1,024 elements | 3,079.0 | 673.5 | 4.57× faster |
| expand dims | 3 elements | 1,530.5 | 334.5 | 4.58× faster |
| expand dims | 1,024 elements | 1,552.0 | 339.0 | 4.58× faster |
| integer positive | 1,024 elements, int64 | 929.8 | 203.0 | 4.58× faster |
| Output reuse: right shift | 8 × 3, int64 | 825.0 | 180.0 | 4.58× faster |
| ravel multi index | 3 elements | 1,195.5 | 260.5 | 4.59× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,930.0 | 420.0 | 4.60× faster |
| meshgrid | two 32-element vectors | 14,187.5 | 3,085.0 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,200.0 | 3,300.0 | 4.61× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,150.0 | 2,200.0 | 4.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,710.0 | 370.0 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,870.0 | 1,700.0 | 4.63× faster |
| full like | 3 elements | 1,189.0 | 256.5 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,200.0 | 5,000.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 829.6 | 178.5 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 5,000.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 840.0 | 180.0 | 4.67× faster |
| vecdot | 3 elements | 852.0 | 182.5 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,350.0 | 5,000.0 | 4.67× faster |
| Output reuse: stack | 8 × 3, float64 | 3,040.0 | 650.0 | 4.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,795.0 | 2,090.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,600.0 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,450.0 | 5,000.0 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,450.0 | 5,000.0 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.0 | 4,900.0 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,950.0 | 5,100.0 | 4.70× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 560.0 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 1,400.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,200.0 | 4.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,600.0 | 5,000.0 | 4.72× faster |
| all | 1,024 elements | 3,459.8 | 730.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| broadcast to | 1,024 elements | 2,402.5 | 505.0 | 4.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 3,300.0 | 4.76× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,100.0 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,790.0 | 375.0 | 4.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,300.0 | 900.0 | 4.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,900.0 | 5,000.0 | 4.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 3,300.0 | 4.79× faster |
| interp.unordered | 3 elements | 951.5 | 198.5 | 4.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,950.0 | 2,700.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,200.0 | 4.83× faster |
| stack | 3 elements | 2,590.8 | 535.5 | 4.84× faster |
| broadcast to | 3 elements | 2,417.5 | 499.5 | 4.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,350.0 | 690.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,300.0 | 5,000.0 | 4.86× faster |
| prod | 1,024 elements | 2,440.5 | 502.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,710.0 | 350.0 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,100.0 | 2,060.0 | 4.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,570.0 | 320.0 | 4.91× faster |
| broadcast shapes | 1,024 elements | 1,369.0 | 279.0 | 4.91× faster |
| broadcast shapes | 3 elements | 1,337.5 | 272.5 | 4.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,200.0 | 3,300.0 | 4.91× faster |
| interp | 3 elements | 1,048.5 | 213.5 | 4.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,700.0 | 4,600.0 | 4.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,250.0 | 4,900.0 | 4.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,520.0 | 710.0 | 4.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,950.0 | 1,200.0 | 4.96× faster |
| matmul | 3 elements | 937.8 | 189.1 | 4.96× faster |
| flatnonzero | 1,024 elements | 5,130.0 | 1,033.5 | 4.96× faster |
| around | 1,024 elements | 1,752.5 | 353.0 | 4.96× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 590.0 | 4.98× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,025.0 | 2,210.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,500.0 | 1,700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 640.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,975.0 | 1,990.0 | 5.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,845.0 | 1,565.0 | 5.01× faster |
| nonzero | 1,024 elements | 4,662.5 | 928.0 | 5.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,700.0 | 4,700.0 | 5.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 4,600.0 | 5.04× faster |
| where | 3 elements | 975.0 | 192.5 | 5.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,395.0 | 670.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| full | 1,024 elements | 1,214.5 | 239.0 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,900.0 | 4,700.0 | 5.09× faster |
| full like | 1,024 elements | 1,520.5 | 299.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| integer operator.positive | 1,024 elements, int64 | 969.5 | 189.2 | 5.12× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 820.0 | 160.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 4,500.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,400.0 | 5.17× faster |
| Output reuse: var | 512 × 3, float64 | 29,930.0 | 5,790.0 | 5.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,750.0 | 4,400.0 | 5.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,135.0 | 410.0 | 5.21× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 2,400.0 | 5.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,800.0 | 5.21× faster |
| Output reuse: std | 512 × 3, float64 | 31,040.0 | 5,940.0 | 5.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 1,700.0 | 5.24× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,200.0 | 420.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,790.0 | 530.0 | 5.26× faster |
| argmax | 3 elements | 1,002.5 | 190.0 | 5.28× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,010.0 | 570.0 | 5.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,345.0 | 5,920.0 | 5.29× faster |
| round | 1,024 elements | 1,579.1 | 298.2 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: std correction | 512 × 3, float64 | 30,365.0 | 5,645.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 34,049.5 | 6,319.4 | 5.39× faster |
| isposinf | 1,024 elements | 3,325.0 | 616.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,750.0 | 1,800.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,050.0 | 1,300.0 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 929.7 | 171.1 | 5.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,465.0 | 5,790.0 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 4,000.0 | 5.44× faster |
| Arguments: var correction | 512 × 3, float64 | 30,065.0 | 5,520.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,390.0 | 5,555.0 | 5.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,390.0 | 800.0 | 5.49× faster |
| hstack | 1,024 elements | 2,543.3 | 463.2 | 5.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,575.0 | 650.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,000.0 | 5.51× faster |
| hypot | 1,024 elements | 5,469.9 | 990.3 | 5.52× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,480.0 | 630.0 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,000.0 | 5.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,000.0 | 5.53× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 2,750.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,950.0 | 1,800.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,700.0 | 5.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 850.0 | 5.53× faster |
| Output reuse: stack | 512 × 3, float64 | 8,025.0 | 1,450.0 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,000.0 | 5.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,440.0 | 800.0 | 5.55× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,610.0 | 470.0 | 5.55× faster |
| Output reuse: mean | 512 × 3, float64 | 10,835.0 | 1,940.0 | 5.59× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,975.0 | 5,360.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| fabs | 1,024 elements | 2,595.5 | 462.5 | 5.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,300.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,050.0 | 4,100.0 | 5.62× faster |
| radians | 1,024 elements | 2,078.9 | 367.9 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,700.0 | 5.67× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 300.0 | 5.67× faster |
| searchsorted | 3 elements | 1,131.5 | 199.5 | 5.67× faster |
| array | 1,024 elements | 36,895.0 | 6,485.4 | 5.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,300.0 | 5.69× faster |
| integer operator.true divide | 3 elements, int64 | 1,082.8 | 190.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,000.0 | 5.70× faster |
| random.randint | 1,024 elements | 12,288.5 | 2,150.0 | 5.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,520.0 | 1,140.0 | 5.72× faster |
| Arguments: take clip | 512 × 3, float64 | 6,435.0 | 1,125.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| sum | 1,024 elements | 1,730.7 | 301.5 | 5.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,800.0 | 5.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 2,800.0 | 5.75× faster |
| deg2rad | 1,024 elements | 2,101.7 | 365.3 | 5.75× faster |
| repeat | 3 elements | 1,149.0 | 199.5 | 5.76× faster |
| 2D vector cross product | pre-existing rows | 470.8 | 81.5 | 5.78× faster |
| right shift | 1,024 elements | 1,968.8 | 340.5 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.0 | 1,200.0 | 5.79× faster |
| left shift | 1,024 elements | 1,629.8 | 281.1 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,420.0 | 760.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| argmin | 3 elements | 1,090.5 | 186.5 | 5.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 2,800.0 | 5.86× faster |
| argsort | 3 elements, non-monotonic | 1,263.0 | 215.5 | 5.86× faster |
| Array method: mean | 1,024 elements | 2,938.0 | 500.5 | 5.87× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,810.0 | 2,180.0 | 5.88× faster |
| interp | 1,024 elements | 8,036.5 | 1,367.0 | 5.88× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 210.0 | 5.90× faster |
| Output reuse: prod | 512 × 3, float64 | 6,590.0 | 1,110.0 | 5.94× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,265.0 | 3,750.0 | 5.94× faster |
| Arguments: unique equal nan | 512 elements | 14,835.0 | 2,490.0 | 5.96× faster |
| Array method: sum | 3 elements | 685.8 | 115.0 | 5.96× faster |
| around | 3 elements | 1,186.0 | 198.5 | 5.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,025.0 | 3,340.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| operator.right shift | 1,024 elements | 2,008.4 | 334.3 | 6.01× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,920.0 | 12,625.0 | 6.01× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,420.0 | 12,650.0 | 6.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,550.0 | 750.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| meshgrid | two 3-element vectors | 12,496.0 | 2,041.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,850.0 | 1,600.0 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 1,600.0 | 6.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| take | 1,024 elements | 4,609.0 | 743.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 950.0 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,300.0 | 1,650.0 | 6.24× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,485.0 | 2,155.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,300.0 | 1,800.0 | 6.28× faster |
| split | 1,024 elements | 8,129.5 | 1,293.5 | 6.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,355.0 | 10,980.0 | 6.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,715.0 | 10,700.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 2,850.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,100.0 | 6.36× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,780.0 | 2,950.0 | 6.37× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,505.0 | 2,120.0 | 6.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,850.0 | 6.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Array method: all | 3 elements | 1,374.5 | 214.3 | 6.41× faster |
| ravel multi index | 1,024 elements | 6,302.0 | 982.5 | 6.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,855.0 | 600.0 | 6.42× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,490.0 | 1,010.0 | 6.43× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| Array method: any | 1,024 elements | 2,404.0 | 373.5 | 6.44× faster |
| operator.left shift | 1,024 elements | 1,753.8 | 272.4 | 6.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 3,000.0 | 6.47× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,100.0 | 6.48× faster |
| split | 3 elements | 7,185.5 | 1,107.5 | 6.49× faster |
| array split | 1,024 elements | 7,236.5 | 1,113.5 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,950.0 | 300.0 | 6.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,910.0 | 3,670.0 | 6.51× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,770.0 | 1,190.0 | 6.53× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,535.0 | 540.0 | 6.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,585.0 | 990.0 | 6.65× faster |
| zeros like: dtype=int | 8 elements | 1,265.0 | 190.0 | 6.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| zeros like: dtype=float | 512 elements | 1,470.0 | 220.0 | 6.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 2,700.0 | 6.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,910.0 | 2,970.0 | 6.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 850.0 | 6.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,100.0 | 6.73× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,000.0 | 1,040.0 | 6.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| operator.matmul | 3 elements | 929.5 | 137.5 | 6.76× faster |
| nansum | 1,024 elements, finite/NaN | 9,502.0 | 1,402.5 | 6.78× faster |
| zeros like: dtype=float | 8 elements | 1,290.0 | 190.0 | 6.79× faster |
| Output reuse: amax | 8 × 3, float64 | 2,245.0 | 330.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,700.0 | 6.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,210.0 | 470.0 | 6.83× faster |
| zeros like: dtype=int | 512 elements | 1,505.0 | 220.0 | 6.84× faster |
| Output reuse: amin | 8 × 3, float64 | 2,260.0 | 330.0 | 6.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,220.0 | 470.0 | 6.85× faster |
| Array method: mean | 3 elements | 2,389.5 | 348.5 | 6.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,300.0 | 3,100.0 | 6.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,315.0 | 4,405.0 | 6.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 500.0 | 6.90× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,650.0 | 4,000.0 | 6.91× faster |
| array split | 3 elements | 6,600.0 | 954.0 | 6.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,630.0 | 380.0 | 6.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,950.0 | 1,000.0 | 6.95× faster |
| argwhere | 1,024 elements | 7,614.0 | 1,093.9 | 6.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,830.0 | 550.0 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,120.0 | 160.0 | 7.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,125.0 | 860.0 | 7.12× faster |
| ones | 1,024 elements | 1,308.8 | 183.6 | 7.13× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,440.0 | 4,825.0 | 7.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,400.0 | 880.0 | 7.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,550.0 | 350.0 | 7.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 2,000.0 | 7.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,350.0 | 1,000.0 | 7.35× faster |
| round | 3 elements | 1,098.1 | 148.6 | 7.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,120.0 | 690.0 | 7.42× faster |
| prod | 3 elements | 1,274.5 | 171.5 | 7.43× faster |
| ones like | 1,024 elements | 1,748.5 | 235.0 | 7.44× faster |
| ones like | 3 elements | 1,408.0 | 188.0 | 7.49× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 324,075.0 | 43,265.0 | 7.49× faster |
| Arguments: unique options | 512 elements | 35,060.0 | 4,680.0 | 7.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| sin | 1,024 elements | 4,338.8 | 578.3 | 7.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,535.0 | 870.0 | 7.51× faster |
| cos | 1,024 elements | 4,356.9 | 577.2 | 7.55× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,250.0 | 4,000.0 | 7.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 1,000.0 | 7.60× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,479.0 | 3,348.5 | 7.61× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,150.0 | 3,300.0 | 7.62× faster |
| cumsum | 3 elements | 1,514.0 | 198.5 | 7.63× faster |
| zeros like | 1,024 elements | 1,421.2 | 184.8 | 7.69× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,470.0 | 840.0 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,090.0 | 270.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 1,600.0 | 7.81× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,300.0 | 7.82× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,325.5 | 2,725.5 | 7.82× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,300.0 | 7.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 350.0 | 7.86× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,470.0 | 440.0 | 7.89× faster |
| ones | 3 elements | 978.2 | 123.4 | 7.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 1,900.0 | 7.95× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,500.0 | 440.0 | 7.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 245.0 | 7.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,300.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,840.0 | 230.0 | 8.00× faster |
| Output reuse: sum | 8 × 3, float64 | 2,090.0 | 260.0 | 8.04× faster |
| inner | 3 elements | 1,001.0 | 124.5 | 8.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,180.0 | 270.0 | 8.07× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,115.0 | 260.0 | 8.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 600.0 | 8.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,330.0 | 650.0 | 8.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,345.0 | 650.0 | 8.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 400.0 | 8.38× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,885.0 | 940.0 | 8.39× faster |
| Arguments: interp period | 8 elements | 11,585.0 | 1,380.0 | 8.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| zeros like | 3 elements | 1,079.9 | 125.9 | 8.58× faster |
| any | 3 elements | 1,960.5 | 228.0 | 8.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| outer | 3 elements | 2,217.5 | 253.5 | 8.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,710.0 | 195.0 | 8.77× faster |
| indices | 2 × 2 | 2,999.5 | 342.0 | 8.77× faster |
| isneginf | 3 elements | 1,471.0 | 167.5 | 8.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,750.0 | 3,490.0 | 8.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| random.uniform | 3 elements | 2,105.0 | 237.5 | 8.86× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,235.0 | 590.0 | 8.87× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,525.0 | 620.0 | 8.91× faster |
| Output reuse: take | 8 × 3, float64 | 1,930.0 | 215.0 | 8.98× faster |
| unique: return index | 8 elements | 5,835.0 | 650.0 | 8.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| mean | 1,024 elements | 3,262.0 | 361.5 | 9.02× faster |
| clip | 3 elements | 2,234.7 | 247.0 | 9.05× faster |
| hstack | 3 elements | 1,834.7 | 201.5 | 9.11× faster |
| interp.periodic | 3 elements | 11,286.0 | 1,238.5 | 9.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,740.0 | 190.0 | 9.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,750.0 | 300.0 | 9.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,480.0 | 160.0 | 9.25× faster |
| linspace | 1,024 elements | 6,849.3 | 737.6 | 9.29× faster |
| 2D vector dot product | pre-existing rows | 750.3 | 80.7 | 9.30× faster |
| amin | 3 elements | 1,357.8 | 145.7 | 9.32× faster |
| 3D vector dot product | pre-existing rows | 755.2 | 81.0 | 9.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| amax | 3 elements | 1,346.2 | 143.4 | 9.39× faster |
| dot | 3 elements | 781.1 | 83.1 | 9.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,690.0 | 605.0 | 9.40× faster |
| repeat | 1,024 elements | 7,110.5 | 752.0 | 9.46× faster |
| ptp | 3 elements | 2,309.0 | 243.5 | 9.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| diagflat | 32 elements | 5,195.0 | 536.0 | 9.69× faster |
| Output reuse: all | 8 × 3, float64 | 2,230.0 | 230.0 | 9.70× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,900.0 | 605.0 | 9.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 2,600.0 | 9.77× faster |
| Output reuse: any | 8 × 3, float64 | 2,250.0 | 230.0 | 9.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,170.0 | 220.0 | 9.86× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,930.0 | 600.0 | 9.88× faster |
| var | 1,024 elements | 11,742.5 | 1,186.0 | 9.90× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,180.0 | 220.0 | 9.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 300.0 | 10.00× faster |
| sum | 3 elements | 1,388.5 | 137.9 | 10.07× faster |
| tile | 1,024 elements | 3,567.5 | 354.0 | 10.08× faster |
| linspace: dtype=int64 | 8 samples | 7,105.0 | 705.0 | 10.08× faster |
| Output reuse: take | 512 × 3, float64 | 6,410.0 | 630.0 | 10.17× faster |
| std | 1,024 elements | 12,553.0 | 1,231.5 | 10.19× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,600.0 | 2,600.0 | 10.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 400.0 | 10.25× faster |
| cumprod | 3 elements | 1,516.7 | 147.2 | 10.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| tan | 1,024 elements | 6,468.7 | 624.3 | 10.36× faster |
| diagflat | 3 elements | 4,578.0 | 438.0 | 10.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,030.0 | 5,355.0 | 10.65× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,020.0 | 470.0 | 10.68× faster |
| linspace: dtype=float64 | 8 samples | 6,115.0 | 570.0 | 10.73× faster |
| arccos | 1,024 elements | 6,708.7 | 623.0 | 10.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,910.0 | 640.0 | 10.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,400.0 | 500.0 | 10.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 250.0 | 10.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,160.0 | 200.0 | 10.80× faster |
| Output reuse: all | 512 × 3, float64 | 9,975.0 | 920.0 | 10.84× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,065.0 | 5,250.0 | 10.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,735.0 | 1,995.0 | 10.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,570.0 | 2,070.0 | 10.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,910.0 | 540.0 | 10.94× faster |
| isposinf | 3 elements | 1,820.5 | 165.5 | 11.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,890.0 | 170.0 | 11.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,250.0 | 2,000.0 | 11.12× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,510.0 | 5,525.0 | 11.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,250.0 | 200.0 | 11.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 4,800.0 | 11.27× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,525.0 | 5,400.0 | 11.39× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,400.0 | 210.0 | 11.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,275.0 | 5,350.0 | 11.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,605.0 | 5,350.0 | 11.51× faster |
| 3D vector squared length | pre-existing rows | 835.5 | 71.9 | 11.62× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,800.0 | 4,800.0 | 11.62× faster |
| 2D vector squared length | pre-existing rows | 826.0 | 70.6 | 11.70× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,515.0 | 5,240.0 | 11.74× faster |
| unique: axis=0, return counts | 512 × 2 | 241,925.0 | 20,595.0 | 11.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,770.0 | 5,060.0 | 11.81× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,640.0 | 390.0 | 11.90× faster |
| squared length | 3 elements | 858.2 | 71.6 | 11.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 300.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,550.0 | 1,200.0 | 12.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,740.0 | 390.0 | 12.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| linspace: dtype=bool | 8 samples | 6,705.0 | 550.0 | 12.19× faster |
| mean | 3 elements | 2,497.5 | 200.5 | 12.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,745.0 | 220.0 | 12.48× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,850.0 | 1,900.0 | 12.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,400.0 | 12.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,400.0 | 12.57× faster |
| nansum | 3 elements, finite/NaN | 4,180.5 | 329.5 | 12.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 1,200.0 | 12.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,200.0 | 12.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,100.0 | 2,200.0 | 12.77× faster |
| unravel index | 1,024 elements | 15,338.5 | 1,199.0 | 12.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 1,000.0 | 12.80× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,495.0 | 270.0 | 12.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.0 | 2,350.0 | 12.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| unique: axis=0, return index | 512 × 2 | 263,900.0 | 20,185.0 | 13.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,545.0 | 270.0 | 13.13× faster |
| linspace: endpoint=False | 8 samples | 5,130.0 | 390.0 | 13.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,650.0 | 1,850.0 | 13.32× faster |
| linspace: retstep=True | 8 samples | 5,730.0 | 430.0 | 13.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,650.0 | 270.0 | 13.52× faster |
| all | 3 elements | 2,093.1 | 153.2 | 13.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,800.0 | 1,300.0 | 13.69× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,630.0 | 555.0 | 13.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,300.0 | 600.0 | 13.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,250.0 | 1,100.0 | 13.86× faster |
| random.seed | seed value | 1,432.0 | 102.5 | 13.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,415.0 | 1,310.0 | 14.06× faster |
| any | 1,024 elements | 3,078.5 | 217.5 | 14.15× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 287,615.0 | 20,290.0 | 14.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,100.0 | 900.0 | 14.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 300.0 | 14.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,865.0 | 260.0 | 14.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,325.0 | 4,110.0 | 14.92× faster |
| tile | 3 elements | 3,013.0 | 199.5 | 15.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 350.0 | 15.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,385.0 | 1,800.0 | 15.21× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,920.0 | 3,990.0 | 15.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 1,150.0 | 15.39× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,055.0 | 3,950.0 | 15.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 400.0 | 15.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,940.0 | 3,950.0 | 15.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| distance | 3 elements | 2,210.7 | 140.3 | 15.76× faster |
| determinant | 3 × 3 | 2,924.0 | 184.2 | 15.87× faster |
| 3D vector length (norm) | pre-existing rows | 1,456.6 | 91.1 | 15.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| linalg.det | 3 × 3 | 2,981.4 | 184.7 | 16.14× faster |
| linalg.norm | 3 elements | 1,486.4 | 92.0 | 16.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,075.0 | 190.0 | 16.18× faster |
| 3D vector distance | pre-existing rows | 2,194.8 | 135.4 | 16.21× faster |
| 3D vector squared distance | pre-existing rows | 1,469.6 | 89.7 | 16.38× faster |
| squared distance | 3 elements | 1,477.8 | 89.4 | 16.53× faster |
| Output reuse: any | 512 × 3, float64 | 8,965.0 | 540.0 | 16.60× faster |
| 2D vector distance | pre-existing rows | 2,209.7 | 133.0 | 16.61× faster |
| random.randint | 3 elements | 4,993.5 | 298.5 | 16.73× faster |
| 2D vector length (norm) | pre-existing rows | 1,484.9 | 88.3 | 16.82× faster |
| 2D vector squared distance | pre-existing rows | 1,458.8 | 86.5 | 16.86× faster |
| argwhere | 3 elements | 2,601.2 | 153.5 | 16.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 850.0 | 17.29× faster |
| roll | 1,024 elements | 8,627.5 | 495.5 | 17.41× faster |
| unique | 1,024 elements | 13,964.0 | 800.0 | 17.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,920.0 | 220.0 | 17.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,450.0 | 800.0 | 18.06× faster |
| in-place mod | 1,024 elements | 9,100.0 | 500.0 | 18.20× faster |
| Output reuse: mean | 8 × 3, float64 | 4,860.0 | 260.0 | 18.69× faster |
| nanmin | 3 elements, finite/NaN | 3,022.5 | 161.0 | 18.77× faster |
| roll | 3 elements | 7,905.0 | 411.0 | 19.23× faster |
| nanmax | 3 elements, finite/NaN | 3,008.5 | 156.0 | 19.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,450.0 | 800.0 | 19.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,550.0 | 800.0 | 19.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 800.0 | 19.50× faster |
| normalize | 3 elements | 2,510.5 | 128.7 | 19.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,650.0 | 800.0 | 19.56× faster |
| Output reuse: var | 8 × 3, float64 | 11,940.0 | 600.0 | 19.90× faster |
| 3D vector normalization | pre-existing rows | 2,529.8 | 126.6 | 19.98× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,995.0 | 300.0 | 19.98× faster |
| 2D vector normalization | pre-existing rows | 2,517.5 | 125.6 | 20.04× faster |
| unique: return counts | 8 elements | 11,075.0 | 550.0 | 20.14× faster |
| Output reuse: std | 8 × 3, float64 | 11,925.0 | 590.0 | 20.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,200.0 | 700.0 | 20.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,765.0 | 2,840.0 | 20.34× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,400.0 | 700.0 | 20.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,840.0 | 3,600.0 | 20.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 600.0 | 21.33× faster |
| linspace | 3 elements | 5,466.9 | 252.7 | 21.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,395.0 | 2,595.0 | 21.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,150.0 | 600.0 | 21.92× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,570.0 | 2,580.0 | 21.93× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,020.0 | 720.0 | 22.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,925.0 | 530.0 | 22.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,950.0 | 220.0 | 22.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,900.0 | 700.0 | 22.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,510.0 | 900.0 | 22.79× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,320.0 | 760.0 | 22.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,700.0 | 600.0 | 22.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,195.0 | 3,630.0 | 22.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 84,355.0 | 3,680.0 | 22.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,535.0 | 3,290.0 | 22.96× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,150.0 | 700.0 | 23.07× faster |
| Arguments: var correction | 8 × 3, float64 | 11,820.0 | 510.0 | 23.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,780.0 | 2,430.0 | 23.37× faster |
| Arguments: unique equal nan | 8 elements | 10,925.0 | 460.0 | 23.75× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,450.0 | 500.0 | 24.90× faster |
| Arguments: unique options | 8 elements | 20,150.0 | 790.0 | 25.51× faster |
| Array protocol: contains | 3 int64 elements | 1,834.4 | 70.7 | 25.95× faster |
| Arguments: std correction | 8 × 3, float64 | 12,340.0 | 460.0 | 26.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,815.0 | 430.0 | 27.48× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,395.0 | 450.0 | 27.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,800.0 | 500.0 | 27.60× faster |
| unique | 3 elements | 8,000.0 | 270.4 | 29.59× faster |
| isclose | 3 elements | 16,192.0 | 424.5 | 38.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,475.0 | 965.0 | 48.16× faster |
| std | 3 elements | 10,815.5 | 215.5 | 50.19× faster |
| unique: axis=0, return index | 8 × 2 | 35,965.0 | 650.0 | 55.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,580.0 | 930.0 | 57.61× faster |
| unique: axis=0, return counts | 8 × 2 | 42,405.0 | 650.0 | 65.24× faster |
| var | 3 elements | 10,466.0 | 160.0 | 65.41× faster |
| allclose | 3 elements | 17,388.0 | 259.0 | 67.14× faster |
| cross | 3 elements | 18,060.0 | 138.6 | 130.30× faster |
| 3D vector cross product | pre-existing rows | 18,019.0 | 132.2 | 136.30× faster |
| Array protocol: repr | 3 int64 elements | 22,457.0 | 121.8 | 184.38× faster |
| coplanar | 4 points | 23,724.5 | 70.5 | 336.52× faster |
| coplanar | 1,024 points | 1,588,612.5 | 2,132.0 | 745.13× faster |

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
