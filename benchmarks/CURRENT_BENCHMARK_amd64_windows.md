# nvarray full benchmark (amd64, windows)

**2026-12-16 14:29 Mountain Standard Time** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2006/2011**
Median nvarray vs NumPy: **3.52× faster** · Average nvarray vs NumPy: **5.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 99.0 | 1.08× slower |
| 2D repeat, axis 1 **NumPy wins** | 48 × 64, count 2 | 19,697.0 | 20,489.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 93.0 | 95.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.0 | 94.0 | 1.01× slower |
| asarray | 1,024 elements | 95.0 | 95.0 | same speed |
| Array method: tobytes | 1,024 elements | 254.5 | 252.8 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.0 | 52.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.2 | 52.6 | 1.01× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 58,688.5 | 57,185.0 | 1.03× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,410.0 | 25,970.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 101.3 | 95.9 | 1.06× faster |
| Output reuse: exp | 512 × 3, float64 | 7,945.0 | 7,510.0 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 27,575.0 | 26,040.0 | 1.06× faster |
| log1p | 1,024 elements | 7,929.0 | 7,429.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 7,875.0 | 7,340.0 | 1.07× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,290.0 | 9,525.0 | 1.08× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,965.0 | 18,450.0 | 1.08× faster |
| sinh | 1,024 elements | 8,825.5 | 8,150.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,485.0 | 11,500.0 | 1.09× faster |
| log2 | 1,024 elements | 10,105.0 | 9,256.5 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,670.0 | 12,460.0 | 1.10× faster |
| log10 | 1,024 elements | 6,451.0 | 5,876.5 | 1.10× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,940.0 | 9,040.0 | 1.10× faster |
| arcsinh | 1,024 elements | 20,775.0 | 18,879.5 | 1.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,500.0 | 8,620.0 | 1.10× faster |
| Array method: tolist | 3 elements | 137.4 | 124.3 | 1.11× faster |
| expm1 | 1,024 elements | 6,936.5 | 6,253.5 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,705.0 | 80,030.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 337.9 | 299.9 | 1.13× faster |
| log | 1,024 elements | 6,182.5 | 5,468.5 | 1.13× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 8,340.0 | 1.13× faster |
| arcsin | 1,024 elements | 7,332.5 | 6,443.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,372.5 | 15,232.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,582.0 | 66,916.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,595.1 | 2,256.9 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| sin out | 512 elements | 3,210.0 | 2,770.0 | 1.16× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,120.0 | 6,955.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,849.0 | 58,879.0 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,700.0 | 5,700.0 | 1.18× faster |
| exp | 1,024 elements | 6,184.5 | 5,244.5 | 1.18× faster |
| Output reuse: cos | 512 × 3, float64 | 4,615.0 | 3,875.0 | 1.19× faster |
| Output reuse: ceil | 512 × 3, float64 | 835.0 | 700.0 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 860.0 | 720.0 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,539.5 | 45,991.5 | 1.21× faster |
| Array method: transpose | 3 elements | 257.5 | 213.0 | 1.21× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,300.0 | 7,680.0 | 1.21× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 214.0 | 174.5 | 1.23× faster |
| arctan | 1,024 elements | 6,195.5 | 5,000.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 219.2 | 175.3 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,610.0 | 1,280.0 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 259.5 | 204.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,860.0 | 10,880.0 | 1.27× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,180.0 | 49,419.5 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,325.8 | 2,578.2 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,930.0 | 10,630.0 | 1.31× faster |
| iterable | 3 elements | 130.5 | 98.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.0 | 128.5 | 1.34× faster |
| Output reuse: sin | 512 × 3, float64 | 5,035.0 | 3,750.0 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 175.0 | 130.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 590.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| trunc | 1,024 elements | 1,099.5 | 797.0 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 630.0 | 1.38× faster |
| Array method: reshape | 3 elements | 219.7 | 156.0 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| float64 | scalar 3 | 133.5 | 89.5 | 1.49× faster |
| iterable | 1,024 elements | 131.5 | 88.0 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| add | 3 elements | 436.7 | 288.1 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| power | 3 elements | 493.4 | 321.4 | 1.54× faster |
| sqrt | 1,024 elements | 1,192.4 | 771.7 | 1.55× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| pow | 3 elements | 499.9 | 320.9 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,445.0 | 920.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,857.5 | 1,179.5 | 1.57× faster |
| sqrt out | 512 elements | 870.0 | 550.0 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 1,190.0 | 750.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Output reuse: signbit | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| multiply | 3 elements | 437.0 | 269.9 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 370.0 | 1.62× faster |
| floor | 1,024 elements | 734.1 | 452.6 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| negative | 1,024 elements | 705.4 | 433.2 | 1.63× faster |
| ceil | 1,024 elements | 754.5 | 458.8 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 2,970.0 | 1,800.0 | 1.65× faster |
| fmax | 1,024 elements | 874.0 | 529.5 | 1.65× faster |
| isfinite | 1,024 elements | 764.0 | 461.5 | 1.66× faster |
| Array method: ravel | 3 elements | 151.0 | 91.1 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Array method: ravel | 1,024 elements | 151.1 | 90.2 | 1.68× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,035.2 | 4,190.9 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| linalg.norm | 1,024 elements | 1,468.7 | 868.5 | 1.69× faster |
| subtract | 3 elements | 436.0 | 256.8 | 1.70× faster |
| mod | 3 elements | 475.1 | 279.0 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| minimum | 1,024 elements | 838.6 | 485.2 | 1.73× faster |
| abs | 1,024 elements | 749.6 | 432.2 | 1.73× faster |
| absolute | 1,024 elements | 750.5 | 432.5 | 1.74× faster |
| fmin.different | 1,024 elements | 843.5 | 484.5 | 1.74× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 580.0 | 1.74× faster |
| remainder | 3 elements | 486.1 | 279.1 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| fmin | 1,024 elements | 913.0 | 523.5 | 1.74× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,600.0 | 910.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,933.5 | 1,656.0 | 1.77× faster |
| Arguments: empty like shape | 8 × 3, float64 | 470.0 | 265.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,910.0 | 14,525.0 | 1.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,720.0 | 14,415.0 | 1.78× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,259.6 | 2,386.6 | 1.78× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| trunc | 3 elements | 432.0 | 240.5 | 1.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,240.0 | 690.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| true divide | 1,024 elements | 1,036.1 | 571.5 | 1.81× faster |
| divide | 1,024 elements | 1,035.4 | 570.7 | 1.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,860.0 | 14,800.0 | 1.81× faster |
| integer absolute | 1,024 elements, int64 | 1,063.8 | 585.8 | 1.82× faster |
| maximum | 1,024 elements | 880.6 | 482.6 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| logical and | 1,024 elements | 1,606.8 | 879.2 | 1.83× faster |
| fabs | 3 elements | 446.0 | 244.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 477.8 | 261.0 | 1.83× faster |
| ndim | 1,024 elements | 213.5 | 115.5 | 1.85× faster |
| integer abs | 1,024 elements, int64 | 1,084.8 | 586.8 | 1.85× faster |
| integer true divide | 1,024 elements, int64 | 2,707.2 | 1,463.4 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,711.5 | 1,464.8 | 1.85× faster |
| Output reuse: power | 8 × 3, float64 | 1,130.0 | 610.0 | 1.85× faster |
| floor divide | 3 elements | 475.4 | 256.6 | 1.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 480.1 | 259.1 | 1.85× faster |
| nvarray | 3 elements | 210.3 | 113.3 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| ndim | 3 elements | 214.0 | 115.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 479.2 | 257.1 | 1.86× faster |
| Array method: max | 1,024 elements | 905.5 | 485.5 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 3,809.4 | 2,040.1 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 380.0 | 1.87× faster |
| Output reuse: isfinite | 512 × 3, float64 | 710.0 | 380.0 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 481.9 | 257.4 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| empty like | 3 elements | 330.0 | 176.0 | 1.88× faster |
| interp.periodic | 1,024 elements | 50,849.0 | 27,058.5 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,445.0 | 765.0 | 1.89× faster |
| Output reuse: negative | 512 × 3, float64 | 795.0 | 420.0 | 1.89× faster |
| integer remainder | 1,024 elements, int64 | 8,067.2 | 4,247.2 | 1.90× faster |
| transpose | 1 × 3 | 510.0 | 267.0 | 1.91× faster |
| Array method: min | 1,024 elements | 902.6 | 472.3 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,783.5 | 1,453.3 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 8,100.8 | 4,225.6 | 1.92× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,230.0 | 640.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| normalize | 1,024 elements | 3,153.3 | 1,639.4 | 1.92× faster |
| empty | 3 elements | 208.5 | 108.3 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,720.0 | 1,410.0 | 1.93× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,083.0 | 561.1 | 1.93× faster |
| zeros | 3 elements | 211.0 | 109.1 | 1.93× faster |
| zeros | 1,024 elements | 362.6 | 187.2 | 1.94× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,189.6 | 4,215.8 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,460.0 | 750.0 | 1.95× faster |
| size | 3 elements | 259.0 | 133.0 | 1.95× faster |
| isscalar | 1,024 elements | 641.0 | 328.5 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,440.0 | 1,250.0 | 1.95× faster |
| equal | 1,024 elements | 731.6 | 373.8 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,700.0 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| greater | 1,024 elements | 737.9 | 375.7 | 1.96× faster |
| less | 1,024 elements | 736.1 | 373.6 | 1.97× faster |
| isscalar | 3 elements | 647.0 | 327.0 | 1.98× faster |
| signbit | 1,024 elements | 716.0 | 361.5 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 478.4 | 240.8 | 1.99× faster |
| right shift | 3 elements | 435.5 | 219.2 | 1.99× faster |
| arcsinh | 3 elements | 508.0 | 255.5 | 1.99× faster |
| mod | 1,024 elements | 14,968.5 | 7,497.1 | 2.00× faster |
| fromiter | 3 elements | 646.0 | 323.5 | 2.00× faster |
| remainder | 1,024 elements | 14,981.0 | 7,500.4 | 2.00× faster |
| greater equal | 1,024 elements | 745.4 | 373.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,700.0 | 8,800.0 | 2.01× faster |
| left shift | 3 elements | 433.1 | 214.7 | 2.02× faster |
| size | 1,024 elements | 268.5 | 133.0 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 482.0 | 238.1 | 2.02× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 410.0 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,900.0 | 2.03× faster |
| sinh | 3 elements | 455.0 | 224.5 | 2.03× faster |
| 2D tile | 48 × 64, reps (2, 3) | 10,264.0 | 5,046.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 5,931.6 | 2,906.5 | 2.04× faster |
| sin out | 8 elements | 480.0 | 235.0 | 2.04× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,115.0 | 11,290.0 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| integer add | 3 elements, int64 | 432.6 | 210.1 | 2.06× faster |
| argmax | 1,024 elements | 1,398.5 | 678.5 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,445.0 | 700.0 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 460.0 | 2.07× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| pow | 1,024 elements | 17,938.0 | 8,638.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,200.0 | 2,500.0 | 2.08× faster |
| not equal | 1,024 elements | 723.7 | 347.4 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| arcsin | 3 elements | 471.0 | 226.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| multiply | 1,024 elements | 818.8 | 392.0 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| logical xor | 3 elements | 438.1 | 209.3 | 2.09× faster |
| Output reuse: greater equal | 512 × 3, float64 | 880.0 | 420.0 | 2.10× faster |
| log1p | 3 elements | 474.0 | 226.0 | 2.10× faster |
| power | 1,024 elements | 17,915.0 | 8,538.1 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,700.0 | 8,900.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 1,030.0 | 490.0 | 2.10× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| nvarray | 1,024 elements | 354.7 | 168.6 | 2.10× faster |
| less equal | 1,024 elements | 732.6 | 347.7 | 2.11× faster |
| expm1 | 3 elements | 471.0 | 223.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| integer multiply | 3 elements, int64 | 433.1 | 204.4 | 2.12× faster |
| integer minimum | 1,024 elements, int64 | 805.0 | 379.7 | 2.12× faster |
| arctan2 | 1,024 elements | 13,918.0 | 6,559.6 | 2.12× faster |
| Array method: astype | 1,024 elements | 1,058.5 | 498.2 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: fromiter count | 8 Python integers | 810.0 | 380.0 | 2.13× faster |
| array | 3 elements | 397.2 | 185.9 | 2.14× faster |
| arctan | 3 elements | 402.0 | 188.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| log10 | 3 elements | 468.5 | 218.5 | 2.14× faster |
| log2 | 3 elements | 479.0 | 223.0 | 2.15× faster |
| subtract | 1,024 elements | 836.9 | 389.6 | 2.15× faster |
| exp | 3 elements | 466.0 | 216.5 | 2.15× faster |
| square | 3 elements | 437.0 | 203.0 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 801.4 | 371.9 | 2.15× faster |
| frombuffer.writable | 3 elements | 275.0 | 127.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,100.0 | 2.16× faster |
| matmul | 1,024 elements | 1,039.0 | 480.7 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| logical or | 3 elements | 444.2 | 205.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,950.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,800.0 | 8,200.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,550.0 | 9,000.0 | 2.17× faster |
| bitwise xor | 3 elements | 433.6 | 199.1 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 453.3 | 207.7 | 2.18× faster |
| empty | 1,024 elements | 256.4 | 117.4 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,945.0 | 890.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 420.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,750.0 | 4,450.0 | 2.19× faster |
| frombuffer.writable | 1,024 elements | 277.5 | 126.5 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,700.0 | 11,700.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,550.0 | 8,900.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.0 | 11,400.0 | 2.20× faster |
| radians | 3 elements | 398.3 | 180.9 | 2.20× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,040.0 | 470.0 | 2.21× faster |
| bitwise and | 3 elements | 433.0 | 195.6 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,740.0 | 2,590.0 | 2.22× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,070.0 | 1,380.0 | 2.22× faster |
| integer less | 1,024 elements, int64 | 788.5 | 354.3 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,800.0 | 4,400.0 | 2.23× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 790.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| integer greater | 1,024 elements, int64 | 789.7 | 353.6 | 2.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,900.0 | 8,000.0 | 2.24× faster |
| nanmin | 1,024 elements, finite/NaN | 3,219.0 | 1,438.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,400.0 | 8,200.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 11,700.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 11,700.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,900.0 | 8,400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer greater equal | 1,024 elements, int64 | 808.1 | 357.0 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| integer subtract | 3 elements, int64 | 437.4 | 193.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 4,500.0 | 2.27× faster |
| arctan2 | 3 elements | 474.2 | 209.2 | 2.27× faster |
| isinf | 1,024 elements | 763.0 | 336.5 | 2.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| deg2rad | 3 elements | 409.6 | 180.3 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| logical and | 3 elements | 443.2 | 195.0 | 2.27× faster |
| where(condition): 2d | 512 × 2 | 6,605.0 | 2,900.0 | 2.28× faster |
| integer less equal | 1,024 elements, int64 | 816.3 | 358.4 | 2.28× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,288.0 | 565.5 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.0 | 11,400.0 | 2.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,270.0 | 2,310.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,600.0 | 11,200.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| rad2deg | 3 elements | 407.4 | 178.2 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 2,900.0 | 2.29× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| bitwise or | 3 elements | 447.8 | 194.8 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 4,300.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 471.6 | 204.8 | 2.30× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 360.0 | 2.31× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 40,475.0 | 17,553.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| less | 3 elements | 449.8 | 194.9 | 2.31× faster |
| degrees | 3 elements | 407.7 | 176.4 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| where(condition): 1d | 8 elements | 440.0 | 190.0 | 2.32× faster |
| integer power | 3 elements, int64 | 431.8 | 186.2 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,750.0 | 11,100.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 432.6 | 186.2 | 2.32× faster |
| floor divide | 1,024 elements | 15,058.5 | 6,475.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| dot | 1,024 elements | 852.7 | 365.3 | 2.33× faster |
| integer mod | 3 elements, int64 | 449.2 | 192.3 | 2.34× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,730.0 | 740.0 | 2.34× faster |
| Array method: copy | 3 elements | 285.1 | 121.9 | 2.34× faster |
| moveaxis | 1 × 3 | 3,058.0 | 1,305.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,750.0 | 1,600.0 | 2.34× faster |
| integer remainder | 3 elements, int64 | 449.8 | 191.2 | 2.35× faster |
| cumprod | 1,024 elements | 5,103.9 | 2,168.9 | 2.35× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,130.0 | 480.0 | 2.35× faster |
| operator.matmul | 1,024 elements | 1,109.5 | 471.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,250.0 | 3,500.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,700.0 | 10,900.0 | 2.36× faster |
| integer negative | 1,024 elements, int64 | 720.6 | 305.5 | 2.36× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 220.0 | 2.36× faster |
| column stack | 1,024 elements | 3,515.5 | 1,485.0 | 2.37× faster |
| Array method: flatten | 3 elements | 289.3 | 122.2 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,184.4 | 921.2 | 2.37× faster |
| signbit | 3 elements | 442.5 | 186.5 | 2.37× faster |
| Output reuse: amax | 512 × 3, float64 | 16,420.0 | 6,915.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,189.3 | 921.2 | 2.38× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,430.0 | 600.0 | 2.38× faster |
| float64 | scalar 1,024 | 217.5 | 91.0 | 2.39× faster |
| integer less equal | 3 elements, int64 | 435.9 | 182.1 | 2.39× faster |
| copysign | 3 elements | 440.5 | 184.0 | 2.39× faster |
| Output reuse: less | 512 × 3, float64 | 910.0 | 380.0 | 2.39× faster |
| integer equal | 3 elements, int64 | 435.3 | 181.5 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 477.6 | 198.9 | 2.40× faster |
| hypot | 3 elements | 441.6 | 183.8 | 2.40× faster |
| integer greater | 3 elements, int64 | 437.2 | 181.8 | 2.40× faster |
| 2D vector component-wise division | pre-existing rows | 471.6 | 195.6 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer not equal | 3 elements, int64 | 437.6 | 181.2 | 2.42× faster |
| integer greater equal | 3 elements, int64 | 435.4 | 180.2 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| frombuffer | 1,024 elements | 300.5 | 123.5 | 2.43× faster |
| around.decimals | 3 elements | 2,603.0 | 1,068.0 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| ceil | 3 elements | 410.1 | 168.2 | 2.44× faster |
| nanmax | 1,024 elements, finite/NaN | 3,411.5 | 1,399.0 | 2.44× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 205.0 | 2.44× faster |
| equal | 3 elements | 450.3 | 184.5 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,700.0 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| floor | 3 elements | 407.3 | 166.7 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| integer less | 3 elements, int64 | 441.3 | 180.2 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,800.0 | 4,800.0 | 2.46× faster |
| Array method: astype | 3 elements | 388.0 | 157.8 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 370.0 | 2.46× faster |
| operator.divmod | 3 elements | 1,161.3 | 472.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| not equal | 3 elements | 451.0 | 183.2 | 2.46× faster |
| flatnonzero | 3 elements | 1,154.0 | 468.5 | 2.46× faster |
| logical or | 1,024 elements | 1,563.9 | 634.9 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,800.0 | 730.0 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 750.0 | 2.47× faster |
| where(condition): 2d | 8 × 2 | 765.0 | 310.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 380.0 | 2.47× faster |
| greater | 3 elements | 451.2 | 182.1 | 2.48× faster |
| less equal | 3 elements | 456.6 | 183.9 | 2.48× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| integer equal | 1,024 elements, int64 | 757.3 | 304.6 | 2.49× faster |
| operator.left shift | 3 elements | 487.2 | 195.5 | 2.49× faster |
| rint | 1,024 elements | 794.5 | 318.5 | 2.49× faster |
| integer divmod | 3 elements, int64 | 1,096.0 | 438.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,500.0 | 7,000.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| Arguments: searchsorted right | 512 elements | 1,100.0 | 440.0 | 2.50× faster |
| operator.right shift | 3 elements | 482.3 | 192.8 | 2.50× faster |
| greater equal | 3 elements | 450.7 | 180.1 | 2.50× faster |
| inner | 1,024 elements | 1,033.5 | 412.0 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| round.decimals | 3 elements | 2,790.5 | 1,110.0 | 2.51× faster |
| array equiv | 1,024 elements | 2,783.0 | 1,106.5 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,700.0 | 2.52× faster |
| concatenate | 1,024 elements | 1,308.0 | 519.0 | 2.52× faster |
| integer not equal | 1,024 elements, int64 | 781.6 | 309.8 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 10,850.0 | 4,300.0 | 2.52× faster |
| integer operator.less | 1,024 elements, int64 | 848.2 | 336.0 | 2.52× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 170.0 | 2.53× faster |
| copy | 3 elements | 532.5 | 210.5 | 2.53× faster |
| integer operator.negative | 1,024 elements, int64 | 719.8 | 284.2 | 2.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,750.0 | 1,480.0 | 2.53× faster |
| integer operator.power | 1,024 elements, int64 | 2,280.6 | 899.7 | 2.53× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 540.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,850.0 | 2.54× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 370.0 | 2.54× faster |
| integer operator.add | 3 elements, int64 | 482.1 | 189.5 | 2.54× faster |
| frombuffer | 3 elements | 301.5 | 118.5 | 2.54× faster |
| fmin | 3 elements | 468.5 | 184.0 | 2.55× faster |
| reshape | 1,024 elements | 736.0 | 289.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 2,100.0 | 2.55× faster |
| arccos | 3 elements | 398.8 | 156.4 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| isfinite | 3 elements | 443.5 | 173.0 | 2.56× faster |
| integer operator.greater equal | 1,024 elements, int64 | 867.0 | 338.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,700.0 | 3,000.0 | 2.57× faster |
| Output reuse: sign | 512 × 3, float64 | 1,490.0 | 580.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 7,200.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 7,900.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,210.0 | 1,240.0 | 2.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,350.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,150.0 | 9,700.0 | 2.59× faster |
| interp.unordered | 1,024 elements | 38,058.0 | 14,674.0 | 2.59× faster |
| logical not | 1,024 elements | 1,218.3 | 469.6 | 2.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 433.0 | 166.5 | 2.60× faster |
| isinf | 3 elements | 446.5 | 171.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.0 | 10,100.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,100.0 | 8,100.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,150.0 | 9,650.0 | 2.61× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,070.0 | 410.0 | 2.61× faster |
| isnan | 3 elements | 455.5 | 174.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| rint | 3 elements | 451.0 | 172.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| fmax | 3 elements | 471.5 | 179.5 | 2.63× faster |
| ptp | 1,024 elements | 3,599.0 | 1,370.0 | 2.63× faster |
| integer maximum | 3 elements, int64 | 437.7 | 166.5 | 2.63× faster |
| integer operator.less equal | 1,024 elements, int64 | 888.2 | 337.6 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| shape | 1,024 elements | 238.5 | 90.5 | 2.64× faster |
| operator.floordiv | 3 elements | 507.8 | 192.5 | 2.64× faster |
| logical xor | 1,024 elements | 2,134.0 | 808.7 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 10,000.0 | 2.64× faster |
| integer operator.greater | 1,024 elements, int64 | 886.8 | 335.3 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,500.0 | 10,000.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| concatenate | 3 elements | 804.0 | 302.5 | 2.66× faster |
| minimum | 3 elements | 453.0 | 170.3 | 2.66× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,710.0 | 1,770.0 | 2.66× faster |
| maximum | 3 elements | 452.0 | 169.8 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,700.0 | 7,400.0 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| tan | 3 elements | 410.5 | 153.9 | 2.67× faster |
| atleast 1d | 1,024 elements | 303.0 | 113.5 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,750.0 | 4,400.0 | 2.67× faster |
| shape | 3 elements | 238.0 | 89.0 | 2.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,360.0 | 880.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,342.5 | 1,244.5 | 2.69× faster |
| operator.xor | 3 elements | 486.5 | 181.1 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| reshape | 3 elements | 737.5 | 274.0 | 2.69× faster |
| integer operator.bitwise and | 3 elements, int64 | 483.9 | 179.7 | 2.69× faster |
| result type | 1,024 elements | 218.4 | 81.1 | 2.69× faster |
| result type | 3 elements | 218.8 | 81.2 | 2.69× faster |
| integer negative | 3 elements, int64 | 403.2 | 149.6 | 2.70× faster |
| nonzero | 3 elements | 600.0 | 222.5 | 2.70× faster |
| squared length | 1,024 elements | 936.3 | 347.2 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,800.0 | 6,600.0 | 2.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 455.8 | 168.9 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,250.0 | 7,500.0 | 2.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 6,700.0 | 2.70× faster |
| atleast 1d | 3 elements | 304.0 | 112.5 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,700.0 | 9,500.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,800.0 | 9,900.0 | 2.71× faster |
| cos | 3 elements | 407.7 | 150.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| integer operator.subtract | 3 elements, int64 | 486.1 | 178.3 | 2.73× faster |
| bitwise invert | 3 elements | 401.5 | 147.2 | 2.73× faster |
| bitwise not | 3 elements | 400.0 | 146.6 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,650.0 | 9,400.0 | 2.73× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| invert | 3 elements | 402.1 | 147.2 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| Arguments: interp period | 512 elements | 21,320.0 | 7,790.0 | 2.74× faster |
| integer subtract | 1,024 elements, int64 | 1,048.1 | 382.8 | 2.74× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,750.0 | 2.74× faster |
| integer operator.bitwise or | 3 elements, int64 | 495.8 | 180.7 | 2.74× faster |
| linspace: dtype=float64 | 512 samples | 6,430.0 | 2,340.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,850.0 | 2.76× faster |
| sign | 3 elements | 417.2 | 151.3 | 2.76× faster |
| sin | 3 elements | 413.4 | 149.7 | 2.76× faster |
| integer minimum | 3 elements, int64 | 442.2 | 160.0 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| atleast 2d | 1,024 elements | 561.0 | 202.5 | 2.77× faster |
| atleast 2d | 3 elements | 556.5 | 200.5 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: fmax | 8 × 3, float64 | 695.0 | 250.0 | 2.78× faster |
| isnan | 1,024 elements | 737.5 | 265.0 | 2.78× faster |
| Array method: copy | 1,024 elements | 534.1 | 191.5 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| unravel index | 3 elements | 918.0 | 329.0 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 494.7 | 176.9 | 2.80× faster |
| Array protocol: contains | 1,024 int64 elements | 2,246.4 | 802.7 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| integer operator.power | 3 elements, int64 | 474.3 | 169.3 | 2.80× faster |
| diagonal | 32 × 32 | 701.5 | 250.0 | 2.81× faster |
| squared distance | 1,024 elements | 1,947.9 | 693.8 | 2.81× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,310.0 | 820.0 | 2.82× faster |
| bincount | 3 elements | 470.5 | 167.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.0 | 2,000.0 | 2.83× faster |
| count nonzero | 3 elements | 318.0 | 112.5 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,730.0 | 610.0 | 2.84× faster |
| integer absolute | 3 elements, int64 | 395.4 | 139.3 | 2.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,725.0 | 960.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer abs | 3 elements, int64 | 395.7 | 139.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,650.0 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 230.0 | 2.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 838.2 | 291.9 | 2.87× faster |
| integer positive | 3 elements, int64 | 403.2 | 140.3 | 2.87× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,414.0 | 491.4 | 2.88× faster |
| positive | 3 elements | 405.3 | 140.7 | 2.88× faster |
| linspace: retstep=True | 512 samples | 5,730.0 | 1,985.0 | 2.89× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,900.0 | 2.89× faster |
| arange | 3 elements | 446.9 | 154.3 | 2.90× faster |
| squeeze | 1 × 16 × 64 | 408.5 | 141.0 | 2.90× faster |
| Array method: flatten | 1,024 elements | 547.4 | 188.9 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.equal | 1,024 elements, int64 | 836.8 | 288.5 | 2.90× faster |
| log | 3 elements | 648.5 | 223.0 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| square | 1,024 elements | 849.5 | 292.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| add | 1,024 elements | 808.9 | 275.7 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 1,900.0 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 483.9 | 163.5 | 2.96× faster |
| divide | 3 elements | 426.3 | 143.9 | 2.96× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,330.0 | 1,460.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.0 | 1,500.0 | 2.97× faster |
| integer operator.greater | 3 elements, int64 | 482.7 | 162.7 | 2.97× faster |
| integer operator.equal | 3 elements, int64 | 485.2 | 162.9 | 2.98× faster |
| empty like | 1,024 elements | 503.5 | 169.0 | 2.98× faster |
| true divide | 3 elements | 436.6 | 146.3 | 2.98× faster |
| integer operator.greater equal | 3 elements, int64 | 487.0 | 162.9 | 2.99× faster |
| integer operator.less | 3 elements, int64 | 481.8 | 161.1 | 2.99× faster |
| linspace: dtype=bool | 512 samples | 7,420.0 | 2,480.0 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| diagonal | 1 × 3 | 739.5 | 245.5 | 3.01× faster |
| integer operator.less equal | 3 elements, int64 | 484.6 | 160.5 | 3.02× faster |
| random.rand | 1,024 elements | 7,302.5 | 2,417.5 | 3.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,630.0 | 870.0 | 3.02× faster |
| linspace: dtype=int64 | 512 samples | 7,995.0 | 2,640.0 | 3.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,000.0 | 990.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,550.0 | 3.03× faster |
| bitwise or | 1,024 elements | 1,080.4 | 355.3 | 3.04× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,650.0 | 1,200.0 | 3.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,590.0 | 2,160.0 | 3.05× faster |
| 3D vector absolute value | pre-existing rows | 411.9 | 134.9 | 3.05× faster |
| absolute | 3 elements | 412.1 | 134.9 | 3.05× faster |
| bitwise and | 1,024 elements | 1,080.6 | 353.4 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,700.0 | 3.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,460.0 | 1,130.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,450.0 | 800.0 | 3.06× faster |
| argmin | 1,024 elements | 1,418.5 | 462.5 | 3.07× faster |
| bitwise xor | 1,024 elements | 1,087.9 | 354.5 | 3.07× faster |
| negative | 3 elements | 417.4 | 135.8 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 670.0 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,300.0 | 3.08× faster |
| flip | 3 elements | 438.5 | 142.5 | 3.08× faster |
| 2D vector absolute value | pre-existing rows | 412.9 | 134.1 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| in-place right shift | 1,024 elements | 1,850.0 | 600.0 | 3.08× faster |
| abs | 3 elements | 416.5 | 134.9 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,490.0 | 480.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,460.0 | 470.0 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,925.0 | 1,260.0 | 3.12× faster |
| fmin.different | 3 elements | 427.0 | 137.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 400.0 | 3.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 400.0 | 3.12× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,700.0 | 3,100.0 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,900.0 | 3.13× faster |
| Array method: prod | 3 elements | 724.0 | 231.0 | 3.13× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,450.0 | 1,100.0 | 3.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| array equal | 1,024 elements | 2,291.0 | 730.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| sqrt | 3 elements | 409.7 | 130.2 | 3.15× faster |
| operator.divmod | 1,024 elements | 9,160.5 | 2,909.4 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 780.0 | 3.15× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,025.0 | 325.0 | 3.15× faster |
| array equal | 3 elements | 1,665.5 | 527.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| where | 1,024 elements | 2,216.8 | 700.4 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| integer divmod | 1,024 elements, int64 | 9,058.5 | 2,860.1 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| logical not | 3 elements | 404.7 | 127.3 | 3.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| vstack | 1,024 elements | 3,108.5 | 972.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 1,024 | 278.5 | 87.0 | 3.20× faster |
| unique: return counts | 512 elements | 13,285.0 | 4,150.0 | 3.20× faster |
| trace | 32 × 32 | 1,292.5 | 403.0 | 3.21× faster |
| Output reuse: clip | 8 × 3, float64 | 2,150.0 | 670.0 | 3.21× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,440.0 | 760.0 | 3.21× faster |
| flip | 1,024 elements | 459.5 | 143.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,050.0 | 3,750.0 | 3.21× faster |
| integer operator.invert | 3 elements, int64 | 422.7 | 131.4 | 3.22× faster |
| fliplr | 1,024 elements | 407.0 | 126.5 | 3.22× faster |
| bool | scalar 3 | 272.0 | 84.5 | 3.22× faster |
| round.decimals | 1,024 elements | 4,109.5 | 1,276.0 | 3.22× faster |
| squeeze | 1 × 3 | 385.0 | 119.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,550.0 | 1,100.0 | 3.23× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,280.0 | 395.0 | 3.24× faster |
| around.decimals | 1,024 elements | 4,081.0 | 1,259.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 1,600.0 | 3.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,115.0 | 650.0 | 3.25× faster |
| copy | 1,024 elements | 911.0 | 279.5 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 1,000.0 | 305.5 | 3.27× faster |
| integer operator.negative | 3 elements, int64 | 433.4 | 132.4 | 3.27× faster |
| Array method: all | 1,024 elements | 2,548.0 | 776.6 | 3.28× faster |
| sign | 1,024 elements | 1,560.8 | 475.5 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,050.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,250.0 | 1,900.0 | 3.29× faster |
| linspace: endpoint=False | 512 samples | 5,100.0 | 1,550.0 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| Arguments: index range | 512 × 3, float64 | 30,265.0 | 9,170.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| divmod | 1,024 elements | 14,600.5 | 4,393.4 | 3.32× faster |
| array equiv | 3 elements | 2,169.5 | 651.5 | 3.33× faster |
| arange | 1,024 elements | 793.3 | 238.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 450.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,350.0 | 1,300.0 | 3.35× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,440.0 | 430.0 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 4,150.0 | 3.35× faster |
| operator.xor | 1,024 elements | 1,129.5 | 337.2 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 2,000.0 | 3.35× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,226.3 | 364.7 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,100.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| Array method: min | 3 elements | 691.1 | 204.6 | 3.38× faster |
| vstack | 3 elements | 2,383.5 | 705.0 | 3.38× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,760.0 | 815.0 | 3.39× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,600.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| frombuffer.offset | 3 elements | 600.5 | 176.0 | 3.41× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,570.0 | 460.0 | 3.41× faster |
| integer multiply | 1,024 elements, int64 | 1,101.3 | 322.6 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,230.0 | 360.0 | 3.42× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,128.3 | 329.9 | 3.42× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,132.9 | 331.2 | 3.42× faster |
| vecdot | 1,024 elements | 998.0 | 291.5 | 3.42× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| Arguments: fromiter count | 512 Python integers | 9,160.0 | 2,670.0 | 3.43× faster |
| frombuffer.offset | 1,024 elements | 600.5 | 175.0 | 3.43× faster |
| column stack | 3 elements | 2,225.5 | 648.5 | 3.43× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,340.0 | 390.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.5 | 105.5 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,924.0 | 556.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,700.0 | 3.46× faster |
| integer operator.positive | 3 elements, int64 | 426.9 | 123.3 | 3.46× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,350.0 | 2,120.0 | 3.47× faster |
| count nonzero | 1,024 elements | 1,025.0 | 295.0 | 3.47× faster |
| integer floor divide | 1,024 elements, int64 | 7,947.2 | 2,286.8 | 3.48× faster |
| fromiter | 1,024 elements | 18,089.5 | 5,205.0 | 3.48× faster |
| rollaxis | 1 × 3 | 751.0 | 216.0 | 3.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,020.0 | 580.0 | 3.48× faster |
| Array method: max | 3 elements | 708.1 | 203.1 | 3.49× faster |
| random.uniform | 1,024 elements | 9,301.0 | 2,667.0 | 3.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,090.0 | 885.0 | 3.49× faster |
| 2D vector unary plus | pre-existing rows | 430.6 | 123.3 | 3.49× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| Array method: sum | 1,024 elements | 979.2 | 279.4 | 3.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 205.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,700.0 | 3.51× faster |
| eye | 32 × 32 | 1,689.0 | 480.5 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,014.6 | 288.5 | 3.52× faster |
| diff | 3 elements | 2,168.5 | 615.5 | 3.52× faster |
| 3D vector unary plus | pre-existing rows | 434.8 | 123.3 | 3.53× faster |
| integer operator.absolute | 3 elements, int64 | 440.6 | 124.8 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| Output reuse: amin | 512 × 3, float64 | 23,720.0 | 6,685.0 | 3.55× faster |
| bincount | 1,024 elements | 1,685.5 | 475.0 | 3.55× faster |
| Output reuse: sum | 512 × 3, float64 | 7,240.0 | 2,040.0 | 3.55× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| operator.floordiv | 1,024 elements | 8,083.1 | 2,271.7 | 3.56× faster |
| diag | 32 elements | 1,802.0 | 506.0 | 3.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,900.0 | 3.56× faster |
| Arguments: index range | 8 × 3, float64 | 2,460.0 | 690.0 | 3.57× faster |
| fliplr | 3 elements | 408.5 | 114.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,500.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,650.0 | 740.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,550.0 | 3,500.0 | 3.59× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,804.0 | 9,146.9 | 3.59× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,500.0 | 4,600.0 | 3.59× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,830.0 | 510.0 | 3.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,455.0 | 2,070.0 | 3.60× faster |
| isneginf | 1,024 elements | 2,425.0 | 673.0 | 3.60× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.0 | 280.0 | 3.61× faster |
| Output reuse: invert | 512 × 3, int64 | 1,300.0 | 360.0 | 3.61× faster |
| diag | 3 elements | 1,435.5 | 397.5 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 490.0 | 3.61× faster |
| integer add | 1,024 elements, int64 | 1,143.9 | 316.3 | 3.62× faster |
| divmod | 3 elements | 1,184.7 | 327.4 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 967.8 | 267.3 | 3.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,550.0 | 980.0 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| isclose | 1,024 elements | 21,756.0 | 5,955.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 1,300.0 | 3.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,515.0 | 960.0 | 3.66× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,500.0 | 4,500.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,500.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,052.0 | 286.6 | 3.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| int64 | scalar 1,024 | 309.5 | 84.0 | 3.68× faster |
| take | 3 elements | 986.0 | 267.5 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,023.1 | 277.4 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,016.3 | 275.4 | 3.69× faster |
| distance | 1,024 elements | 2,767.8 | 749.9 | 3.69× faster |
| intp | scalar 3 | 308.5 | 83.5 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 3,950.0 | 3.70× faster |
| bitwise invert | 1,024 elements | 1,051.1 | 283.9 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,012.6 | 273.5 | 3.70× faster |
| cumsum | 1,024 elements | 4,411.0 | 1,191.0 | 3.70× faster |
| intp | scalar 1,024 | 307.5 | 83.0 | 3.70× faster |
| invert | 1,024 elements | 1,059.3 | 285.8 | 3.71× faster |
| bitwise not | 1,024 elements | 1,055.8 | 284.7 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,051.6 | 283.5 | 3.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 980.3 | 263.6 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,000.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,015.9 | 272.7 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,022.7 | 274.2 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 1,500.0 | 3.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,136.6 | 304.4 | 3.73× faster |
| Array protocol: iter | 1,024 int64 elements | 33,306.0 | 8,917.8 | 3.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,021.2 | 272.4 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| int64 | scalar 3 | 307.5 | 82.0 | 3.75× faster |
| Arguments: searchsorted right | 8 elements | 1,070.0 | 285.0 | 3.75× faster |
| ix  | 1,024 elements | 2,244.3 | 596.9 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,200.0 | 3,500.0 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,055.8 | 279.7 | 3.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,000.0 | 3.77× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 4,000.0 | 3.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,018.9 | 269.6 | 3.78× faster |
| Array method: any | 3 elements | 1,428.0 | 377.0 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 3,300.0 | 3.79× faster |
| 3D vector negation | pre-existing rows | 448.0 | 118.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 3,550.0 | 3.80× faster |
| stack | 1,024 elements | 3,215.7 | 845.6 | 3.80× faster |
| amax | 1,024 elements | 1,617.6 | 425.2 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,058.3 | 277.9 | 3.81× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,020.0 | 530.0 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,600.0 | 3.81× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,050.0 | 275.4 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,900.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,067.9 | 279.1 | 3.83× faster |
| 2D vector negation | pre-existing rows | 451.0 | 117.7 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,100.0 | 3.84× faster |
| Arguments: take clip | 8 × 3, float64 | 1,190.0 | 310.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,600.0 | 2,500.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,200.0 | 3.84× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,230.0 | 320.0 | 3.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,195.0 | 3,420.0 | 3.86× faster |
| random.rand | 3 elements | 714.0 | 185.0 | 3.86× faster |
| ix  | 3 elements | 2,223.2 | 575.4 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: stack | 8 × 3, float64 | 2,560.0 | 660.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| allclose | 1,024 elements | 24,356.5 | 6,243.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,100.0 | 3,100.0 | 3.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,240.0 | 830.0 | 3.90× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,230.0 | 315.0 | 3.90× faster |
| rollaxis | 16 × 64 | 759.0 | 194.0 | 3.91× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,680.0 | 685.0 | 3.91× faster |
| broadcast arrays | 1,024 elements | 1,372.0 | 350.5 | 3.91× faster |
| trace | 1 × 3 | 1,245.0 | 318.0 | 3.92× faster |
| broadcast arrays | 3 elements | 1,336.5 | 341.0 | 3.92× faster |
| amin | 1,024 elements | 1,607.7 | 409.4 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,800.0 | 3,000.0 | 3.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 1,650.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,400.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| diff | 1,024 elements | 3,013.5 | 763.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,900.0 | 2,000.0 | 3.95× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,390.0 | 350.0 | 3.97× faster |
| clip | 1,024 elements | 2,941.0 | 739.9 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,950.0 | 2,000.0 | 3.98× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 5,200.0 | 3.98× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 5,200.0 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 786.2 | 197.2 | 3.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 5,400.0 | 4.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,170.0 | 790.0 | 4.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,200.0 | 4.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,550.0 | 5,100.0 | 4.03× faster |
| moveaxis | 16 × 64 | 2,978.5 | 739.0 | 4.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,770.0 | 1,430.0 | 4.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 190.0 | 4.05× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 190.0 | 4.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 190.0 | 4.05× faster |
| integer operator.add | 1,024 elements, int64 | 1,186.7 | 292.5 | 4.06× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,340.0 | 330.0 | 4.06× faster |
| degrees | 1,024 elements | 2,078.8 | 510.8 | 4.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| transpose | 16 × 64 | 684.0 | 168.0 | 4.07× faster |
| integer operator.invert | 1,024 elements, int64 | 1,072.5 | 263.4 | 4.07× faster |
| ravel multi index | 3 elements | 1,103.5 | 271.0 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,850.0 | 3,400.0 | 4.07× faster |
| rad2deg | 1,024 elements | 2,078.8 | 510.2 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 635.0 | 155.7 | 4.08× faster |
| identity | 2 × 2 | 1,711.5 | 419.5 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| unique: return index | 512 elements | 16,160.0 | 3,945.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,000.0 | 4.10× faster |
| eye | 2 × 2 | 1,500.0 | 365.5 | 4.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,100.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,650.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,650.0 | 4.12× faster |
| cross | 1,024 × 3 | 26,424.0 | 6,407.3 | 4.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 825.6 | 199.8 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,050.0 | 3,400.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,050.0 | 3,400.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D vector addition | existing row, tuple as right operand | 787.5 | 190.1 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,740.0 | 420.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,100.0 | 3,400.0 | 4.15× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,020.0 | 1,450.0 | 4.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,655.0 | 2,565.0 | 4.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 895.6 | 215.4 | 4.16× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,330.0 | 560.0 | 4.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,610.0 | 1,105.0 | 4.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,100.0 | 4.17× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 170.0 | 4.18× faster |
| Output reuse: round | 512 × 3, float64 | 1,715.0 | 410.0 | 4.18× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,590.0 | 380.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 560.0 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,700.0 | 1,120.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,000.0 | 4.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,120.0 | 980.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 2,900.0 | 4.21× faster |
| positive | 1,024 elements | 868.3 | 205.4 | 4.23× faster |
| identity | 32 × 32 | 2,228.0 | 527.0 | 4.23× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 2,850.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,950.0 | 1,400.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 824.3 | 193.3 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,735.0 | 640.0 | 4.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,315.0 | 1,710.0 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 778.6 | 181.9 | 4.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,850.0 | 2,300.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| prod | 1,024 elements | 2,772.0 | 645.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,700.0 | 2,250.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,050.0 | 5,100.0 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 780.2 | 180.4 | 4.32× faster |
| expand dims | 3 elements | 1,512.0 | 349.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 2,100.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| broadcast shapes | 1,024 elements | 1,373.5 | 316.0 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| full | 3 elements | 837.5 | 192.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,660.0 | 380.0 | 4.37× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 800.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,514.5 | 346.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 783.0 | 178.7 | 4.38× faster |
| stack | 3 elements | 2,390.1 | 544.8 | 4.39× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 1,150.0 | 4.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,050.0 | 1,150.0 | 4.39× faster |
| integer true divide | 3 elements, int64 | 1,015.8 | 231.3 | 4.39× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,220.0 | 1,870.0 | 4.40× faster |
| copysign | 1,024 elements | 2,904.5 | 660.5 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as right operand | 799.4 | 181.4 | 4.41× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 808.0 | 183.1 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 787.9 | 178.5 | 4.41× faster |
| 3D vector addition | existing row, tuple as left operand | 819.3 | 185.6 | 4.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 950.0 | 4.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,350.0 | 5,050.0 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as left operand | 818.5 | 184.9 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,150.0 | 5,000.0 | 4.43× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,420.0 | 320.0 | 4.44× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.0 | 410.0 | 4.44× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,390.0 | 1,660.0 | 4.45× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,250.0 | 1,400.0 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 5,100.0 | 4.47× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,070.0 | 4.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,250.0 | 4.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,260.0 | 1,620.0 | 4.48× faster |
| integer divide | 3 elements, int64 | 1,047.6 | 233.7 | 4.48× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,840.0 | 410.0 | 4.49× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,700.0 | 4.49× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 825.0 | 183.4 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,600.0 | 4,800.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 3D vector subtraction | existing row, tuple as right operand | 835.2 | 185.5 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,700.0 | 4,800.0 | 4.52× faster |
| vecdot | 3 elements | 851.5 | 188.0 | 4.53× faster |
| full like | 3 elements | 1,149.5 | 253.5 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,400.0 | 4.54× faster |
| broadcast to | 1,024 elements | 2,374.5 | 523.5 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,455.0 | 320.0 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 789.5 | 173.5 | 4.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,730.0 | 380.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,700.0 | 4.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,170.0 | 695.0 | 4.56× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 811.6 | 177.9 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,300.0 | 5,100.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 5,000.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,450.0 | 4,900.0 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,450.0 | 4,900.0 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,450.0 | 4,900.0 | 4.58× faster |
| meshgrid | two 32-element vectors | 14,503.0 | 3,162.0 | 4.59× faster |
| integer positive | 1,024 elements, int64 | 918.9 | 200.3 | 4.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 1,700.0 | 4.59× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,180.0 | 475.0 | 4.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,000.0 | 4.60× faster |
| searchsorted | 3 elements | 1,077.0 | 234.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 1,400.0 | 4.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,100.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,650.0 | 4,900.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| broadcast to | 3 elements | 2,432.0 | 524.5 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| nonzero | 1,024 elements | 4,517.5 | 970.5 | 4.65× faster |
| isposinf | 1,024 elements | 3,025.0 | 649.5 | 4.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,735.0 | 2,090.0 | 4.66× faster |
| interp.unordered | 3 elements | 987.5 | 212.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,950.0 | 4,700.0 | 4.67× faster |
| all | 1,024 elements | 3,399.8 | 727.4 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,500.0 | 4,800.0 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,050.0 | 4,700.0 | 4.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 1,200.0 | 4.75× faster |
| in-place left shift | 1,024 elements | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: var | 512 × 3, float64 | 29,540.0 | 6,175.0 | 4.78× faster |
| matmul | 3 elements | 917.0 | 191.6 | 4.79× faster |
| linalg.det | 32 × 32 | 11,336.0 | 2,367.4 | 4.79× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,600.0 | 2,200.0 | 4.82× faster |
| determinant | 32 × 32 | 11,083.5 | 2,300.1 | 4.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,170.0 | 450.0 | 4.82× faster |
| Output reuse: std | 512 × 3, float64 | 30,435.0 | 6,305.0 | 4.83× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,691.5 | 764.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| flatnonzero | 1,024 elements | 5,047.5 | 1,044.0 | 4.83× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,500.0 | 310.0 | 4.84× faster |
| broadcast shapes | 3 elements | 1,426.0 | 294.5 | 4.84× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,940.0 | 5,975.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| where | 3 elements | 944.2 | 194.5 | 4.85× faster |
| Arguments: std correction | 512 × 3, float64 | 29,405.0 | 6,055.0 | 4.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,450.0 | 710.0 | 4.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,850.0 | 1,200.0 | 4.88× faster |
| outer | 1,024 elements | 29,109.0 | 5,960.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,915.0 | 6,115.0 | 4.89× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: var correction | 512 × 3, float64 | 28,910.0 | 5,870.0 | 4.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,400.0 | 690.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,400.0 | 4.93× faster |
| searchsorted | 1,024 elements | 16,865.0 | 3,405.5 | 4.95× faster |
| full | 1,024 elements | 1,190.5 | 240.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,300.0 | 4.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,400.0 | 4.98× faster |
| full like | 1,024 elements | 1,509.0 | 302.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,800.0 | 4,550.0 | 5.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,510.0 | 700.0 | 5.01× faster |
| Array method: mean | 1,024 elements | 2,664.5 | 531.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,050.0 | 1,200.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,050.0 | 1,200.0 | 5.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,535.0 | 1,890.0 | 5.04× faster |
| integer operator.positive | 1,024 elements, int64 | 951.4 | 188.2 | 5.06× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,040.0 | 6,125.0 | 5.07× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,820.0 | 5,875.0 | 5.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,350.0 | 660.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,550.0 | 500.0 | 5.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 1,800.0 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,350.0 | 850.0 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 800.0 | 5.12× faster |
| Output reuse: mean | 512 × 3, float64 | 10,750.0 | 2,095.0 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 350.0 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 350.0 | 5.14× faster |
| hstack | 1,024 elements | 2,395.7 | 465.6 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 1,100.0 | 5.18× faster |
| Array protocol: repr | 1,024 int64 elements | 32,815.5 | 6,328.6 | 5.19× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,120.0 | 1,950.0 | 5.19× faster |
| interp | 3 elements | 1,092.5 | 210.5 | 5.19× faster |
| indices | 32 × 32 | 3,573.5 | 688.5 | 5.19× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| around | 1,024 elements | 1,721.0 | 330.5 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,800.0 | 5.22× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 2,300.0 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 400.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,700.0 | 5.26× faster |
| round | 1,024 elements | 1,686.3 | 318.2 | 5.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| argmax | 3 elements | 1,149.5 | 215.5 | 5.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 820.0 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 1,700.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,950.0 | 3,900.0 | 5.37× faster |
| Output reuse: stack | 512 × 3, float64 | 7,910.0 | 1,470.0 | 5.38× faster |
| repeat | 3 elements | 1,195.5 | 222.0 | 5.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 540.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 4,000.0 | 5.42× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 2,300.0 | 5.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 1,800.0 | 5.44× faster |
| fabs | 1,024 elements | 2,829.5 | 519.5 | 5.45× faster |
| Arguments: take clip | 512 × 3, float64 | 6,375.0 | 1,170.0 | 5.45× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,590.0 | 475.0 | 5.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,050.0 | 5.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,420.0 | 810.0 | 5.46× faster |
| random.randint | 1,024 elements | 12,400.0 | 2,269.0 | 5.46× faster |
| hypot | 1,024 elements | 5,439.6 | 990.7 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,000.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,000.0 | 5.50× faster |
| integer operator.true divide | 3 elements, int64 | 1,060.8 | 192.8 | 5.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,700.0 | 5.52× faster |
| meshgrid | two 3-element vectors | 12,986.5 | 2,350.0 | 5.53× faster |
| argmin | 3 elements | 1,148.5 | 207.5 | 5.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 550.0 | 5.55× faster |
| integer operator.matmul | 3 elements, int64 | 919.4 | 165.7 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: unique equal nan | 512 elements | 14,575.0 | 2,590.0 | 5.63× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 850.0 | 5.65× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D vector cross product | pre-existing rows | 480.0 | 84.7 | 5.67× faster |
| interp | 1,024 elements | 8,057.5 | 1,415.5 | 5.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,600.0 | 5.73× faster |
| right shift | 1,024 elements | 1,955.2 | 339.8 | 5.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,505.0 | 1,130.0 | 5.76× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,003.0 | 693.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 3,800.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| radians | 1,024 elements | 2,068.4 | 355.1 | 5.82× faster |
| take | 1,024 elements | 4,543.5 | 775.0 | 5.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,855.0 | 2,190.0 | 5.87× faster |
| Array method: sum | 3 elements | 660.9 | 112.5 | 5.87× faster |
| sum | 1,024 elements | 1,765.3 | 300.2 | 5.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,450.0 | 1,600.0 | 5.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,375.0 | 740.0 | 5.91× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,933.5 | 664.5 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 1,500.0 | 5.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 250.0 | 5.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,700.0 | 5.96× faster |
| array split | 1,024 elements | 7,537.0 | 1,263.5 | 5.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,200.0 | 1,700.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,260.0 | 210.0 | 6.00× faster |
| array | 1,024 elements | 36,535.5 | 6,086.9 | 6.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,165.0 | 1,020.0 | 6.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 1,600.0 | 6.06× faster |
| Output reuse: round | 8 × 3, float64 | 1,095.0 | 180.0 | 6.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 2,700.0 | 6.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,370.0 | 3,660.0 | 6.11× faster |
| left shift | 1,024 elements | 1,713.0 | 280.1 | 6.12× faster |
| array split | 3 elements | 6,628.0 | 1,078.5 | 6.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,425.0 | 720.0 | 6.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,700.0 | 6.15× faster |
| deg2rad | 1,024 elements | 2,082.3 | 338.6 | 6.15× faster |
| argsort | 3 elements, non-monotonic | 1,329.5 | 216.0 | 6.16× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,035.0 | 980.0 | 6.16× faster |
| Array method: mean | 3 elements | 2,256.0 | 365.0 | 6.18× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,800.0 | 4,000.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| split | 1,024 elements | 8,574.5 | 1,382.5 | 6.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,480.0 | 1,040.0 | 6.23× faster |
| split | 3 elements | 7,426.0 | 1,191.5 | 6.23× faster |
| Array method: all | 3 elements | 1,352.8 | 216.8 | 6.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| operator.matmul | 3 elements | 991.0 | 158.0 | 6.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,900.0 | 6.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,395.0 | 11,825.0 | 6.29× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,560.0 | 1,200.0 | 6.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,750.0 | 2,800.0 | 6.34× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,050.0 | 4,400.0 | 6.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,495.0 | 11,685.0 | 6.38× faster |
| around | 3 elements | 1,195.5 | 187.5 | 6.38× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 210.0 | 6.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,925.0 | 610.0 | 6.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,700.0 | 6.44× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,095.0 | 3,115.0 | 6.45× faster |
| operator.left shift | 1,024 elements | 1,716.8 | 265.2 | 6.47× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,405.0 | 3,140.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Array method: any | 1,024 elements | 2,487.5 | 382.5 | 6.50× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,915.0 | 2,130.0 | 6.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,750.0 | 10,205.0 | 6.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 900.0 | 6.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,805.0 | 580.0 | 6.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,450.0 | 2,800.0 | 6.59× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,750.0 | 2,085.0 | 6.59× faster |
| argwhere | 1,024 elements | 7,395.3 | 1,120.0 | 6.60× faster |
| Output reuse: amin | 8 × 3, float64 | 2,250.0 | 340.0 | 6.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 1,100.0 | 6.64× faster |
| operator.right shift | 1,024 elements | 2,138.6 | 321.4 | 6.65× faster |
| ravel multi index | 1,024 elements | 6,247.0 | 934.0 | 6.69× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,740.0 | 2,800.0 | 6.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 1,100.0 | 6.73× faster |
| zeros like: dtype=float | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,600.0 | 2,900.0 | 6.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,300.0 | 340.0 | 6.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,315.0 | 490.0 | 6.77× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,800.0 | 6.79× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,190.0 | 470.0 | 6.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| zeros like: dtype=float | 512 elements | 1,500.0 | 220.0 | 6.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 1,100.0 | 6.82× faster |
| ones | 1,024 elements | 1,294.6 | 188.9 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 700.0 | 6.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,850.0 | 700.0 | 6.93× faster |
| zeros like: dtype=int | 512 elements | 1,525.0 | 220.0 | 6.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,275.0 | 4,790.0 | 6.95× faster |
| Output reuse: prod | 512 × 3, float64 | 6,810.0 | 980.0 | 6.95× faster |
| Arguments: unique options | 512 elements | 33,300.0 | 4,775.0 | 6.97× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,215.0 | 460.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,175.0 | 880.0 | 7.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,200.0 | 3,000.0 | 7.07× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,600.0 | 3,900.0 | 7.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,600.0 | 7.08× faster |
| ones like | 3 elements | 1,327.0 | 187.0 | 7.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 800.0 | 7.12× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,290.0 | 880.0 | 7.15× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,495.0 | 9,655.0 | 7.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,380.0 | 3,370.0 | 7.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,350.0 | 600.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: sum | 8 × 3, float64 | 2,035.0 | 280.0 | 7.27× faster |
| prod | 3 elements | 1,354.0 | 186.0 | 7.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,755.0 | 650.0 | 7.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,190.0 | 435.0 | 7.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,910.0 | 260.0 | 7.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,000.0 | 7.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,665.0 | 630.0 | 7.40× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,190.0 | 970.0 | 7.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,770.0 | 910.0 | 7.44× faster |
| var | 1,024 elements | 11,130.0 | 1,496.0 | 7.44× faster |
| inner | 3 elements | 941.0 | 126.0 | 7.47× faster |
| sin | 1,024 elements | 4,289.2 | 574.1 | 7.47× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,720.0 | 230.0 | 7.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 13,054.0 | 1,739.5 | 7.50× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,030.0 | 270.0 | 7.52× faster |
| cos | 1,024 elements | 4,349.9 | 578.3 | 7.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 240.0 | 7.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,200.0 | 7.66× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,225.0 | 160.0 | 7.66× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,600.0 | 1,900.0 | 7.68× faster |
| Arguments: interp period | 8 elements | 10,795.0 | 1,400.0 | 7.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| diagflat | 32 elements | 4,380.0 | 566.5 | 7.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,660.0 | 600.0 | 7.77× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,289.5 | 2,709.5 | 7.86× faster |
| ptp | 3 elements | 2,425.5 | 308.5 | 7.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,001.5 | 3,306.0 | 7.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,200.0 | 7.88× faster |
| round | 3 elements | 1,187.7 | 149.9 | 7.92× faster |
| Output reuse: take | 8 × 3, float64 | 1,750.0 | 220.0 | 7.95× faster |
| ones like | 1,024 elements | 1,863.5 | 233.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,720.0 | 590.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| zeros like | 1,024 elements | 1,464.2 | 182.6 | 8.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,200.0 | 8.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,310.0 | 660.0 | 8.05× faster |
| hstack | 3 elements | 1,719.7 | 213.5 | 8.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,695.0 | 830.0 | 8.07× faster |
| indices | 2 × 2 | 2,544.0 | 315.0 | 8.08× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,190.0 | 270.0 | 8.11× faster |
| ones | 3 elements | 971.9 | 119.8 | 8.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,360.0 | 650.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| mean | 1,024 elements | 3,259.5 | 394.0 | 8.27× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,410.0 | 410.0 | 8.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.0 | 1,800.0 | 8.39× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,935.0 | 230.0 | 8.41× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,000.0 | 3,200.0 | 8.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| linspace | 1,024 elements | 6,219.8 | 734.0 | 8.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 356,345.0 | 41,785.0 | 8.53× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,470.0 | 170.0 | 8.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,550.0 | 3,300.0 | 8.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| clip | 3 elements | 2,148.0 | 247.8 | 8.67× faster |
| repeat | 1,024 elements | 7,809.5 | 894.0 | 8.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: all | 8 × 3, float64 | 2,190.0 | 250.0 | 8.76× faster |
| tile | 1,024 elements | 3,373.0 | 384.0 | 8.78× faster |
| unique: return index | 8 elements | 6,070.0 | 690.0 | 8.80× faster |
| linspace: dtype=int64 | 8 samples | 6,440.0 | 730.0 | 8.82× faster |
| outer | 3 elements | 2,437.5 | 276.0 | 8.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,875.0 | 6,650.0 | 8.85× faster |
| 3D vector dot product | pre-existing rows | 736.7 | 82.8 | 8.90× faster |
| random.uniform | 3 elements | 2,166.5 | 242.5 | 8.93× faster |
| dot | 3 elements | 741.2 | 82.6 | 8.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: take | 512 × 3, float64 | 5,850.0 | 650.0 | 9.00× faster |
| any | 3 elements | 2,243.5 | 249.0 | 9.01× faster |
| interp.periodic | 3 elements | 10,826.0 | 1,201.5 | 9.01× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,720.0 | 190.0 | 9.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 850.0 | 9.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,910.0 | 210.0 | 9.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| 2D vector dot product | pre-existing rows | 735.4 | 80.3 | 9.16× faster |
| zeros like | 3 elements | 1,161.9 | 126.3 | 9.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,255.0 | 6,175.0 | 9.27× faster |
| Output reuse: any | 8 × 3, float64 | 2,230.0 | 240.0 | 9.29× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,995.0 | 6,130.0 | 9.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| amin | 3 elements | 1,343.0 | 143.7 | 9.35× faster |
| amax | 3 elements | 1,358.6 | 143.2 | 9.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| linspace: dtype=float64 | 8 samples | 5,560.0 | 585.0 | 9.50× faster |
| diagflat | 3 elements | 4,189.0 | 438.5 | 9.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,350.0 | 350.0 | 9.57× faster |
| std | 1,024 elements | 12,066.5 | 1,259.5 | 9.58× faster |
| cumsum | 3 elements | 2,034.5 | 211.5 | 9.62× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,700.0 | 6,405.0 | 9.63× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,100.0 | 2,600.0 | 9.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,420.0 | 560.0 | 9.68× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,490.0 | 565.0 | 9.72× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,495.0 | 6,080.0 | 9.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,915.0 | 6,080.0 | 9.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 800.0 | 9.88× faster |
| isneginf | 3 elements | 1,710.5 | 172.5 | 9.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,360.0 | 6,080.0 | 9.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,910.0 | 6,025.0 | 9.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,120.0 | 2,020.0 | 9.96× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,610.0 | 460.0 | 10.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,060.0 | 1,995.0 | 10.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,170.0 | 2,080.0 | 10.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 350.0 | 10.29× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,800.0 | 2,500.0 | 10.32× faster |
| sum | 3 elements | 1,411.6 | 136.7 | 10.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| tan | 1,024 elements | 6,475.9 | 619.2 | 10.46× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,210.0 | 210.0 | 10.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 700.0 | 10.57× faster |
| cumprod | 3 elements | 1,539.4 | 145.3 | 10.59× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,120.0 | 200.0 | 10.60× faster |
| linspace: dtype=bool | 8 samples | 5,980.0 | 560.0 | 10.68× faster |
| arccos | 1,024 elements | 6,599.7 | 617.8 | 10.68× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,555.0 | 600.0 | 10.93× faster |
| 3D vector squared length | pre-existing rows | 802.1 | 72.9 | 11.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,320.0 | 390.0 | 11.08× faster |
| squared length | 3 elements | 802.7 | 72.2 | 11.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,350.0 | 390.0 | 11.15× faster |
| Output reuse: all | 512 × 3, float64 | 10,075.0 | 900.0 | 11.19× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,040.0 | 270.0 | 11.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,550.0 | 1,200.0 | 11.29× faster |
| 2D vector squared length | pre-existing rows | 800.4 | 70.8 | 11.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 4,700.0 | 11.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,960.0 | 170.0 | 11.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,850.0 | 1,200.0 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 1,200.0 | 11.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,390.0 | 290.0 | 11.69× faster |
| isposinf | 3 elements | 1,956.5 | 165.5 | 11.82× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,610.0 | 220.0 | 11.86× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,450.0 | 290.0 | 11.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,400.0 | 12.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,400.0 | 12.07× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,800.0 | 4,600.0 | 12.13× faster |
| linspace: endpoint=False | 8 samples | 4,610.0 | 380.0 | 12.13× faster |
| mean | 3 elements | 2,685.0 | 221.0 | 12.15× faster |
| linspace: retstep=True | 8 samples | 5,140.0 | 420.0 | 12.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,180.0 | 585.0 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 1,100.0 | 12.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,400.0 | 2,200.0 | 12.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| unique: axis=0, return counts | 512 × 2 | 257,390.0 | 20,400.0 | 12.62× faster |
| unravel index | 1,024 elements | 15,360.5 | 1,216.5 | 12.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 1,000.0 | 12.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| nansum | 1,024 elements, finite/NaN | 13,025.5 | 1,016.0 | 12.82× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,800.0 | 2,000.0 | 12.90× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,630.0 | 280.0 | 12.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,150.0 | 13.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,550.0 | 1,800.0 | 13.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,550.0 | 1,100.0 | 13.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| any | 1,024 elements | 3,327.0 | 249.5 | 13.33× faster |
| tile | 3 elements | 2,867.0 | 212.5 | 13.49× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,450.0 | 1,800.0 | 13.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,040.0 | 1,250.0 | 13.63× faster |
| roll | 1,024 elements | 8,550.5 | 625.0 | 13.68× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 10,278.5 | 748.5 | 13.73× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,635.0 | 260.0 | 13.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,200.0 | 14.08× faster |
| unique: axis=0, return index | 512 × 2 | 286,360.0 | 20,290.0 | 14.11× faster |
| 3D vector distance | pre-existing rows | 2,029.7 | 143.8 | 14.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,395.0 | 1,790.0 | 14.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 900.0 | 14.22× faster |
| all | 3 elements | 2,198.7 | 152.7 | 14.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,200.0 | 14.42× faster |
| linalg.norm | 3 elements | 1,338.9 | 92.4 | 14.49× faster |
| distance | 3 elements | 2,073.5 | 142.6 | 14.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 900.0 | 14.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 303,650.0 | 20,710.0 | 14.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,445.0 | 4,025.0 | 14.77× faster |
| 2D vector distance | pre-existing rows | 2,024.9 | 136.8 | 14.80× faster |
| 3D vector length (norm) | pre-existing rows | 1,369.7 | 92.2 | 14.86× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,860.0 | 4,000.0 | 14.96× faster |
| squared distance | 3 elements | 1,331.6 | 88.9 | 14.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 350.0 | 15.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,363.1 | 90.7 | 15.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,550.0 | 900.0 | 15.06× faster |
| 3D vector squared distance | pre-existing rows | 1,346.0 | 87.8 | 15.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| Output reuse: mean | 8 × 3, float64 | 4,455.0 | 290.0 | 15.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,335.0 | 3,920.0 | 15.39× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,830.0 | 3,950.0 | 15.40× faster |
| random.seed | seed value | 1,473.5 | 95.5 | 15.43× faster |
| 2D vector squared distance | pre-existing rows | 1,328.5 | 86.1 | 15.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,950.0 | 190.0 | 15.53× faster |
| argwhere | 3 elements | 2,375.8 | 152.9 | 15.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 300.0 | 15.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 800.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| linalg.det | 3 × 3 | 2,911.4 | 181.0 | 16.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,250.0 | 800.0 | 16.56× faster |
| random.randint | 3 elements | 4,936.0 | 295.5 | 16.70× faster |
| unique | 1,024 elements | 13,607.0 | 807.0 | 16.86× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,870.0 | 1,870.0 | 17.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,600.0 | 210.0 | 17.14× faster |
| determinant | 3 × 3 | 3,118.2 | 181.5 | 17.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,850.0 | 800.0 | 17.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,950.0 | 800.0 | 17.44× faster |
| Output reuse: var | 8 × 3, float64 | 10,825.0 | 620.0 | 17.46× faster |
| roll | 3 elements | 7,312.0 | 413.5 | 17.68× faster |
| nanmin | 3 elements, finite/NaN | 2,826.5 | 159.5 | 17.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,200.0 | 800.0 | 17.75× faster |
| in-place mod | 1,024 elements | 8,900.0 | 500.0 | 17.80× faster |
| nanmax | 3 elements, finite/NaN | 2,807.0 | 157.5 | 17.82× faster |
| normalize | 3 elements | 2,272.3 | 127.4 | 17.84× faster |
| Output reuse: std | 8 × 3, float64 | 11,340.0 | 630.0 | 18.00× faster |
| unique: return counts | 8 elements | 9,580.0 | 530.0 | 18.08× faster |
| 3D vector normalization | pre-existing rows | 2,313.3 | 124.8 | 18.54× faster |
| 2D vector normalization | pre-existing rows | 2,278.3 | 122.8 | 18.55× faster |
| Output reuse: any | 512 × 3, float64 | 9,630.0 | 500.0 | 19.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,850.0 | 600.0 | 19.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,290.0 | 3,695.0 | 19.83× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,910.0 | 2,850.0 | 19.97× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,605.0 | 280.0 | 20.02× faster |
| linspace | 3 elements | 5,008.1 | 249.9 | 20.04× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,265.0 | 700.0 | 20.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,510.0 | 220.0 | 20.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,770.0 | 900.0 | 20.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,930.0 | 760.0 | 20.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,150.0 | 530.0 | 21.04× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,770.0 | 2,620.0 | 21.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,800.0 | 600.0 | 21.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,950.0 | 600.0 | 21.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,180.0 | 2,590.0 | 21.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,025.0 | 3,660.0 | 22.14× faster |
| Arguments: unique equal nan | 8 elements | 9,985.0 | 450.0 | 22.19× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,315.0 | 3,350.0 | 22.48× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,395.0 | 3,610.0 | 22.55× faster |
| Arguments: var correction | 8 × 3, float64 | 10,930.0 | 480.0 | 22.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,800.0 | 470.0 | 22.98× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,475.0 | 2,480.0 | 23.18× faster |
| Arguments: unique options | 8 elements | 18,785.0 | 810.0 | 23.19× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,000.0 | 600.0 | 23.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 500.0 | 23.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,300.0 | 600.0 | 23.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.0 | 500.0 | 24.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 500.0 | 25.00× faster |
| Array protocol: contains | 3 int64 elements | 1,776.3 | 71.0 | 25.02× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,760.0 | 460.0 | 25.57× faster |
| Arguments: std correction | 8 × 3, float64 | 11,520.0 | 430.0 | 26.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,580.0 | 430.0 | 26.93× faster |
| nansum | 3 elements, finite/NaN | 4,531.5 | 167.5 | 27.05× faster |
| unique | 3 elements | 7,400.0 | 268.4 | 27.57× faster |
| isclose | 3 elements | 15,024.5 | 417.0 | 36.03× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,225.0 | 975.0 | 43.31× faster |
| std | 3 elements | 10,369.5 | 220.5 | 47.03× faster |
| unique: axis=0, return index | 8 × 2 | 32,405.0 | 670.0 | 48.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,725.0 | 930.0 | 54.54× faster |
| unique: axis=0, return counts | 8 × 2 | 38,745.0 | 670.0 | 57.83× faster |
| var | 3 elements | 9,998.0 | 158.0 | 63.28× faster |
| allclose | 3 elements | 17,065.0 | 267.0 | 63.91× faster |
| cross | 3 elements | 17,362.5 | 139.0 | 124.91× faster |
| 3D vector cross product | pre-existing rows | 17,607.0 | 136.7 | 128.80× faster |
| Array protocol: repr | 3 int64 elements | 21,878.0 | 109.0 | 200.72× faster |
| coplanar | 4 points | 22,963.5 | 72.0 | 318.94× faster |
| coplanar | 1,024 points | 1,419,419.5 | 2,158.5 | 657.60× faster |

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
