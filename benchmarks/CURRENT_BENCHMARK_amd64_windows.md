# nvarray full benchmark (amd64, windows)

**2026-12-16 15:13 Mountain Standard Time** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2008/2011**
Median nvarray vs NumPy: **3.53× faster** · Average nvarray vs NumPy: **5.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 242.2 | 247.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 84.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 84.0 | 84.5 | 1.01× slower |
| ascontiguousarray | 3 elements | 84.5 | 84.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,690.0 | 25,260.0 | 1.02× faster |
| ascontiguousarray | 1,024 elements | 85.5 | 84.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 56.3 | 55.1 | 1.02× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 58,651.0 | 57,077.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 100.0 | 95.5 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,810.0 | 9,300.0 | 1.05× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,635.0 | 25,080.0 | 1.06× faster |
| Array protocol: len | 1,024 int64 elements | 55.5 | 52.1 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,010.0 | 12,170.0 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,040.0 | 8,335.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,925.0 | 10,990.0 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,095.0 | 8,350.0 | 1.09× faster |
| log2 | 1,024 elements | 8,963.0 | 8,223.0 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,485.0 | 8,680.0 | 1.09× faster |
| arcsinh | 1,024 elements | 19,796.0 | 18,064.0 | 1.10× faster |
| log1p | 1,024 elements | 7,691.5 | 6,969.5 | 1.10× faster |
| Array method: tolist | 3 elements | 134.2 | 121.6 | 1.10× faster |
| Output reuse: log | 512 × 3, float64 | 7,605.0 | 6,850.0 | 1.11× faster |
| sin out | 512 elements | 2,890.0 | 2,580.0 | 1.12× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,375.0 | 17,290.0 | 1.12× faster |
| arcsin | 1,024 elements | 6,941.0 | 6,170.5 | 1.12× faster |
| expm1 | 1,024 elements | 6,601.5 | 5,834.0 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,740.0 | 6,800.0 | 1.14× faster |
| log10 | 1,024 elements | 6,105.0 | 5,331.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 337.8 | 295.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,604.5 | 65,022.5 | 1.15× faster |
| exp | 1,024 elements | 5,700.0 | 4,946.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,025.0 | 14,552.0 | 1.17× faster |
| Output reuse: exp | 512 × 3, float64 | 8,540.0 | 7,230.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,767.0 | 56,515.0 | 1.18× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,695.5 | 76,054.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 213.5 | 179.0 | 1.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,970.0 | 7,510.0 | 1.19× faster |
| log | 1,024 elements | 6,064.5 | 5,076.5 | 1.19× faster |
| Output reuse: tan | 512 × 3, float64 | 6,530.0 | 5,460.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 58,415.0 | 48,193.0 | 1.21× faster |
| sinh | 1,024 elements | 9,007.5 | 7,425.5 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,698.8 | 2,223.6 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 216.9 | 175.6 | 1.24× faster |
| arctan | 1,024 elements | 6,192.0 | 5,012.5 | 1.24× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,553.0 | 44,875.5 | 1.24× faster |
| Output reuse: cos | 512 × 3, float64 | 4,530.0 | 3,640.0 | 1.24× faster |
| Array method: transpose | 3 elements | 238.0 | 189.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,375.0 | 12,180.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 238.5 | 188.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,390.0 | 12,145.0 | 1.27× faster |
| Output reuse: ceil | 512 × 3, float64 | 760.0 | 595.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,610.0 | 1,250.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 167.0 | 128.5 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 815.0 | 620.0 | 1.31× faster |
| Output reuse: sin | 512 × 3, float64 | 4,805.0 | 3,655.0 | 1.31× faster |
| Output reuse: trunc | 512 × 3, float64 | 810.0 | 610.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,650.0 | 1,900.0 | 1.39× faster |
| Array method: reshape | 3 elements | 217.4 | 155.5 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 560.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,358.2 | 2,369.3 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 133.0 | 93.0 | 1.43× faster |
| float64 | scalar 1,024 | 133.0 | 93.0 | 1.43× faster |
| iterable | 3 elements | 129.5 | 88.0 | 1.47× faster |
| iterable | 1,024 elements | 131.5 | 88.5 | 1.49× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 730.0 | 1.51× faster |
| ceil | 1,024 elements | 736.5 | 483.0 | 1.52× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,434.0 | 1,582.5 | 1.54× faster |
| in-place floor divide | 1,024 elements | 2,000.0 | 1,300.0 | 1.54× faster |
| trunc | 1,024 elements | 756.5 | 490.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| floor | 1,024 elements | 733.7 | 473.1 | 1.55× faster |
| sqrt | 1,024 elements | 1,183.4 | 756.6 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| add | 3 elements | 436.1 | 276.6 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 3,150.0 | 1.59× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| multiply | 3 elements | 427.4 | 268.9 | 1.59× faster |
| power | 3 elements | 507.2 | 317.4 | 1.60× faster |
| pow | 3 elements | 504.8 | 315.7 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Array method: ravel | 1,024 elements | 149.0 | 92.0 | 1.62× faster |
| Array method: ravel | 3 elements | 149.2 | 91.6 | 1.63× faster |
| sqrt out | 512 elements | 815.0 | 500.0 | 1.63× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 390.0 | 1.64× faster |
| fmax | 1,024 elements | 886.5 | 536.5 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 870.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 2,400.0 | 1.71× faster |
| isfinite | 1,024 elements | 752.0 | 440.0 | 1.71× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| subtract | 3 elements | 437.8 | 255.8 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| minimum | 1,024 elements | 828.2 | 480.1 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,487.4 | 858.7 | 1.73× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| remainder | 3 elements | 483.0 | 278.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| mod | 3 elements | 486.2 | 279.5 | 1.74× faster |
| maximum | 1,024 elements | 842.7 | 484.1 | 1.74× faster |
| fmin | 1,024 elements | 917.5 | 525.0 | 1.75× faster |
| zeros | 3 elements | 192.8 | 110.2 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,189.2 | 4,100.1 | 1.75× faster |
| negative | 1,024 elements | 685.6 | 390.7 | 1.75× faster |
| fmin.different | 1,024 elements | 865.5 | 492.5 | 1.76× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| empty | 3 elements | 193.2 | 109.7 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 1,040.0 | 590.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,276.7 | 2,419.7 | 1.77× faster |
| integer true divide | 1,024 elements, int64 | 2,649.7 | 1,498.8 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| divide | 1,024 elements | 1,012.9 | 572.4 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 994.2 | 561.8 | 1.77× faster |
| true divide | 1,024 elements | 1,015.0 | 571.4 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| trunc | 3 elements | 405.5 | 228.0 | 1.78× faster |
| nvarray | 3 elements | 194.6 | 109.2 | 1.78× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,665.0 | 1,491.6 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 3,711.6 | 2,062.0 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 29,565.0 | 16,280.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,840.0 | 2,660.0 | 1.82× faster |
| 3D vector addition | pre-existing rows | 466.7 | 255.4 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 29,740.0 | 16,250.0 | 1.83× faster |
| fabs | 3 elements | 405.0 | 221.0 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,027.0 | 560.2 | 1.83× faster |
| zeros | 1,024 elements | 331.3 | 180.2 | 1.84× faster |
| ndim | 1,024 elements | 208.5 | 113.0 | 1.85× faster |
| ndim | 3 elements | 210.0 | 113.5 | 1.85× faster |
| 2D vector addition | pre-existing rows | 465.5 | 251.4 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,000.0 | 540.0 | 1.85× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,586.6 | 1,396.7 | 1.85× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,540.0 | 830.0 | 1.86× faster |
| interp.periodic | 1,024 elements | 51,438.5 | 27,574.5 | 1.87× faster |
| normalize | 1,024 elements | 3,070.4 | 1,645.7 | 1.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,215.0 | 650.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,575.0 | 16,295.0 | 1.88× faster |
| Array method: max | 1,024 elements | 932.0 | 496.7 | 1.88× faster |
| abs | 1,024 elements | 735.2 | 391.3 | 1.88× faster |
| logical and | 1,024 elements | 1,581.2 | 840.3 | 1.88× faster |
| empty like | 3 elements | 296.5 | 157.5 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 467.2 | 247.9 | 1.88× faster |
| size | 3 elements | 247.0 | 131.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,000.0 | 1,590.0 | 1.89× faster |
| Output reuse: isinf | 512 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 2,970.0 | 1,565.0 | 1.90× faster |
| absolute | 1,024 elements | 743.4 | 390.9 | 1.90× faster |
| size | 1,024 elements | 249.5 | 131.0 | 1.90× faster |
| Output reuse: rint | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| less equal | 1,024 elements | 710.2 | 370.5 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 2,184.0 | 1,137.5 | 1.92× faster |
| floor divide | 3 elements | 485.2 | 252.5 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,186.0 | 1,134.2 | 1.93× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,070.4 | 554.4 | 1.93× faster |
| exp | 3 elements | 435.0 | 224.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| Output reuse: abs | 512 × 3, float64 | 760.0 | 390.0 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,100.0 | 1.95× faster |
| fromiter | 3 elements | 617.5 | 316.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,390.0 | 710.0 | 1.96× faster |
| not equal | 1,024 elements | 729.9 | 372.0 | 1.96× faster |
| arcsinh | 3 elements | 475.5 | 242.0 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,380.0 | 700.0 | 1.97× faster |
| Output reuse: negative | 512 × 3, float64 | 770.0 | 390.0 | 1.97× faster |
| arctan | 3 elements | 441.5 | 223.0 | 1.98× faster |
| Array method: min | 1,024 elements | 923.8 | 466.1 | 1.98× faster |
| integer maximum | 1,024 elements, int64 | 809.9 | 407.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 250.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 740.0 | 370.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| subtract | 1,024 elements | 789.5 | 393.9 | 2.00× faster |
| mod | 1,024 elements | 14,966.5 | 7,461.5 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 482.6 | 240.2 | 2.01× faster |
| nvarray | 1,024 elements | 333.0 | 165.3 | 2.01× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,230.0 | 610.0 | 2.02× faster |
| Output reuse: cos | 8 × 3, float64 | 465.0 | 230.0 | 2.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,900.0 | 2.03× faster |
| isscalar | 3 elements | 678.0 | 334.5 | 2.03× faster |
| integer operator.power | 1,024 elements, int64 | 2,203.4 | 1,086.8 | 2.03× faster |
| where(condition): 1d | 512 elements | 2,120.0 | 1,045.0 | 2.03× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,089.5 | 4,474.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,550.0 | 9,100.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,500.0 | 2.04× faster |
| remainder | 1,024 elements | 15,451.0 | 7,566.0 | 2.04× faster |
| empty | 1,024 elements | 241.9 | 118.4 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 920.0 | 450.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,900.0 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,350.0 | 660.0 | 2.05× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,350.0 | 1,140.0 | 2.06× faster |
| argmax | 1,024 elements | 1,269.0 | 615.0 | 2.06× faster |
| array | 3 elements | 381.5 | 184.5 | 2.07× faster |
| sinh | 3 elements | 453.0 | 219.0 | 2.07× faster |
| frombuffer.writable | 1,024 elements | 252.0 | 121.5 | 2.07× faster |
| integer multiply | 3 elements, int64 | 430.8 | 207.5 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| degrees | 3 elements | 388.3 | 186.8 | 2.08× faster |
| signbit | 1,024 elements | 677.5 | 325.0 | 2.08× faster |
| arcsin | 3 elements | 445.0 | 213.0 | 2.09× faster |
| pow | 1,024 elements | 17,872.0 | 8,549.2 | 2.09× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,005.0 | 10,990.0 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 498.3 | 238.0 | 2.09× faster |
| 2D vector subtraction | pre-existing rows | 485.9 | 232.0 | 2.09× faster |
| right shift | 3 elements | 437.7 | 208.9 | 2.10× faster |
| power | 1,024 elements | 17,926.5 | 8,551.7 | 2.10× faster |
| radians | 3 elements | 392.0 | 186.9 | 2.10× faster |
| isscalar | 1,024 elements | 684.0 | 325.5 | 2.10× faster |
| deg2rad | 3 elements | 392.9 | 186.9 | 2.10× faster |
| expm1 | 3 elements | 441.5 | 210.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 9,200.0 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 900.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,600.0 | 8,800.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 465.0 | 220.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,856.0 | 6,551.6 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| log2 | 3 elements | 440.0 | 208.0 | 2.12× faster |
| log1p | 3 elements | 419.0 | 198.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 850.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 5,814.5 | 2,744.9 | 2.12× faster |
| greater | 1,024 elements | 724.5 | 341.8 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| square | 3 elements | 413.5 | 194.5 | 2.13× faster |
| log | 3 elements | 420.0 | 197.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,600.0 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| integer minimum | 1,024 elements, int64 | 798.4 | 373.4 | 2.14× faster |
| Output reuse: add | 512 × 3, float64 | 1,005.0 | 470.0 | 2.14× faster |
| less | 1,024 elements | 725.4 | 338.3 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| left shift | 3 elements | 431.4 | 200.8 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 4,700.0 | 2.15× faster |
| rad2deg | 3 elements | 392.3 | 182.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| logical xor | 3 elements | 450.9 | 208.2 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,400.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 446.1 | 205.4 | 2.17× faster |
| log10 | 3 elements | 434.5 | 200.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 4,550.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,500.0 | 8,500.0 | 2.18× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,655.0 | 760.0 | 2.18× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,850.0 | 15,521.5 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| frombuffer.writable | 3 elements | 261.0 | 119.5 | 2.18× faster |
| logical or | 3 elements | 448.8 | 205.4 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 800.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| multiply | 1,024 elements | 779.3 | 355.3 | 2.19× faster |
| integer add | 3 elements, int64 | 419.4 | 190.9 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| greater equal | 1,024 elements | 745.4 | 338.3 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,950.0 | 8,600.0 | 2.20× faster |
| arctan2 | 3 elements | 457.4 | 207.1 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,910.0 | 1,310.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.0 | 11,700.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 180.0 | 2.22× faster |
| rint | 1,024 elements | 770.5 | 346.5 | 2.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 890.0 | 400.0 | 2.23× faster |
| matmul | 1,024 elements | 1,066.3 | 478.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 12,000.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 8,500.0 | 2.24× faster |
| Array method: copy | 3 elements | 279.3 | 124.9 | 2.24× faster |
| integer mod | 1,024 elements, int64 | 8,067.5 | 3,606.2 | 2.24× faster |
| integer subtract | 3 elements, int64 | 430.8 | 192.5 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 795.1 | 354.4 | 2.24× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| isinf | 1,024 elements | 716.5 | 319.0 | 2.25× faster |
| dot | 1,024 elements | 818.0 | 364.1 | 2.25× faster |
| empty like | 1,024 elements | 338.5 | 150.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 450.0 | 200.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| nanmin | 1,024 elements, finite/NaN | 3,245.0 | 1,439.0 | 2.26× faster |
| Output reuse: square | 512 × 3, float64 | 790.0 | 350.0 | 2.26× faster |
| integer remainder | 1,024 elements, int64 | 8,160.9 | 3,609.2 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| nanmax | 1,024 elements, finite/NaN | 3,257.0 | 1,438.0 | 2.26× faster |
| integer power | 3 elements, int64 | 423.7 | 186.9 | 2.27× faster |
| equal | 1,024 elements | 764.4 | 337.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,150.0 | 11,500.0 | 2.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 215.0 | 2.28× faster |
| transpose | 1 × 3 | 394.5 | 173.0 | 2.28× faster |
| integer pow | 3 elements, int64 | 427.6 | 187.5 | 2.28× faster |
| integer less | 1,024 elements, int64 | 805.1 | 352.9 | 2.28× faster |
| integer equal | 1,024 elements, int64 | 788.5 | 345.6 | 2.28× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,917.3 | 3,467.8 | 2.28× faster |
| Array method: flatten | 3 elements | 280.7 | 122.9 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| cumprod | 1,024 elements | 4,974.8 | 2,174.7 | 2.29× faster |
| Output reuse: amax | 512 × 3, float64 | 15,360.0 | 6,710.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,350.0 | 11,500.0 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 813.0 | 354.8 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,600.0 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 817.4 | 355.1 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,200.0 | 11,800.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,300.0 | 11,400.0 | 2.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,710.0 | 2,470.0 | 2.31× faster |
| frombuffer | 1,024 elements | 267.5 | 115.5 | 2.32× faster |
| integer mod | 3 elements, int64 | 448.4 | 193.3 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,700.0 | 2.32× faster |
| concatenate | 3 elements | 742.5 | 319.5 | 2.32× faster |
| bitwise and | 3 elements | 431.8 | 185.8 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,200.0 | 11,250.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 910.0 | 390.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,400.0 | 7,450.0 | 2.34× faster |
| integer remainder | 3 elements, int64 | 451.3 | 192.8 | 2.34× faster |
| operator.matmul | 1,024 elements | 966.0 | 412.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 431.9 | 184.2 | 2.34× faster |
| greater equal | 3 elements | 455.6 | 194.3 | 2.34× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 200.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| bitwise xor | 3 elements | 431.1 | 183.2 | 2.35× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,765.0 | 1,175.0 | 2.35× faster |
| logical or | 1,024 elements | 1,586.7 | 673.6 | 2.36× faster |
| bitwise or | 3 elements | 436.4 | 184.8 | 2.36× faster |
| frombuffer | 3 elements | 276.5 | 117.0 | 2.36× faster |
| integer negative | 1,024 elements, int64 | 674.3 | 284.3 | 2.37× faster |
| floor divide | 1,024 elements | 14,982.5 | 6,314.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,010.0 | 425.0 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 340.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| rint | 3 elements | 404.0 | 169.0 | 2.39× faster |
| equal | 3 elements | 445.4 | 186.0 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 477.1 | 199.1 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 250.0 | 2.40× faster |
| isinf | 3 elements | 384.0 | 160.0 | 2.40× faster |
| integer less | 3 elements, int64 | 431.6 | 179.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,200.0 | 2.41× faster |
| Array method: astype | 3 elements | 380.8 | 157.9 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| integer greater | 3 elements, int64 | 434.7 | 179.7 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 451.1 | 186.3 | 2.42× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,850.0 | 5,300.0 | 2.42× faster |
| floor | 3 elements | 406.4 | 167.5 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| less equal | 3 elements | 440.9 | 181.0 | 2.44× faster |
| integer divmod | 3 elements, int64 | 1,098.6 | 451.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 439.1 | 180.1 | 2.44× faster |
| integer less equal | 3 elements, int64 | 435.1 | 178.1 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| integer not equal | 3 elements, int64 | 441.8 | 180.4 | 2.45× faster |
| round.decimals | 3 elements | 2,616.5 | 1,068.0 | 2.45× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| ceil | 3 elements | 413.3 | 168.3 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 476.2 | 193.8 | 2.46× faster |
| hypot | 3 elements | 438.9 | 178.6 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,600.0 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 371.0 | 150.5 | 2.47× faster |
| column stack | 1,024 elements | 3,351.0 | 1,359.0 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| reshape | 1,024 elements | 710.5 | 287.5 | 2.47× faster |
| Output reuse: equal | 512 × 3, float64 | 890.0 | 360.0 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 890.0 | 360.0 | 2.47× faster |
| Output reuse: less equal | 512 × 3, float64 | 890.0 | 360.0 | 2.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,180.0 | 1,690.0 | 2.47× faster |
| Output reuse: concatenate | 8 × 3, float64 | 940.0 | 380.0 | 2.47× faster |
| isfinite | 3 elements | 438.0 | 177.0 | 2.47× faster |
| interp.unordered | 1,024 elements | 37,706.0 | 15,225.5 | 2.48× faster |
| copysign | 3 elements | 443.5 | 179.0 | 2.48× faster |
| operator.divmod | 3 elements | 1,153.3 | 465.3 | 2.48× faster |
| Output reuse: amin | 512 × 3, float64 | 15,235.0 | 6,110.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,250.0 | 500.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 200.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| copy | 3 elements | 510.0 | 204.0 | 2.50× faster |
| around.decimals | 3 elements | 2,562.0 | 1,022.0 | 2.51× faster |
| inner | 1,024 elements | 1,042.0 | 414.5 | 2.51× faster |
| Output reuse: less | 512 × 3, float64 | 905.0 | 360.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 466.2 | 184.9 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,150.0 | 7,950.0 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 650.0 | 2.54× faster |
| logical and | 3 elements | 455.6 | 179.3 | 2.54× faster |
| integer not equal | 1,024 elements, int64 | 789.8 | 310.3 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,650.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,650.0 | 2.55× faster |
| greater | 3 elements | 459.3 | 180.4 | 2.55× faster |
| integer operator.greater equal | 1,024 elements, int64 | 840.3 | 329.8 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| not equal | 3 elements | 459.9 | 179.8 | 2.56× faster |
| less | 3 elements | 455.3 | 178.0 | 2.56× faster |
| Arguments: searchsorted right | 512 elements | 1,050.0 | 410.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,250.0 | 7,900.0 | 2.56× faster |
| squared length | 1,024 elements | 915.1 | 356.9 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.0 | 230.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,850.0 | 5,000.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,120.0 | 1,990.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 7,170.0 | 2,785.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,250.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 416.5 | 161.5 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| logical not | 1,024 elements | 1,202.2 | 464.5 | 2.59× faster |
| Arguments: bincount weights | 8 elements | 570.0 | 220.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,600.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,500.0 | 2.60× faster |
| operator.left shift | 3 elements | 480.6 | 184.7 | 2.60× faster |
| integer operator.negative | 1,024 elements, int64 | 682.6 | 262.3 | 2.60× faster |
| operator.floordiv | 3 elements | 497.3 | 191.0 | 2.60× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,150.0 | 441.5 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 7,700.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| integer operator.greater | 1,024 elements, int64 | 862.7 | 329.6 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,450.0 | 2.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,810.0 | 690.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,260.0 | 480.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,600.0 | 6,700.0 | 2.63× faster |
| operator.right shift | 3 elements | 484.1 | 184.2 | 2.63× faster |
| arccos | 3 elements | 409.8 | 155.8 | 2.63× faster |
| maximum | 3 elements | 442.5 | 168.2 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| tan | 3 elements | 400.6 | 152.2 | 2.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 441.4 | 167.7 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,850.0 | 10,200.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,500.0 | 7,400.0 | 2.64× faster |
| minimum | 3 elements | 445.5 | 168.9 | 2.64× faster |
| isnan | 3 elements | 412.0 | 156.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,850.0 | 9,400.0 | 2.64× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 155.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 10,050.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| result type | 1,024 elements | 216.4 | 81.6 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,978.5 | 1,122.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,100.0 | 10,200.0 | 2.66× faster |
| Array method: astype | 1,024 elements | 1,078.8 | 405.9 | 2.66× faster |
| nonzero | 3 elements | 605.0 | 227.5 | 2.66× faster |
| invert | 3 elements | 390.3 | 146.6 | 2.66× faster |
| bitwise not | 3 elements | 393.0 | 147.4 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 872.3 | 326.2 | 2.67× faster |
| bitwise invert | 3 elements | 393.7 | 147.1 | 2.68× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 560.0 | 2.68× faster |
| logical xor | 1,024 elements | 2,139.6 | 796.5 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| integer operator.power | 3 elements, int64 | 447.0 | 166.3 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,900.0 | 10,000.0 | 2.69× faster |
| atleast 1d | 1,024 elements | 280.0 | 104.0 | 2.69× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,050.0 | 1,500.0 | 2.70× faster |
| result type | 3 elements | 216.6 | 80.2 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 9,600.0 | 2.71× faster |
| integer operator.subtract | 3 elements, int64 | 469.1 | 173.1 | 2.71× faster |
| signbit | 3 elements | 445.0 | 164.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| unravel index | 3 elements | 917.0 | 337.5 | 2.72× faster |
| shape | 3 elements | 240.5 | 88.5 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,050.0 | 7,000.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| atleast 1d | 3 elements | 280.5 | 103.0 | 2.72× faster |
| cos | 3 elements | 394.3 | 144.6 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.0 | 9,600.0 | 2.73× faster |
| integer negative | 3 elements, int64 | 399.4 | 146.1 | 2.73× faster |
| shape | 1,024 elements | 241.0 | 88.0 | 2.74× faster |
| integer maximum | 3 elements, int64 | 435.6 | 159.0 | 2.74× faster |
| Array method: copy | 1,024 elements | 524.3 | 191.3 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,050.0 | 9,500.0 | 2.74× faster |
| sin | 3 elements | 406.2 | 148.1 | 2.74× faster |
| isnan | 1,024 elements | 635.5 | 231.5 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 471.2 | 171.5 | 2.75× faster |
| squared distance | 1,024 elements | 1,908.3 | 694.5 | 2.75× faster |
| add | 1,024 elements | 792.3 | 288.2 | 2.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer minimum | 3 elements, int64 | 437.9 | 159.0 | 2.75× faster |
| integer operator.less | 1,024 elements, int64 | 888.7 | 322.3 | 2.76× faster |
| sign | 3 elements | 408.0 | 147.9 | 2.76× faster |
| reshape | 3 elements | 749.0 | 271.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| atleast 2d | 3 elements | 517.0 | 187.0 | 2.76× faster |
| count nonzero | 3 elements | 312.5 | 113.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,950.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| fmax | 3 elements | 489.0 | 176.5 | 2.77× faster |
| Arguments: interp period | 512 elements | 20,735.0 | 7,480.0 | 2.77× faster |
| atleast 2d | 1,024 elements | 520.0 | 187.5 | 2.77× faster |
| fmin | 3 elements | 497.0 | 179.0 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| diagonal | 32 × 32 | 711.0 | 255.5 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 6,600.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| integer absolute | 3 elements, int64 | 379.9 | 136.1 | 2.79× faster |
| concatenate | 1,024 elements | 1,295.5 | 463.5 | 2.80× faster |
| Array method: flatten | 1,024 elements | 529.9 | 189.4 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,680.0 | 600.0 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Array protocol: contains | 1,024 int64 elements | 2,427.8 | 866.6 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,635.0 | 940.0 | 2.80× faster |
| bincount | 3 elements | 425.5 | 151.5 | 2.81× faster |
| integer abs | 3 elements, int64 | 379.5 | 135.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,600.0 | 2.81× faster |
| operator.xor | 3 elements | 478.4 | 169.7 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 482.3 | 169.8 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| diagonal | 1 × 3 | 726.5 | 255.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 809.3 | 282.7 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 471.3 | 164.5 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| positive | 3 elements | 395.8 | 137.8 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,760.0 | 610.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| transpose | 16 × 64 | 450.5 | 155.0 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 330.0 | 2.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,620.0 | 900.0 | 2.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| integer operator.equal | 3 elements, int64 | 463.4 | 158.1 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| integer subtract | 1,024 elements, int64 | 1,131.1 | 385.4 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 360.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 2,000.0 | 2.95× faster |
| integer operator.less equal | 3 elements, int64 | 466.0 | 157.7 | 2.95× faster |
| Output reuse: fmin | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 489.4 | 165.4 | 2.96× faster |
| true divide | 3 elements | 417.3 | 141.0 | 2.96× faster |
| integer operator.not equal | 3 elements, int64 | 469.2 | 158.4 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.0 | 1,350.0 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 468.7 | 158.1 | 2.96× faster |
| linspace: dtype=float64 | 512 samples | 6,305.0 | 2,125.0 | 2.97× faster |
| square | 1,024 elements | 777.5 | 262.0 | 2.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,338.7 | 450.8 | 2.97× faster |
| integer operator.equal | 1,024 elements, int64 | 830.8 | 279.6 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,750.0 | 2.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,750.0 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,800.0 | 2.97× faster |
| random.rand | 1,024 elements | 6,882.0 | 2,311.5 | 2.98× faster |
| integer operator.greater equal | 3 elements, int64 | 470.6 | 158.0 | 2.98× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,980.0 | 1,000.0 | 2.98× faster |
| 3D vector absolute value | pre-existing rows | 407.2 | 136.5 | 2.98× faster |
| absolute | 3 elements | 408.7 | 136.8 | 2.99× faster |
| 2D vector absolute value | pre-existing rows | 405.9 | 135.6 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,950.0 | 650.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| Arguments: diff order axis | 512 × 3, float64 | 8,890.0 | 2,950.0 | 3.01× faster |
| divide | 3 elements | 424.9 | 140.9 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,050.0 | 2,000.0 | 3.02× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,150.0 | 1,370.0 | 3.03× faster |
| sqrt | 3 elements | 396.6 | 130.9 | 3.03× faster |
| abs | 3 elements | 414.8 | 136.4 | 3.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,480.0 | 2,130.0 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,070.0 | 680.0 | 3.04× faster |
| flip | 1,024 elements | 470.5 | 154.5 | 3.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,590.0 | 850.0 | 3.05× faster |
| flip | 3 elements | 471.5 | 154.5 | 3.05× faster |
| unique: return counts | 512 elements | 13,240.0 | 4,330.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| vecdot | 1,024 elements | 916.0 | 298.5 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| where | 1,024 elements | 2,155.9 | 701.1 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,300.0 | 3.08× faster |
| around.decimals | 1,024 elements | 4,026.0 | 1,304.0 | 3.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,096.8 | 354.9 | 3.09× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 210.0 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| negative | 3 elements | 417.1 | 134.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,150.0 | 3.12× faster |
| vstack | 1,024 elements | 2,868.5 | 919.0 | 3.12× faster |
| fmin.different | 3 elements | 439.5 | 140.5 | 3.13× faster |
| integer operator.negative | 3 elements, int64 | 411.0 | 131.2 | 3.13× faster |
| diag | 3 elements | 1,139.0 | 363.5 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| logical not | 3 elements | 405.8 | 129.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,700.0 | 3.15× faster |
| array equal | 3 elements | 1,422.5 | 452.0 | 3.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 630.0 | 200.0 | 3.15× faster |
| Array method: all | 1,024 elements | 2,495.6 | 791.7 | 3.15× faster |
| array equal | 1,024 elements | 2,021.0 | 641.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,390.0 | 440.0 | 3.16× faster |
| arange | 3 elements | 443.9 | 140.3 | 3.16× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,560.0 | 1,125.0 | 3.16× faster |
| integer operator.invert | 3 elements, int64 | 404.8 | 127.9 | 3.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| integer positive | 3 elements, int64 | 392.8 | 124.0 | 3.17× faster |
| array equiv | 3 elements | 1,892.5 | 597.0 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 2,000.0 | 630.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| round.decimals | 1,024 elements | 4,014.0 | 1,263.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.0 | 310.0 | 3.19× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 200.0 | 3.20× faster |
| argmin | 1,024 elements | 1,326.0 | 414.0 | 3.20× faster |
| integer divmod | 1,024 elements, int64 | 9,109.8 | 2,841.5 | 3.21× faster |
| bool | scalar 3 | 277.5 | 86.5 | 3.21× faster |
| bool | scalar 1,024 | 277.5 | 86.5 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,345.0 | 730.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,150.0 | 3.22× faster |
| operator.divmod | 1,024 elements | 9,144.6 | 2,840.1 | 3.22× faster |
| copy | 1,024 elements | 880.5 | 273.0 | 3.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,710.0 | 530.0 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,500.0 | 1,700.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 571.5 | 176.5 | 3.24× faster |
| frombuffer.offset | 3 elements | 557.5 | 172.0 | 3.24× faster |
| linspace: retstep=True | 512 samples | 5,745.0 | 1,770.0 | 3.25× faster |
| isclose | 1,024 elements | 19,039.0 | 5,864.0 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 200.0 | 3.25× faster |
| bitwise or | 1,024 elements | 1,122.9 | 345.4 | 3.25× faster |
| fliplr | 1,024 elements | 403.5 | 124.0 | 3.25× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 310.0 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,380.0 | 730.0 | 3.26× faster |
| integer operator.absolute | 3 elements, int64 | 405.6 | 124.4 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,550.0 | 1,700.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| linspace: dtype=bool | 512 samples | 7,305.0 | 2,230.0 | 3.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 1,800.0 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,100.0 | 640.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 978.0 | 297.5 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 916.9 | 278.0 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,863.5 | 565.0 | 3.30× faster |
| Output reuse: maximum | 8 × 3, float64 | 660.0 | 200.0 | 3.30× faster |
| divmod | 1,024 elements | 14,594.0 | 4,414.0 | 3.31× faster |
| bitwise xor | 1,024 elements | 1,134.4 | 343.0 | 3.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,490.0 | 750.0 | 3.32× faster |
| fliplr | 3 elements | 410.5 | 123.5 | 3.32× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,180.0 | 355.0 | 3.32× faster |
| squeeze | 1 × 3 | 372.5 | 112.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,350.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| array equiv | 1,024 elements | 2,517.0 | 755.0 | 3.33× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,670.0 | 800.0 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,850.0 | 2,050.0 | 3.34× faster |
| bitwise and | 1,024 elements | 1,146.8 | 342.4 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| Array method: prod | 3 elements | 766.5 | 228.0 | 3.36× faster |
| linspace: dtype=int64 | 512 samples | 7,940.0 | 2,360.0 | 3.36× faster |
| integer operator.positive | 3 elements, int64 | 407.4 | 121.0 | 3.37× faster |
| diag | 32 elements | 1,521.5 | 451.5 | 3.37× faster |
| random.uniform | 1,024 elements | 8,888.5 | 2,634.5 | 3.37× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,420.0 | 420.0 | 3.38× faster |
| moveaxis | 1 × 3 | 2,354.5 | 696.0 | 3.38× faster |
| 2D vector addition | indexed row, tuple as right operand | 969.9 | 286.3 | 3.39× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,390.0 | 410.0 | 3.39× faster |
| ptp | 1,024 elements | 2,769.0 | 815.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| bincount | 1,024 elements | 1,536.0 | 451.5 | 3.40× faster |
| Arguments: index range | 512 × 3, float64 | 29,440.0 | 8,650.0 | 3.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,180.0 | 640.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| moveaxis | 16 × 64 | 2,435.5 | 713.5 | 3.41× faster |
| 2D vector unary plus | pre-existing rows | 420.3 | 123.0 | 3.42× faster |
| eye | 32 × 32 | 1,516.0 | 443.5 | 3.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,550.0 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 927.0 | 271.1 | 3.42× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,540.0 | 450.0 | 3.42× faster |
| 3D vector unary plus | pre-existing rows | 420.3 | 122.8 | 3.42× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,903.0 | 9,599.1 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| integer add | 1,024 elements, int64 | 1,048.8 | 305.5 | 3.43× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 951.1 | 277.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,950.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,800.0 | 3.44× faster |
| Output reuse: positive | 512 × 3, float64 | 930.0 | 270.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 885.4 | 257.0 | 3.45× faster |
| integer floor divide | 1,024 elements, int64 | 8,036.8 | 2,332.5 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| vstack | 3 elements | 2,138.0 | 619.5 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 550.0 | 3.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,500.0 | 3.46× faster |
| Arguments: fromiter count | 512 Python integers | 8,680.0 | 2,510.0 | 3.46× faster |
| integer multiply | 1,024 elements, int64 | 1,129.7 | 326.5 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,810.0 | 1,100.0 | 3.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,550.0 | 3,900.0 | 3.47× faster |
| Array method: min | 3 elements | 703.3 | 202.2 | 3.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 11,500.0 | 3,300.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,250.0 | 3,800.0 | 3.49× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.5 | 104.5 | 3.49× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,011.7 | 289.6 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 2,000.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 12,450.0 | 3,550.0 | 3.51× faster |
| column stack | 3 elements | 2,082.0 | 591.5 | 3.52× faster |
| random.rand | 3 elements | 664.0 | 188.5 | 3.52× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,305.0 | 370.0 | 3.53× faster |
| count nonzero | 1,024 elements | 1,055.0 | 299.0 | 3.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 1,700.0 | 3.53× faster |
| divmod | 3 elements | 1,174.9 | 332.6 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 985.0 | 278.8 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Array method: max | 3 elements | 718.7 | 201.9 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,086.3 | 2,265.5 | 3.57× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,176.4 | 329.4 | 3.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,500.0 | 3.57× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,610.0 | 450.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 3,800.0 | 3.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,750.0 | 4,400.0 | 3.58× faster |
| invert | 1,024 elements | 1,033.4 | 288.3 | 3.58× faster |
| bitwise not | 1,024 elements | 1,034.6 | 288.4 | 3.59× faster |
| bitwise invert | 1,024 elements | 1,036.6 | 288.2 | 3.60× faster |
| diff | 3 elements | 1,994.0 | 554.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,880.0 | 800.0 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 32,993.0 | 9,160.9 | 3.60× faster |
| flatnonzero | 3 elements | 1,134.5 | 314.5 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,010.0 | 1,110.0 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,700.0 | 470.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,400.0 | 3.62× faster |
| trace | 32 × 32 | 1,207.0 | 333.5 | 3.62× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,420.0 | 2,050.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| isneginf | 1,024 elements | 2,307.0 | 635.0 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 948.1 | 260.5 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| linspace: endpoint=False | 512 samples | 5,120.0 | 1,400.0 | 3.66× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 968.6 | 263.5 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,400.0 | 3.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,700.0 | 1,550.0 | 3.68× faster |
| outer | 1,024 elements | 17,093.5 | 4,644.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 964.6 | 261.8 | 3.68× faster |
| 3D vector negation | pre-existing rows | 438.1 | 118.9 | 3.68× faster |
| ix  | 1,024 elements | 2,157.4 | 585.5 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 968.2 | 262.4 | 3.69× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 560.0 | 3.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,900.0 | 4,300.0 | 3.70× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| distance | 1,024 elements | 2,782.4 | 750.6 | 3.71× faster |
| intp | scalar 1,024 | 317.0 | 85.5 | 3.71× faster |
| fromiter | 1,024 elements | 17,356.0 | 4,678.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,250.0 | 3,300.0 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,390.0 | 1,990.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: invert | 512 × 3, int64 | 1,300.0 | 350.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 992.6 | 267.2 | 3.71× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| Array method: sum | 1,024 elements | 1,001.0 | 268.5 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,050.0 | 3,500.0 | 3.73× faster |
| sign | 1,024 elements | 1,598.3 | 427.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 3,900.0 | 3.74× faster |
| intp | scalar 3 | 316.5 | 84.5 | 3.75× faster |
| 2D vector negation | pre-existing rows | 444.2 | 118.5 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| cumsum | 1,024 elements | 4,112.0 | 1,093.5 | 3.76× faster |
| amax | 1,024 elements | 1,586.5 | 421.2 | 3.77× faster |
| allclose | 1,024 elements | 21,504.5 | 5,704.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,450.0 | 3,300.0 | 3.77× faster |
| int64 | scalar 3 | 321.0 | 85.0 | 3.78× faster |
| int64 | scalar 1,024 | 321.0 | 85.0 | 3.78× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| stack | 1,024 elements | 3,137.0 | 830.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,200.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,005.4 | 265.7 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,250.0 | 3,500.0 | 3.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,150.0 | 4,000.0 | 3.79× faster |
| Array method: any | 3 elements | 1,455.0 | 384.0 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,450.0 | 3.79× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,500.0 | 1,450.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,800.0 | 3,900.0 | 3.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,029.6 | 270.8 | 3.80× faster |
| broadcast arrays | 3 elements | 1,314.0 | 345.5 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,850.0 | 1,800.0 | 3.81× faster |
| Arguments: searchsorted right | 8 elements | 1,030.0 | 270.0 | 3.81× faster |
| ix  | 3 elements | 2,163.9 | 566.8 | 3.82× faster |
| Output reuse: sum | 512 × 3, float64 | 7,180.0 | 1,880.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,400.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,250.0 | 850.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,020.4 | 266.8 | 3.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,204.5 | 314.9 | 3.83× faster |
| operator.xor | 1,024 elements | 1,233.0 | 322.1 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,250.0 | 3,200.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,500.0 | 3,000.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,900.0 | 1,800.0 | 3.83× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,025.7 | 267.3 | 3.84× faster |
| unique: return index | 512 elements | 16,060.0 | 4,180.0 | 3.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,855.0 | 3,345.0 | 3.84× faster |
| take | 3 elements | 999.5 | 260.0 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,460.0 | 900.0 | 3.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,700.0 | 3,300.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,630.0 | 680.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 800.0 | 3.88× faster |
| rollaxis | 16 × 64 | 712.0 | 183.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| rollaxis | 1 × 3 | 711.0 | 183.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,000.0 | 1,800.0 | 3.89× faster |
| clip | 1,024 elements | 2,807.9 | 721.7 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,850.0 | 3.89× faster |
| broadcast arrays | 1,024 elements | 1,320.5 | 339.0 | 3.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 420.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,750.0 | 3,000.0 | 3.92× faster |
| Array protocol: iter | 3 int64 elements | 616.3 | 157.3 | 3.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: hypot | 8 × 3, float64 | 750.0 | 190.0 | 3.95× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 580.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,050.0 | 3,050.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,050.0 | 3,800.0 | 3.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,030.0 | 1,270.0 | 3.96× faster |
| Arguments: take clip | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| arange | 1,024 elements | 825.9 | 208.2 | 3.97× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,185.9 | 298.7 | 3.97× faster |
| rad2deg | 1,024 elements | 2,035.2 | 512.6 | 3.97× faster |
| integer operator.invert | 1,024 elements, int64 | 1,030.4 | 258.9 | 3.98× faster |
| meshgrid | two 32-element vectors | 12,888.5 | 3,236.0 | 3.98× faster |
| amin | 1,024 elements | 1,630.5 | 408.9 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 720.0 | 180.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,265.0 | 1,315.0 | 4.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,245.0 | 810.0 | 4.01× faster |
| Output reuse: stack | 8 × 3, float64 | 2,580.0 | 640.0 | 4.03× faster |
| 2D vector addition | existing row, tuple as right operand | 746.1 | 184.9 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 874.9 | 216.1 | 4.05× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,660.0 | 410.0 | 4.05× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,215.0 | 300.0 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,700.0 | 4.05× faster |
| ravel multi index | 3 elements | 1,117.0 | 275.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 1,800.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| integer operator.add | 1,024 elements, int64 | 1,166.9 | 287.1 | 4.06× faster |
| trace | 1 × 3 | 1,227.5 | 302.0 | 4.06× faster |
| degrees | 1,024 elements | 2,122.1 | 521.8 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,250.0 | 4.08× faster |
| eye | 2 × 2 | 1,361.0 | 333.5 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 2,400.0 | 4.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| positive | 1,024 elements | 836.3 | 203.9 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,300.0 | 4.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,350.0 | 3,000.0 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 750.8 | 182.1 | 4.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,900.0 | 2,400.0 | 4.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,600.0 | 1,600.0 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,280.0 | 310.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 777.6 | 188.2 | 4.13× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,655.0 | 400.0 | 4.14× faster |
| 2D vector addition | existing row, tuple as left operand | 732.7 | 177.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,400.0 | 4.14× faster |
| diff | 1,024 elements | 2,827.5 | 682.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,100.0 | 3,400.0 | 4.15× faster |
| identity | 2 × 2 | 1,602.0 | 386.0 | 4.15× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,290.0 | 310.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 180.0 | 4.17× faster |
| cross | 1,024 × 3 | 26,516.5 | 6,358.2 | 4.17× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,720.0 | 890.0 | 4.18× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,649.5 | 394.5 | 4.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,160.0 | 1,230.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,750.0 | 2,800.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 950.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: round | 512 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 743.8 | 175.1 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,865.0 | 1,380.0 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 755.0 | 177.5 | 4.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,700.0 | 5,100.0 | 4.25× faster |
| all | 1,024 elements | 3,081.1 | 723.8 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,150.0 | 5,200.0 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,690.0 | 630.0 | 4.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,100.0 | 3,300.0 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,950.0 | 4,900.0 | 4.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 782.7 | 183.0 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 180.0 | 4.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,850.0 | 2,300.0 | 4.28× faster |
| full | 3 elements | 762.5 | 178.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 755.6 | 176.0 | 4.29× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,320.0 | 540.0 | 4.30× faster |
| full like | 3 elements | 999.0 | 232.5 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as left operand | 759.2 | 176.6 | 4.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,280.0 | 2,390.0 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,200.0 | 3,300.0 | 4.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 2,300.0 | 4.30× faster |
| integer divide | 3 elements, int64 | 995.5 | 231.2 | 4.31× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,335.0 | 310.0 | 4.31× faster |
| integer true divide | 3 elements, int64 | 1,000.0 | 231.2 | 4.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,095.0 | 1,640.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 180.0 | 4.33× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 180.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 783.5 | 180.5 | 4.34× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 740.7 | 170.3 | 4.35× faster |
| broadcast to | 1,024 elements | 2,291.5 | 526.5 | 4.35× faster |
| identity | 32 × 32 | 2,087.0 | 479.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 777.2 | 178.2 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,250.0 | 5,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 789.2 | 180.4 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 1,200.0 | 4.38× faster |
| expand dims | 3 elements | 1,458.0 | 333.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 787.1 | 179.6 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 793.6 | 180.5 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,330.0 | 1,210.0 | 4.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,900.0 | 2,700.0 | 4.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,600.0 | 4,900.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,590.0 | 360.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,650.0 | 4,900.0 | 4.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 5,100.0 | 4.43× faster |
| copysign | 1,024 elements | 2,809.5 | 634.0 | 4.43× faster |
| Arguments: take clip | 512 × 3, float64 | 6,040.0 | 1,360.0 | 4.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.0 | 5,000.0 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,300.0 | 4.46× faster |
| stack | 3 elements | 2,335.5 | 523.4 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 781.0 | 174.8 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,050.0 | 1,350.0 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,450.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 720.0 | 160.0 | 4.50× faster |
| round | 1,024 elements | 1,535.4 | 340.7 | 4.51× faster |
| integer positive | 1,024 elements, int64 | 883.8 | 195.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,250.0 | 4,900.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,800.0 | 835.0 | 4.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| expand dims | 1,024 elements | 1,547.0 | 339.5 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,750.0 | 1,700.0 | 4.56× faster |
| isposinf | 1,024 elements | 2,861.0 | 626.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 5,000.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,600.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,400.0 | 5,100.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,400.0 | 5,100.0 | 4.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 4,900.0 | 4.59× faster |
| broadcast to | 3 elements | 2,416.0 | 526.0 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,000.0 | 5,000.0 | 4.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,320.0 | 1,370.0 | 4.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,030.0 | 440.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,100.0 | 4.62× faster |
| around | 1,024 elements | 1,668.5 | 361.0 | 4.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,670.0 | 360.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,300.0 | 4,800.0 | 4.65× faster |
| vecdot | 3 elements | 830.0 | 178.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| full | 1,024 elements | 1,024.5 | 219.5 | 4.67× faster |
| searchsorted | 1,024 elements | 15,691.0 | 3,356.0 | 4.68× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,200.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 4,900.0 | 4.69× faster |
| broadcast shapes | 3 elements | 1,326.5 | 282.5 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,200.0 | 4,700.0 | 4.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,080.0 | 440.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,000.0 | 4,850.0 | 4.74× faster |
| interp | 3 elements | 1,013.0 | 213.5 | 4.74× faster |
| searchsorted | 3 elements | 1,015.5 | 214.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,400.0 | 4,500.0 | 4.76× faster |
| determinant | 32 × 32 | 10,750.0 | 2,257.7 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,400.0 | 4.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,550.0 | 4,500.0 | 4.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,690.0 | 770.0 | 4.79× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,550.0 | 4,700.0 | 4.80× faster |
| prod | 1,024 elements | 2,347.0 | 488.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,250.0 | 1,300.0 | 4.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 4,700.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,735.0 | 360.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,890.0 | 1,630.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 4,700.0 | 4.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,205.0 | 660.0 | 4.86× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,173.5 | 652.5 | 4.86× faster |
| nonzero | 1,024 elements | 4,632.0 | 951.5 | 4.87× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,785.0 | 2,010.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 800.0 | 4.88× faster |
| linalg.det | 32 × 32 | 10,971.0 | 2,250.0 | 4.88× faster |
| flatnonzero | 1,024 elements | 5,102.0 | 1,045.5 | 4.88× faster |
| full like | 1,024 elements | 1,411.5 | 289.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,450.0 | 4,350.0 | 4.93× faster |
| interp.unordered | 3 elements | 986.5 | 200.0 | 4.93× faster |
| integer operator.positive | 1,024 elements, int64 | 908.8 | 184.2 | 4.93× faster |
| Array method: mean | 1,024 elements | 2,599.5 | 526.0 | 4.94× faster |
| broadcast shapes | 1,024 elements | 1,393.0 | 281.5 | 4.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,050.0 | 4,450.0 | 4.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 1,250.0 | 4.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,820.0 | 770.0 | 4.96× faster |
| matmul | 3 elements | 934.8 | 187.8 | 4.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,620.0 | 5,545.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 4,300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: var correction | 512 × 3, float64 | 27,550.0 | 5,495.0 | 5.01× faster |
| where | 3 elements | 924.8 | 184.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 900.0 | 5.11× faster |
| hstack | 1,024 elements | 2,359.2 | 459.6 | 5.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 4,500.0 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 4,500.0 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 4,500.0 | 5.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,250.0 | 1,800.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,300.0 | 5.14× faster |
| Output reuse: var | 512 × 3, float64 | 29,235.0 | 5,680.0 | 5.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,840.0 | 5,600.0 | 5.15× faster |
| Output reuse: std | 512 × 3, float64 | 30,330.0 | 5,880.0 | 5.16× faster |
| Output reuse: radians | 512 × 3, float64 | 2,580.0 | 500.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,600.0 | 5,520.0 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| repeat | 3 elements | 1,009.0 | 194.0 | 5.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,700.0 | 5,320.0 | 5.21× faster |
| right shift | 1,024 elements | 2,000.6 | 383.9 | 5.21× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,310.0 | 1,785.0 | 5.22× faster |
| Arguments: std correction | 512 × 3, float64 | 28,400.0 | 5,440.0 | 5.22× faster |
| integer operator.true divide | 3 elements, int64 | 1,035.5 | 198.3 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,800.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,450.0 | 1,800.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,515.0 | 1,430.0 | 5.26× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,220.0 | 4,220.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,250.0 | 2,700.0 | 5.28× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 2,300.0 | 5.30× faster |
| Array protocol: repr | 1,024 int64 elements | 40,311.0 | 7,597.4 | 5.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,785.0 | 900.0 | 5.32× faster |
| hypot | 1,024 elements | 5,314.3 | 998.4 | 5.32× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,530.0 | 1,790.0 | 5.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,440.0 | 640.0 | 5.38× faster |
| Output reuse: stack | 512 × 3, float64 | 7,700.0 | 1,430.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,980.0 | 920.0 | 5.41× faster |
| Arguments: unique equal nan | 512 elements | 13,275.0 | 2,450.0 | 5.42× faster |
| fabs | 1,024 elements | 2,567.5 | 473.0 | 5.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,800.0 | 5.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,450.0 | 450.0 | 5.44× faster |
| argmax | 3 elements | 1,036.5 | 190.0 | 5.46× faster |
| Output reuse: mean | 512 × 3, float64 | 9,980.0 | 1,820.0 | 5.48× faster |
| operator.right shift | 1,024 elements | 2,028.0 | 369.8 | 5.48× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,895.0 | 706.5 | 5.51× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,700.0 | 5.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,700.0 | 5.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,870.0 | 520.0 | 5.52× faster |
| integer operator.matmul | 3 elements, int64 | 881.5 | 159.7 | 5.52× faster |
| indices | 32 × 32 | 3,889.0 | 703.0 | 5.53× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,050.0 | 1,450.0 | 5.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,780.0 | 860.0 | 5.56× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,300.0 | 5.57× faster |
| argmin | 3 elements | 1,067.5 | 191.0 | 5.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| random.randint | 1,024 elements | 11,882.5 | 2,101.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,750.0 | 5.67× faster |
| meshgrid | two 3-element vectors | 11,798.0 | 2,078.5 | 5.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 7,930.0 | 1,395.0 | 5.68× faster |
| radians | 1,024 elements | 2,037.9 | 358.4 | 5.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| array split | 1,024 elements | 6,617.5 | 1,153.5 | 5.74× faster |
| 2D vector cross product | pre-existing rows | 481.4 | 83.7 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| split | 1,024 elements | 7,282.5 | 1,258.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| left shift | 1,024 elements | 1,618.1 | 278.7 | 5.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,700.0 | 5.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 3,500.0 | 600.0 | 5.83× faster |
| sum | 1,024 elements | 1,739.5 | 298.2 | 5.83× faster |
| zeros like: dtype=bool | 8 elements | 1,320.0 | 225.0 | 5.87× faster |
| deg2rad | 1,024 elements | 2,079.2 | 353.0 | 5.89× faster |
| array split | 3 elements | 5,773.5 | 978.5 | 5.90× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,450.0 | 1,600.0 | 5.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,850.0 | 990.0 | 5.91× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,838.5 | 649.5 | 5.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,970.0 | 840.0 | 5.92× faster |
| interp | 1,024 elements | 8,013.5 | 1,352.0 | 5.93× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| take | 1,024 elements | 4,507.5 | 759.5 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,500.0 | 1,600.0 | 5.94× faster |
| argsort | 3 elements, non-monotonic | 1,310.0 | 220.0 | 5.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,735.0 | 960.0 | 5.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,000.0 | 1,500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,750.0 | 6.00× faster |
| split | 3 elements | 6,501.0 | 1,083.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 512 elements | 6,185.0 | 1,030.0 | 6.00× faster |
| array | 1,024 elements | 36,516.0 | 6,071.0 | 6.01× faster |
| Array method: any | 1,024 elements | 2,377.0 | 393.0 | 6.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,700.0 | 3,900.0 | 6.08× faster |
| zeros like: dtype=bool | 512 elements | 1,400.0 | 230.0 | 6.09× faster |
| Array method: sum | 3 elements | 683.1 | 111.8 | 6.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,490.0 | 1,060.0 | 6.12× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,430.0 | 2,030.0 | 6.12× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,380.0 | 1,205.0 | 6.12× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,280.0 | 535.0 | 6.13× faster |
| around | 3 elements | 1,126.0 | 183.5 | 6.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,420.0 | 230.0 | 6.17× faster |
| Output reuse: round | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,930.0 | 2,080.0 | 6.22× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,960.0 | 3,210.0 | 6.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,775.0 | 600.0 | 6.29× faster |
| Array method: all | 3 elements | 1,349.3 | 213.6 | 6.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,800.0 | 6.32× faster |
| Array method: mean | 3 elements | 2,215.0 | 349.5 | 6.34× faster |
| operator.left shift | 1,024 elements | 1,677.3 | 264.0 | 6.35× faster |
| operator.matmul | 3 elements | 873.0 | 137.0 | 6.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,550.0 | 400.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,030.0 | 4,240.0 | 6.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,880.0 | 450.0 | 6.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,900.0 | 1,700.0 | 6.41× faster |
| zeros like: dtype=int | 8 elements | 1,480.0 | 230.0 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 2,135.0 | 330.0 | 6.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,285.0 | 11,325.0 | 6.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,610.0 | 710.0 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,750.0 | 1,500.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,765.0 | 11,485.0 | 6.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 2,700.0 | 6.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 2,800.0 | 6.54× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,800.0 | 580.0 | 6.55× faster |
| ravel multi index | 1,024 elements | 6,110.0 | 932.5 | 6.55× faster |
| argwhere | 1,024 elements | 7,378.4 | 1,125.8 | 6.55× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,050.0 | 160.0 | 6.56× faster |
| zeros like: dtype=float | 512 elements | 1,580.0 | 240.0 | 6.58× faster |
| indices | 2 × 2 | 2,521.5 | 382.0 | 6.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,870.0 | 1,790.0 | 6.63× faster |
| Output reuse: amax | 8 × 3, float64 | 2,190.0 | 330.0 | 6.64× faster |
| Output reuse: prod | 512 × 3, float64 | 6,310.0 | 950.0 | 6.64× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,800.0 | 6.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 3,000.0 | 6.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,100.0 | 6.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 2,800.0 | 6.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,915.0 | 870.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,000.0 | 440.0 | 6.82× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,520.0 | 9,575.0 | 6.84× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,175.0 | 2,650.0 | 6.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,295.0 | 2,950.0 | 6.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| zeros like: dtype=float | 8 elements | 1,450.0 | 210.0 | 6.90× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,300.0 | 3,800.0 | 6.92× faster |
| ones like | 3 elements | 1,174.5 | 169.5 | 6.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,000.0 | 4,760.0 | 6.93× faster |
| ones | 1,024 elements | 1,303.8 | 187.6 | 6.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| zeros like: dtype=int | 512 elements | 1,820.0 | 260.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: unique options | 512 elements | 32,460.0 | 4,630.0 | 7.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,700.0 | 670.0 | 7.01× faster |
| inner | 3 elements | 924.5 | 131.0 | 7.06× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,061.5 | 1,566.0 | 7.06× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,510.0 | 9,840.0 | 7.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,405.0 | 340.0 | 7.07× faster |
| prod | 3 elements | 1,370.5 | 193.5 | 7.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,500.0 | 1,200.0 | 7.08× faster |
| ones like | 1,024 elements | 1,512.5 | 213.0 | 7.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,600.0 | 7.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,150.0 | 1,000.0 | 7.15× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,100.0 | 975.0 | 7.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,060.0 | 420.0 | 7.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,265.0 | 580.0 | 7.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,950.0 | 400.0 | 7.38× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,920.0 | 260.0 | 7.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,740.0 | 640.0 | 7.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,150.0 | 1,100.0 | 7.41× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,930.0 | 260.0 | 7.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,645.0 | 625.0 | 7.43× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,860.0 | 2,385.0 | 7.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,250.0 | 300.0 | 7.50× faster |
| round | 3 elements | 1,102.8 | 147.0 | 7.50× faster |
| sin | 1,024 elements | 4,278.8 | 569.1 | 7.52× faster |
| cos | 1,024 elements | 4,293.8 | 571.0 | 7.52× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 270.0 | 7.56× faster |
| mean | 1,024 elements | 2,946.0 | 389.0 | 7.57× faster |
| Output reuse: prod | 8 × 3, float64 | 1,900.0 | 250.0 | 7.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,980.0 | 260.0 | 7.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,800.0 | 890.0 | 7.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,290.0 | 810.0 | 7.77× faster |
| ones | 3 elements | 948.9 | 122.1 | 7.77× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,056.0 | 2,704.5 | 7.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,100.0 | 3,725.0 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,745.0 | 860.0 | 7.84× faster |
| zeros like | 1,024 elements | 1,421.1 | 180.9 | 7.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,200.0 | 7.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,150.0 | 400.0 | 7.88× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,427.5 | 3,222.5 | 7.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,900.0 | 1,000.0 | 7.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 312,720.0 | 39,375.0 | 7.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,300.0 | 8.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,770.0 | 220.0 | 8.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,600.0 | 1,800.0 | 8.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| repeat | 1,024 elements | 6,690.5 | 823.0 | 8.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,790.0 | 220.0 | 8.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,955.0 | 240.0 | 8.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,150.0 | 8.16× faster |
| Arguments: interp period | 8 elements | 10,775.0 | 1,320.0 | 8.16× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,270.0 | 400.0 | 8.18× faster |
| random.uniform | 3 elements | 1,913.0 | 234.0 | 8.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,330.0 | 650.0 | 8.20× faster |
| cumsum | 3 elements | 1,539.5 | 187.5 | 8.21× faster |
| ptp | 3 elements | 2,304.5 | 279.5 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 400.0 | 8.25× faster |
| unique: return index | 8 elements | 5,320.0 | 640.0 | 8.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| linspace | 1,024 elements | 6,254.0 | 736.5 | 8.49× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,790.0 | 210.0 | 8.52× faster |
| hstack | 3 elements | 1,678.3 | 196.2 | 8.55× faster |
| zeros like | 3 elements | 1,089.8 | 126.9 | 8.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,600.0 | 1,700.0 | 8.59× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,390.0 | 160.0 | 8.69× faster |
| Output reuse: all | 8 × 3, float64 | 2,090.0 | 240.0 | 8.71× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,570.0 | 2,820.0 | 8.71× faster |
| dot | 3 elements | 721.1 | 82.5 | 8.74× faster |
| clip | 3 elements | 2,132.2 | 242.7 | 8.79× faster |
| diagflat | 32 elements | 4,773.0 | 543.0 | 8.79× faster |
| 2D vector dot product | pre-existing rows | 704.5 | 80.1 | 8.80× faster |
| 3D vector dot product | pre-existing rows | 707.4 | 80.4 | 8.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| tile | 1,024 elements | 3,226.0 | 364.5 | 8.85× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,775.0 | 200.0 | 8.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,600.0 | 180.0 | 8.89× faster |
| outer | 3 elements | 2,134.5 | 237.5 | 8.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,335.0 | 590.0 | 9.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| any | 3 elements | 2,129.5 | 233.0 | 9.14× faster |
| isneginf | 3 elements | 1,473.0 | 161.0 | 9.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| interp.periodic | 3 elements | 11,286.5 | 1,229.0 | 9.18× faster |
| Output reuse: take | 8 × 3, float64 | 1,935.0 | 210.0 | 9.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 400.0 | 9.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 400.0 | 9.25× faster |
| var | 1,024 elements | 11,172.0 | 1,198.5 | 9.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| linspace: dtype=int64 | 8 samples | 6,465.0 | 690.0 | 9.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| amin | 3 elements | 1,339.2 | 142.6 | 9.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 500.0 | 9.40× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,310.0 | 560.0 | 9.48× faster |
| std | 1,024 elements | 12,071.5 | 1,272.0 | 9.49× faster |
| Output reuse: any | 8 × 3, float64 | 2,190.0 | 230.0 | 9.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,250.0 | 550.0 | 9.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| amax | 3 elements | 1,361.1 | 140.2 | 9.71× faster |
| diagflat | 3 elements | 4,234.5 | 436.0 | 9.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| linspace: dtype=float64 | 8 samples | 5,470.0 | 560.0 | 9.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 300.0 | 9.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,070.0 | 210.0 | 9.86× faster |
| cumprod | 3 elements | 1,450.5 | 146.9 | 9.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,475.0 | 450.0 | 9.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,300.0 | 230.0 | 10.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,420.0 | 640.0 | 10.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 24,195.0 | 2,380.0 | 10.17× faster |
| sum | 3 elements | 1,403.8 | 137.3 | 10.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 23,325.0 | 2,280.0 | 10.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 23,250.0 | 2,270.0 | 10.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,500.0 | 1,800.0 | 10.28× faster |
| nansum | 1,024 elements, finite/NaN | 9,491.0 | 922.5 | 10.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,800.0 | 2,700.0 | 10.30× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,800.0 | 2,700.0 | 10.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 300.0 | 10.33× faster |
| tan | 1,024 elements | 6,353.8 | 612.9 | 10.37× faster |
| Output reuse: take | 512 × 3, float64 | 6,300.0 | 600.0 | 10.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,805.0 | 5,295.0 | 10.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,780.0 | 450.0 | 10.62× faster |
| unique: axis=0, return counts | 512 × 2 | 232,045.0 | 21,825.0 | 10.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,975.0 | 5,250.0 | 10.66× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,710.0 | 440.0 | 10.70× faster |
| arccos | 1,024 elements | 6,658.5 | 618.1 | 10.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,350.0 | 1,600.0 | 10.84× faster |
| mean | 3 elements | 2,413.0 | 222.0 | 10.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,500.0 | 1,700.0 | 10.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,850.0 | 260.0 | 10.96× faster |
| linspace: dtype=bool | 8 samples | 5,920.0 | 540.0 | 10.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 1,200.0 | 11.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 1,200.0 | 11.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,200.0 | 1,200.0 | 11.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,700.0 | 11.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,480.0 | 5,555.0 | 11.07× faster |
| 3D vector squared length | pre-existing rows | 778.6 | 70.3 | 11.08× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,815.0 | 5,310.0 | 11.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 350.0 | 11.14× faster |
| Output reuse: all | 512 × 3, float64 | 9,720.0 | 870.0 | 11.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,200.0 | 11.25× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,820.0 | 250.0 | 11.28× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,175.0 | 280.0 | 11.34× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,820.0 | 160.0 | 11.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,155.0 | 5,200.0 | 11.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,970.0 | 5,270.0 | 11.38× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,200.0 | 280.0 | 11.43× faster |
| squared length | 3 elements | 815.2 | 71.3 | 11.43× faster |
| 2D vector squared length | pre-existing rows | 781.2 | 68.3 | 11.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,680.0 | 5,190.0 | 11.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,400.0 | 4,800.0 | 11.54× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,130.0 | 5,190.0 | 11.59× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,950.0 | 4,700.0 | 11.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 400.0 | 11.75× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,985.0 | 590.0 | 11.84× faster |
| isposinf | 3 elements | 1,948.5 | 164.0 | 11.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 23,900.0 | 2,000.0 | 11.95× faster |
| linspace: retstep=True | 8 samples | 5,030.0 | 420.0 | 11.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 400.0 | 12.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,550.0 | 2,200.0 | 12.07× faster |
| unique: axis=0, return index | 512 × 2 | 256,050.0 | 21,215.0 | 12.07× faster |
| linspace: endpoint=False | 8 samples | 4,640.0 | 380.0 | 12.21× faster |
| unravel index | 1,024 elements | 15,297.5 | 1,250.0 | 12.24× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,782.0 | 712.0 | 12.33× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 276,760.0 | 22,435.0 | 12.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 2,000.0 | 12.65× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,835.0 | 2,500.0 | 12.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,250.0 | 1,100.0 | 12.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| any | 1,024 elements | 3,035.0 | 233.0 | 13.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,610.0 | 270.0 | 13.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,850.0 | 1,100.0 | 13.50× faster |
| tile | 3 elements | 2,735.0 | 202.5 | 13.51× faster |
| all | 3 elements | 2,088.2 | 153.4 | 13.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,290.0 | 1,270.0 | 13.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 350.0 | 13.71× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,460.0 | 250.0 | 13.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,300.0 | 1,900.0 | 13.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,050.0 | 13.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,850.0 | 900.0 | 14.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 300.0 | 14.33× faster |
| random.seed | seed value | 1,436.5 | 100.0 | 14.37× faster |
| distance | 3 elements | 2,038.4 | 141.5 | 14.41× faster |
| linalg.norm | 3 elements | 1,357.1 | 94.1 | 14.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 14,450.0 | 1,000.0 | 14.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,900.0 | 1,790.0 | 14.47× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,900.0 | 200.0 | 14.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,235.0 | 4,080.0 | 14.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 900.0 | 14.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 350.0 | 14.57× faster |
| roll | 1,024 elements | 7,560.5 | 517.0 | 14.62× faster |
| 3D vector length (norm) | pre-existing rows | 1,355.1 | 91.9 | 14.75× faster |
| linalg.det | 3 × 3 | 2,856.0 | 193.0 | 14.80× faster |
| 2D vector distance | pre-existing rows | 2,002.2 | 135.2 | 14.81× faster |
| 2D vector length (norm) | pre-existing rows | 1,341.8 | 90.6 | 14.81× faster |
| 3D vector distance | pre-existing rows | 2,040.5 | 137.6 | 14.83× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,295.0 | 4,000.0 | 15.07× faster |
| squared distance | 3 elements | 1,326.7 | 88.0 | 15.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,290.0 | 3,990.0 | 15.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| argwhere | 3 elements | 2,379.7 | 155.9 | 15.26× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,690.0 | 3,895.0 | 15.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| 3D vector squared distance | pre-existing rows | 1,315.6 | 85.5 | 15.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D vector squared distance | pre-existing rows | 1,305.9 | 84.0 | 15.55× faster |
| determinant | 3 × 3 | 2,834.0 | 181.4 | 15.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 300.0 | 15.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 800.0 | 15.88× faster |
| random.randint | 3 elements | 4,631.0 | 290.0 | 15.97× faster |
| Output reuse: mean | 8 × 3, float64 | 4,385.0 | 270.0 | 16.24× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,970.0 | 240.0 | 16.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 800.0 | 16.62× faster |
| normalize | 3 elements | 2,213.3 | 129.6 | 17.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| in-place mod | 1,024 elements | 8,600.0 | 500.0 | 17.20× faster |
| nanmin | 3 elements, finite/NaN | 2,814.5 | 163.0 | 17.27× faster |
| 3D vector normalization | pre-existing rows | 2,241.6 | 129.5 | 17.31× faster |
| unique | 1,024 elements | 13,916.0 | 800.9 | 17.38× faster |
| Output reuse: var | 8 × 3, float64 | 10,440.0 | 600.0 | 17.40× faster |
| roll | 3 elements | 6,728.0 | 386.0 | 17.43× faster |
| nanmax | 3 elements, finite/NaN | 2,807.5 | 160.5 | 17.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| 2D vector normalization | pre-existing rows | 2,243.4 | 127.7 | 17.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,400.0 | 800.0 | 18.00× faster |
| unique: return counts | 8 elements | 10,095.0 | 540.0 | 18.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,500.0 | 600.0 | 19.17× faster |
| Output reuse: any | 512 × 3, float64 | 9,240.0 | 480.0 | 19.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,400.0 | 540.0 | 19.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,650.0 | 600.0 | 19.42× faster |
| Output reuse: std | 8 × 3, float64 | 10,880.0 | 560.0 | 19.43× faster |
| linspace | 3 elements | 4,974.1 | 252.6 | 19.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,780.0 | 695.0 | 19.83× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,350.0 | 2,850.0 | 20.12× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,360.0 | 265.0 | 20.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,150.0 | 600.0 | 20.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,305.0 | 210.0 | 20.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,075.0 | 3,610.0 | 20.52× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,140.0 | 785.0 | 20.56× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,400.0 | 600.0 | 20.67× faster |
| Arguments: unique equal nan | 8 elements | 9,295.0 | 440.0 | 21.12× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,255.0 | 2,570.0 | 21.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,225.0 | 880.0 | 21.85× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,350.0 | 600.0 | 22.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,725.0 | 2,480.0 | 22.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,600.0 | 600.0 | 22.67× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,705.0 | 3,310.0 | 22.87× faster |
| Arguments: var correction | 8 × 3, float64 | 10,530.0 | 460.0 | 22.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,505.0 | 2,510.0 | 22.91× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,190.0 | 3,540.0 | 22.94× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,345.0 | 450.0 | 22.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,140.0 | 3,560.0 | 23.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,600.0 | 500.0 | 23.20× faster |
| Arguments: unique options | 8 elements | 18,315.0 | 760.0 | 24.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,875.0 | 450.0 | 24.17× faster |
| Array protocol: contains | 3 int64 elements | 1,882.4 | 74.9 | 25.13× faster |
| nansum | 3 elements, finite/NaN | 4,025.0 | 156.0 | 25.80× faster |
| Arguments: std correction | 8 × 3, float64 | 11,015.0 | 420.0 | 26.23× faster |
| unique | 3 elements | 7,500.0 | 276.0 | 27.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,025.0 | 400.0 | 27.56× faster |
| isclose | 3 elements | 15,092.5 | 425.5 | 35.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,460.0 | 940.0 | 44.11× faster |
| std | 3 elements | 10,032.5 | 214.0 | 46.88× faster |
| unique: axis=0, return index | 8 × 2 | 33,335.0 | 660.0 | 50.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,850.0 | 920.0 | 55.27× faster |
| unique: axis=0, return counts | 8 × 2 | 39,065.0 | 680.0 | 57.45× faster |
| var | 3 elements | 9,714.5 | 166.0 | 58.52× faster |
| allclose | 3 elements | 16,958.5 | 261.5 | 64.85× faster |
| 3D vector cross product | pre-existing rows | 17,261.0 | 138.2 | 124.90× faster |
| cross | 3 elements | 17,386.0 | 139.2 | 124.90× faster |
| Array protocol: repr | 3 int64 elements | 23,059.0 | 107.9 | 213.71× faster |
| coplanar | 4 points | 21,952.0 | 88.5 | 248.05× faster |
| coplanar | 1,024 points | 1,374,724.5 | 2,054.5 | 669.13× faster |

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
