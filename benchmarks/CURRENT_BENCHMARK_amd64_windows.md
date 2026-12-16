# nvarray full benchmark (amd64, windows)

**2026-12-16 15:32 Mountain Standard Time** · **4034 benchmark measurements** · **2017 NumPy comparisons**

nvarray faster than NumPy: **2009/2017**
Median nvarray vs NumPy: **3.51× faster** · Average nvarray vs NumPy: **5.56× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 30,501.0 | 50,595.0 | 1.66× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 30,367.0 | 35,454.0 | 1.17× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,130.0 | 1,290.0 | 1.14× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 57,167.5 | 62,777.0 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 95.0 | 97.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 95.0 | 96.5 | 1.02× slower |
| ascontiguousarray | 3 elements | 94.0 | 94.0 | same speed |
| Array protocol: len | 3 int64 elements | 52.4 | 52.1 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.1 | 51.6 | 1.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,340.0 | 9,960.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 103.0 | 98.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 269.9 | 256.9 | 1.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,480.0 | 11,800.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,655.0 | 19,470.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 7,780.0 | 7,245.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,660.0 | 8,050.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,315.0 | 26,270.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 28,145.0 | 26,035.0 | 1.08× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,805.0 | 12,760.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,239.0 | 67,563.5 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,720.0 | 8,960.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,970.0 | 7,340.0 | 1.09× faster |
| sin out | 512 elements | 2,890.0 | 2,640.0 | 1.09× faster |
| log2 | 1,024 elements | 8,882.0 | 8,078.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,142.0 | 5,568.0 | 1.10× faster |
| log10 | 1,024 elements | 5,784.0 | 5,233.5 | 1.11× faster |
| arcsinh | 1,024 elements | 18,230.5 | 16,433.5 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,490.0 | 8,540.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,591.5 | 75,693.0 | 1.12× faster |
| log1p | 1,024 elements | 7,638.0 | 6,814.5 | 1.12× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,930.0 | 8,845.0 | 1.12× faster |
| sinh | 1,024 elements | 8,547.5 | 7,594.0 | 1.13× faster |
| Array method: tolist | 3 elements | 140.9 | 123.6 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| arcsin | 1,024 elements | 6,678.0 | 5,837.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 333.5 | 290.7 | 1.15× faster |
| log | 1,024 elements | 5,648.5 | 4,892.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,358.0 | 14,955.5 | 1.16× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,290.0 | 7,135.0 | 1.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,895.0 | 23,935.0 | 1.17× faster |
| Output reuse: cos | 512 × 3, float64 | 4,660.0 | 3,980.0 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,765.0 | 5,725.0 | 1.18× faster |
| exp | 1,024 elements | 5,591.5 | 4,687.0 | 1.19× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 57,333.0 | 47,940.5 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,732.0 | 2,264.3 | 1.21× faster |
| Array method: transpose | 3 elements | 228.5 | 189.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 199.5 | 165.0 | 1.21× faster |
| Array method: reshape | 1,024 elements | 221.9 | 183.4 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,058.5 | 55,881.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| arctan | 1,024 elements | 5,890.5 | 4,781.5 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,903.5 | 44,160.5 | 1.24× faster |
| Array method: transpose | 1,024 elements | 237.0 | 190.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,650.0 | 1,300.0 | 1.27× faster |
| Output reuse: floor | 512 × 3, float64 | 860.0 | 670.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,420.0 | 11,850.0 | 1.30× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 665.0 | 1.32× faster |
| Output reuse: sin | 512 × 3, float64 | 5,070.0 | 3,830.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: reshape | 3 elements | 223.9 | 164.3 | 1.36× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,400.0 | 11,280.0 | 1.37× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 128.0 | 89.5 | 1.43× faster |
| float64 | scalar 1,024 | 129.5 | 90.5 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,450.3 | 2,409.2 | 1.43× faster |
| iterable | 1,024 elements | 126.5 | 86.5 | 1.46× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.0 | 118.0 | 1.47× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 600.0 | 1.48× faster |
| sqrt | 1,024 elements | 1,116.2 | 751.2 | 1.49× faster |
| iterable | 3 elements | 125.0 | 83.5 | 1.50× faster |
| pow | 3 elements | 493.2 | 329.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| add | 3 elements | 415.7 | 276.2 | 1.51× faster |
| ceil | 1,024 elements | 737.1 | 482.9 | 1.53× faster |
| trunc | 1,024 elements | 751.0 | 488.5 | 1.54× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| floor | 1,024 elements | 718.8 | 464.7 | 1.55× faster |
| power | 3 elements | 477.3 | 307.0 | 1.55× faster |
| Array method: ravel | 3 elements | 154.1 | 99.0 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 940.0 | 1.56× faster |
| Array method: ravel | 1,024 elements | 154.8 | 98.6 | 1.57× faster |
| sqrt out | 512 elements | 830.0 | 525.0 | 1.58× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| multiply | 3 elements | 425.9 | 259.3 | 1.64× faster |
| fmax | 1,024 elements | 862.0 | 524.5 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,470.0 | 17,250.0 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,962.7 | 2,392.7 | 1.66× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| fmin | 1,024 elements | 883.5 | 532.0 | 1.66× faster |
| linalg.norm | 1,024 elements | 1,407.3 | 845.4 | 1.66× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 390.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,840.0 | 1,700.0 | 1.67× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 380.0 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,513.5 | 1,491.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| remainder | 3 elements | 463.0 | 273.4 | 1.69× faster |
| subtract | 3 elements | 424.4 | 250.6 | 1.69× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| maximum | 1,024 elements | 820.8 | 479.2 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 2,450.0 | 1.71× faster |
| mod | 3 elements | 470.1 | 272.5 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,615.2 | 3,829.7 | 1.73× faster |
| minimum | 1,024 elements | 810.7 | 466.2 | 1.74× faster |
| fmin.different | 1,024 elements | 861.5 | 495.0 | 1.74× faster |
| zeros | 3 elements | 193.1 | 110.2 | 1.75× faster |
| nvarray | 3 elements | 187.7 | 107.1 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 850.0 | 1.76× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 940.0 | 1.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,165.0 | 16,450.0 | 1.77× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| trunc | 3 elements | 407.5 | 227.0 | 1.80× faster |
| empty | 3 elements | 184.8 | 102.9 | 1.80× faster |
| isfinite | 1,024 elements | 829.0 | 460.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,729.6 | 1,510.5 | 1.81× faster |
| zeros | 1,024 elements | 337.5 | 186.6 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 3,490.5 | 1,926.9 | 1.81× faster |
| true divide | 1,024 elements | 996.5 | 549.5 | 1.81× faster |
| Array method: max | 1,024 elements | 921.1 | 507.6 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,732.2 | 1,503.6 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| size | 1,024 elements | 236.0 | 129.5 | 1.82× faster |
| divide | 1,024 elements | 1,006.9 | 549.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| interp.periodic | 1,024 elements | 47,294.0 | 25,785.0 | 1.83× faster |
| negative | 1,024 elements | 698.1 | 380.6 | 1.83× faster |
| fabs | 3 elements | 446.0 | 243.0 | 1.84× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| size | 3 elements | 243.0 | 132.0 | 1.84× faster |
| ndim | 1,024 elements | 205.0 | 111.0 | 1.85× faster |
| ndim | 3 elements | 204.5 | 110.5 | 1.85× faster |
| logical and | 1,024 elements | 1,527.6 | 825.3 | 1.85× faster |
| 3D vector addition | pre-existing rows | 477.0 | 257.7 | 1.85× faster |
| sinh | 3 elements | 428.0 | 231.0 | 1.85× faster |
| Array method: min | 1,024 elements | 921.2 | 495.8 | 1.86× faster |
| integer abs | 1,024 elements, int64 | 1,098.4 | 590.5 | 1.86× faster |
| absolute | 1,024 elements | 706.4 | 378.5 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 474.8 | 254.2 | 1.87× faster |
| empty like | 3 elements | 330.0 | 176.5 | 1.87× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,320.0 | 1,240.0 | 1.87× faster |
| abs | 1,024 elements | 709.5 | 378.8 | 1.87× faster |
| integer absolute | 1,024 elements, int64 | 1,055.6 | 563.4 | 1.87× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| floor divide | 3 elements | 467.1 | 247.0 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 478.2 | 251.3 | 1.90× faster |
| Output reuse: arctan | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 640.0 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 380.0 | 1.92× faster |
| fromiter | 3 elements | 621.5 | 323.0 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,685.0 | 1,392.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,395.0 | 720.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 2,209.9 | 1,137.1 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 900.0 | 1.94× faster |
| normalize | 1,024 elements | 3,051.6 | 1,568.7 | 1.95× faster |
| less equal | 1,024 elements | 727.8 | 373.8 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 740.0 | 380.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 2,245.4 | 1,152.9 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 410.0 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 479.3 | 245.5 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| Output reuse: power | 8 × 3, float64 | 1,175.0 | 600.0 | 1.96× faster |
| arcsinh | 3 elements | 450.5 | 230.0 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 730.0 | 1.96× faster |
| not equal | 1,024 elements | 733.7 | 374.5 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 480.7 | 244.9 | 1.96× faster |
| isscalar | 3 elements | 643.0 | 327.5 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 275.0 | 1.96× faster |
| arctan | 3 elements | 399.5 | 202.5 | 1.97× faster |
| rad2deg | 3 elements | 380.8 | 191.6 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 480.6 | 241.4 | 1.99× faster |
| degrees | 3 elements | 375.4 | 188.5 | 1.99× faster |
| integer remainder | 1,024 elements, int64 | 8,267.0 | 4,140.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 370.0 | 2.00× faster |
| integer add | 3 elements, int64 | 431.2 | 215.5 | 2.00× faster |
| multiply | 1,024 elements | 772.7 | 385.9 | 2.00× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,104.5 | 551.1 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 9,400.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,500.0 | 8,700.0 | 2.01× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,530.0 | 760.0 | 2.01× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,270.0 | 630.0 | 2.02× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,560.0 | 11,670.0 | 2.02× faster |
| arcsin | 3 elements | 418.0 | 207.0 | 2.02× faster |
| isscalar | 1,024 elements | 642.5 | 317.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,700.0 | 9,700.0 | 2.03× faster |
| Output reuse: arccos | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| greater equal | 1,024 elements | 684.0 | 336.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| nvarray | 1,024 elements | 330.0 | 161.8 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,237.4 | 1,094.3 | 2.04× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,330.0 | 650.0 | 2.05× faster |
| frombuffer.writable | 3 elements | 243.5 | 119.0 | 2.05× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,867.5 | 4,331.5 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 247.0 | 120.5 | 2.05× faster |
| subtract | 1,024 elements | 787.5 | 384.1 | 2.05× faster |
| integer mod | 1,024 elements, int64 | 8,198.4 | 3,992.6 | 2.05× faster |
| integer multiply | 3 elements, int64 | 430.1 | 209.4 | 2.05× faster |
| remainder | 1,024 elements | 14,773.0 | 7,174.6 | 2.06× faster |
| mod | 1,024 elements | 14,772.0 | 7,160.7 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 3,000.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,005.0 | 2,420.0 | 2.07× faster |
| log1p | 3 elements | 394.0 | 190.5 | 2.07× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,020.0 | 1,460.0 | 2.07× faster |
| expm1 | 3 elements | 421.0 | 203.5 | 2.07× faster |
| less | 1,024 elements | 700.3 | 338.5 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,568.6 | 4,134.5 | 2.07× faster |
| logical xor | 3 elements | 419.7 | 202.5 | 2.07× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 410.0 | 2.07× faster |
| log2 | 3 elements | 423.0 | 204.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,680.0 | 810.0 | 2.07× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,120.0 | 540.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,650.0 | 4,650.0 | 2.08× faster |
| equal | 1,024 elements | 702.6 | 338.3 | 2.08× faster |
| array | 3 elements | 370.1 | 178.1 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,900.0 | 8,600.0 | 2.08× faster |
| empty | 1,024 elements | 232.7 | 111.8 | 2.08× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,440.0 | 690.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,450.0 | 2,610.0 | 2.09× faster |
| deg2rad | 3 elements | 375.7 | 179.7 | 2.09× faster |
| logical or | 3 elements | 420.7 | 201.1 | 2.09× faster |
| signbit | 1,024 elements | 768.0 | 367.0 | 2.09× faster |
| exp | 3 elements | 425.0 | 203.0 | 2.09× faster |
| power | 1,024 elements | 17,516.0 | 8,366.3 | 2.09× faster |
| log10 | 3 elements | 419.0 | 200.0 | 2.10× faster |
| greater | 1,024 elements | 697.5 | 332.9 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,750.0 | 9,900.0 | 2.10× faster |
| log | 3 elements | 407.0 | 193.5 | 2.10× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,608.0 | 15,926.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| left shift | 3 elements | 414.1 | 196.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,521.5 | 6,399.7 | 2.11× faster |
| right shift | 3 elements | 412.8 | 195.3 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| square | 3 elements | 454.5 | 214.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 9,350.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,700.0 | 4,550.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| where(condition): 1d | 8 elements | 470.0 | 220.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,150.0 | 4,750.0 | 2.14× faster |
| radians | 3 elements | 386.0 | 180.6 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.0 | 8,700.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 5,807.1 | 2,712.4 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Array method: copy | 3 elements | 287.8 | 134.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| Array method: astype | 1,024 elements | 1,090.2 | 506.7 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.0 | 12,000.0 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,550.0 | 12,300.0 | 2.16× faster |
| isinf | 1,024 elements | 798.0 | 369.5 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,800.0 | 8,700.0 | 2.16× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 429.0 | 198.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,750.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: radians | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| argmax | 1,024 elements | 1,263.0 | 578.5 | 2.18× faster |
| integer less | 1,024 elements, int64 | 802.6 | 367.2 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 453.8 | 207.6 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,700.0 | 5,800.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 3,100.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 2,000.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer less equal | 1,024 elements, int64 | 809.0 | 367.3 | 2.20× faster |
| Array method: flatten | 3 elements | 289.8 | 131.4 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,700.0 | 2.21× faster |
| integer greater | 1,024 elements, int64 | 812.5 | 368.3 | 2.21× faster |
| integer maximum | 1,024 elements, int64 | 831.1 | 376.2 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,400.0 | 12,850.0 | 2.21× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,040.0 | 470.0 | 2.21× faster |
| integer minimum | 1,024 elements, int64 | 856.6 | 386.7 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,850.0 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,150.0 | 12,200.0 | 2.23× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 220.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,650.0 | 12,850.0 | 2.23× faster |
| integer greater equal | 1,024 elements, int64 | 815.6 | 365.4 | 2.23× faster |
| Output reuse: greater | 512 × 3, float64 | 960.0 | 430.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,350.0 | 1,500.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 375.0 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 410.0 | 2.24× faster |
| concatenate | 3 elements | 764.5 | 340.5 | 2.25× faster |
| dot | 1,024 elements | 804.8 | 358.2 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| arctan2 | 3 elements | 452.0 | 200.8 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.0 | 11,200.0 | 2.26× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,120.0 | 1,380.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| integer pow | 3 elements, int64 | 426.0 | 187.8 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,850.0 | 2.27× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 370.0 | 2.27× faster |
| integer power | 3 elements, int64 | 428.3 | 188.6 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| pow | 1,024 elements | 18,821.0 | 8,256.9 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 210.0 | 2.29× faster |
| isnan | 3 elements | 460.5 | 201.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 1,080.0 | 470.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 2,230.0 | 970.0 | 2.30× faster |
| bitwise or | 3 elements | 432.1 | 187.9 | 2.30× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| cumprod | 1,024 elements | 5,216.8 | 2,266.8 | 2.30× faster |
| integer remainder | 3 elements, int64 | 453.2 | 196.9 | 2.30× faster |
| Output reuse: cos | 8 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,850.0 | 11,650.0 | 2.30× faster |
| Array method: astype | 3 elements | 380.3 | 165.0 | 2.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,020.0 | 1,310.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 11,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| column stack | 1,024 elements | 3,452.5 | 1,491.5 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| matmul | 1,024 elements | 1,083.3 | 467.4 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 448.8 | 193.4 | 2.32× faster |
| 2D vector component-wise division | pre-existing rows | 468.1 | 201.0 | 2.33× faster |
| Output reuse: concatenate | 8 × 3, float64 | 955.0 | 410.0 | 2.33× faster |
| operator.matmul | 1,024 elements | 939.0 | 403.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 750.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 435.5 | 186.6 | 2.33× faster |
| integer greater | 3 elements, int64 | 433.9 | 185.8 | 2.34× faster |
| ceil | 3 elements | 400.8 | 171.6 | 2.34× faster |
| rint | 3 elements | 392.5 | 167.5 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 473.7 | 201.9 | 2.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,740.0 | 740.0 | 2.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| reshape | 1,024 elements | 720.5 | 306.0 | 2.35× faster |
| integer not equal | 3 elements, int64 | 440.2 | 186.8 | 2.36× faster |
| integer less equal | 3 elements, int64 | 434.4 | 183.9 | 2.36× faster |
| isinf | 3 elements | 465.5 | 197.0 | 2.36× faster |
| Output reuse: sin | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,100.0 | 465.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 3,000.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: equal | 512 × 3, float64 | 900.0 | 380.0 | 2.37× faster |
| bitwise and | 3 elements | 424.1 | 178.9 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 684.8 | 288.0 | 2.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 340.0 | 2.38× faster |
| integer less | 3 elements, int64 | 434.8 | 182.4 | 2.38× faster |
| sqrt out | 8 elements | 430.0 | 180.0 | 2.39× faster |
| Output reuse: amax | 512 × 3, float64 | 16,345.0 | 6,815.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| rint | 1,024 elements | 738.0 | 307.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| bitwise xor | 3 elements | 425.6 | 176.8 | 2.41× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,650.0 | 1,100.0 | 2.41× faster |
| Arguments: searchsorted right | 512 elements | 1,060.0 | 440.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| logical and | 3 elements | 419.5 | 173.7 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| integer equal | 3 elements, int64 | 447.7 | 184.8 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,650.0 | 2.42× faster |
| floor | 3 elements | 389.6 | 160.6 | 2.43× faster |
| equal | 3 elements | 430.9 | 177.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 8,400.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,550.0 | 8,450.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,900.0 | 5,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| floor divide | 1,024 elements | 15,015.5 | 6,159.6 | 2.44× faster |
| frombuffer | 1,024 elements | 268.5 | 110.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| copysign | 3 elements | 423.0 | 173.0 | 2.45× faster |
| frombuffer | 3 elements | 269.0 | 110.0 | 2.45× faster |
| less equal | 3 elements | 449.5 | 183.2 | 2.45× faster |
| not equal | 3 elements | 431.2 | 175.7 | 2.45× faster |
| greater | 3 elements | 433.4 | 176.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 455.3 | 184.9 | 2.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,140.0 | 1,680.0 | 2.46× faster |
| isfinite | 3 elements | 464.0 | 188.0 | 2.47× faster |
| hypot | 3 elements | 430.5 | 174.3 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 170.0 | 2.47× faster |
| greater equal | 3 elements | 433.9 | 175.5 | 2.47× faster |
| integer equal | 1,024 elements, int64 | 768.8 | 310.4 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,700.0 | 2.48× faster |
| less | 3 elements | 431.9 | 174.0 | 2.48× faster |
| Output reuse: not equal | 512 × 3, float64 | 920.0 | 370.0 | 2.49× faster |
| integer not equal | 1,024 elements, int64 | 798.7 | 320.7 | 2.49× faster |
| around.decimals | 3 elements | 2,410.0 | 965.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 520.0 | 2.50× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 380.0 | 2.50× faster |
| Output reuse: amin | 512 × 3, float64 | 16,100.0 | 6,440.0 | 2.50× faster |
| integer operator.less | 1,024 elements, int64 | 824.2 | 328.4 | 2.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,900.0 | 2,350.0 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 10,550.0 | 2.53× faster |
| shape | 1,024 elements | 228.0 | 90.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,800.0 | 7,000.0 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 2,100.0 | 2.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,605.0 | 630.0 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 461.8 | 181.1 | 2.55× faster |
| transpose | 16 × 64 | 399.5 | 156.5 | 2.55× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,122.5 | 439.5 | 2.55× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,810.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| logical not | 1,024 elements | 1,160.4 | 453.9 | 2.56× faster |
| round.decimals | 3 elements | 2,451.0 | 957.5 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| reshape | 3 elements | 738.0 | 288.0 | 2.56× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 230.0 | 2.57× faster |
| logical or | 1,024 elements | 1,552.5 | 604.9 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| nanmax | 1,024 elements, finite/NaN | 3,183.5 | 1,236.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,050.0 | 10,500.0 | 2.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,160.0 | 450.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 7,900.0 | 2.58× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 375.0 | 2.59× faster |
| isnan | 1,024 elements | 760.5 | 294.0 | 2.59× faster |
| signbit | 3 elements | 469.5 | 181.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,850.0 | 6,900.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 45,618.5 | 17,581.5 | 2.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 444.7 | 171.0 | 2.60× faster |
| operator.left shift | 3 elements | 487.4 | 187.4 | 2.60× faster |
| squeeze | 1 × 16 × 64 | 385.0 | 148.0 | 2.60× faster |
| shape | 3 elements | 234.5 | 90.0 | 2.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 859.6 | 329.4 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| squared length | 1,024 elements | 902.5 | 345.6 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 650.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| arccos | 3 elements | 396.9 | 151.6 | 2.62× faster |
| transpose | 1 × 3 | 402.0 | 153.5 | 2.62× faster |
| operator.right shift | 3 elements | 487.8 | 186.2 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,950.0 | 9,900.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 6,900.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,650.0 | 10,150.0 | 2.63× faster |
| nonzero | 3 elements | 584.0 | 222.0 | 2.63× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,920.5 | 1,109.5 | 2.63× faster |
| integer operator.less equal | 1,024 elements, int64 | 873.3 | 331.7 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 7,700.0 | 2.64× faster |
| maximum | 3 elements | 435.9 | 165.3 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,500.0 | 10,800.0 | 2.64× faster |
| integer operator.greater | 1,024 elements, int64 | 874.0 | 331.1 | 2.64× faster |
| operator.floordiv | 3 elements | 509.8 | 193.1 | 2.64× faster |
| sin | 3 elements | 382.7 | 144.6 | 2.65× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| inner | 1,024 elements | 1,087.0 | 410.0 | 2.65× faster |
| result type | 3 elements | 211.7 | 79.8 | 2.65× faster |
| atleast 1d | 1,024 elements | 301.0 | 113.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,400.0 | 9,900.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 450.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| result type | 1,024 elements | 211.6 | 79.3 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 9,800.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,150.0 | 2,300.0 | 2.67× faster |
| logical xor | 1,024 elements | 2,066.3 | 772.7 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 2,000.0 | 2.68× faster |
| Output reuse: ceil | 8 × 3, float64 | 455.0 | 170.0 | 2.68× faster |
| tan | 3 elements | 396.5 | 148.0 | 2.68× faster |
| Array method: copy | 1,024 elements | 545.4 | 203.2 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 463.2 | 172.4 | 2.69× faster |
| atleast 1d | 3 elements | 301.5 | 112.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| minimum | 3 elements | 442.4 | 164.2 | 2.69× faster |
| bitwise invert | 3 elements | 381.7 | 141.6 | 2.70× faster |
| integer minimum | 3 elements, int64 | 438.5 | 162.5 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,680.0 | 990.0 | 2.71× faster |
| invert | 3 elements | 383.5 | 141.4 | 2.71× faster |
| cos | 3 elements | 386.4 | 142.4 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 2,000.0 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| fmin | 3 elements | 487.0 | 178.5 | 2.73× faster |
| fmax | 3 elements | 456.0 | 167.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,900.0 | 9,850.0 | 2.73× faster |
| integer subtract | 1,024 elements, int64 | 1,105.2 | 404.5 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 405.3 | 147.8 | 2.74× faster |
| integer maximum | 3 elements, int64 | 441.2 | 160.7 | 2.75× faster |
| bincount | 3 elements | 422.0 | 153.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| copy | 3 elements | 554.5 | 201.5 | 2.75× faster |
| Arguments: interp period | 512 elements | 20,780.0 | 7,550.0 | 2.75× faster |
| bitwise not | 3 elements | 389.5 | 141.5 | 2.75× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,140.0 | 1,500.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: sign | 512 × 3, float64 | 1,550.0 | 560.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,950.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,550.0 | 2,000.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| atleast 2d | 3 elements | 556.0 | 200.0 | 2.78× faster |
| where(condition): 2d | 512 × 2 | 7,415.0 | 2,665.0 | 2.78× faster |
| diagonal | 32 × 32 | 694.5 | 249.5 | 2.78× faster |
| Array method: flatten | 1,024 elements | 561.5 | 201.7 | 2.78× faster |
| square | 1,024 elements | 827.0 | 297.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| concatenate | 1,024 elements | 1,329.5 | 477.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| atleast 2d | 1,024 elements | 556.5 | 199.0 | 2.80× faster |
| squared distance | 1,024 elements | 1,932.8 | 690.6 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| count nonzero | 3 elements | 309.5 | 110.5 | 2.80× faster |
| integer abs | 3 elements, int64 | 400.5 | 142.7 | 2.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| sign | 3 elements | 398.0 | 141.4 | 2.81× faster |
| integer operator.negative | 1,024 elements, int64 | 743.6 | 264.1 | 2.82× faster |
| integer operator.remainder | 3 elements, int64 | 511.2 | 181.5 | 2.82× faster |
| Array protocol: contains | 1,024 int64 elements | 2,170.8 | 769.0 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,850.0 | 7,000.0 | 2.84× faster |
| unravel index | 3 elements | 920.0 | 324.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,900.0 | 2.84× faster |
| operator.xor | 3 elements | 493.0 | 173.0 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,000.0 | 2.85× faster |
| Output reuse: multiply | 8 × 3, float64 | 730.0 | 255.0 | 2.86× faster |
| integer positive | 3 elements, int64 | 400.5 | 139.7 | 2.87× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,120.0 | 390.0 | 2.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 469.0 | 163.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,050.0 | 2,100.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 490.0 | 170.0 | 2.88× faster |
| diagonal | 1 × 3 | 720.0 | 249.5 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| positive | 3 elements | 384.6 | 133.1 | 2.89× faster |
| integer operator.power | 3 elements, int64 | 472.9 | 163.6 | 2.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,240.0 | 1,810.0 | 2.90× faster |
| interp.unordered | 1,024 elements | 37,732.0 | 13,024.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 466.3 | 159.3 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,100.0 | 1,400.0 | 2.93× faster |
| 3D vector absolute value | pre-existing rows | 402.6 | 137.4 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 480.4 | 163.9 | 2.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| integer operator.less equal | 3 elements, int64 | 470.6 | 160.4 | 2.93× faster |
| operator.divmod | 3 elements | 1,404.1 | 478.3 | 2.94× faster |
| integer operator.less | 3 elements, int64 | 465.4 | 158.5 | 2.94× faster |
| integer operator.greater | 3 elements, int64 | 469.2 | 159.7 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 710.0 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 838.7 | 284.7 | 2.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 370.0 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| integer operator.equal | 1,024 elements, int64 | 831.6 | 281.9 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 485.9 | 164.6 | 2.95× faster |
| integer divmod | 3 elements, int64 | 1,326.2 | 448.2 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,600.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 1,800.0 | 2.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,800.0 | 2.97× faster |
| absolute | 3 elements | 390.8 | 131.2 | 2.98× faster |
| integer operator.equal | 3 elements, int64 | 474.3 | 159.2 | 2.98× faster |
| flip | 3 elements | 452.0 | 151.0 | 2.99× faster |
| add | 1,024 elements | 785.4 | 262.2 | 3.00× faster |
| divide | 3 elements | 418.8 | 139.7 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,950.0 | 650.0 | 3.00× faster |
| true divide | 3 elements | 421.0 | 140.3 | 3.00× faster |
| integer operator.not equal | 3 elements, int64 | 473.8 | 157.5 | 3.01× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,205.0 | 400.0 | 3.01× faster |
| abs | 3 elements | 397.4 | 131.9 | 3.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,015.0 | 1,000.0 | 3.02× faster |
| flip | 1,024 elements | 476.5 | 158.0 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 416.6 | 138.1 | 3.02× faster |
| integer absolute | 3 elements, int64 | 397.4 | 131.6 | 3.02× faster |
| empty like | 1,024 elements | 514.0 | 169.5 | 3.03× faster |
| Array method: all | 1,024 elements | 2,546.6 | 839.2 | 3.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,460.0 | 1,140.0 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| random.rand | 1,024 elements | 6,864.0 | 2,248.5 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,575.0 | 2,150.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 1,600.0 | 3.06× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,460.0 | 3,085.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| sqrt | 3 elements | 380.0 | 123.7 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,310.0 | 750.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,100.0 | 3.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,419.9 | 459.3 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| bitwise and | 1,024 elements | 1,032.4 | 332.3 | 3.11× faster |
| column stack | 3 elements | 2,177.5 | 700.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,250.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,250.0 | 3.12× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,530.0 | 490.0 | 3.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 552.0 | 176.5 | 3.13× faster |
| negative | 3 elements | 397.3 | 126.9 | 3.13× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,570.0 | 820.0 | 3.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,475.0 | 470.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| frombuffer.offset | 3 elements | 544.5 | 173.0 | 3.15× faster |
| Output reuse: divide | 8 × 3, float64 | 725.0 | 230.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| Array method: min | 3 elements | 696.7 | 220.8 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 1,900.0 | 3.16× faster |
| unique: return counts | 512 elements | 14,800.0 | 4,685.0 | 3.16× faster |
| logical not | 3 elements | 390.8 | 123.6 | 3.16× faster |
| vecdot | 1,024 elements | 899.0 | 284.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 760.0 | 240.0 | 3.17× faster |
| array equal | 3 elements | 1,590.0 | 501.0 | 3.17× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,650.0 | 4,300.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| bool | scalar 3 | 272.0 | 85.5 | 3.18× faster |
| bool | scalar 1,024 | 272.0 | 85.5 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,450.0 | 770.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| fmin.different | 3 elements | 433.5 | 136.0 | 3.19× faster |
| round.decimals | 1,024 elements | 3,790.0 | 1,188.5 | 3.19× faster |
| around.decimals | 1,024 elements | 3,865.0 | 1,212.0 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,495.0 | 780.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| integer operator.negative | 3 elements, int64 | 417.1 | 130.2 | 3.20× faster |
| Array method: prod | 3 elements | 702.0 | 218.5 | 3.21× faster |
| integer operator.invert | 3 elements, int64 | 409.9 | 127.5 | 3.21× faster |
| arange | 3 elements | 444.4 | 138.2 | 3.22× faster |
| argmin | 1,024 elements | 1,306.0 | 406.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.0 | 1,100.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 2,260.0 | 700.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 3,900.0 | 3.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 4,300.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,850.0 | 1,500.0 | 3.23× faster |
| sort | 3 elements, non-monotonic | 954.0 | 294.5 | 3.24× faster |
| nanmin | 1,024 elements, finite/NaN | 3,162.5 | 975.5 | 3.24× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,595.0 | 800.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| Array method: max | 3 elements | 711.5 | 218.1 | 3.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,550.0 | 1,700.0 | 3.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,181.1 | 361.7 | 3.27× faster |
| bitwise xor | 1,024 elements | 1,083.0 | 331.6 | 3.27× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,075.0 | 940.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,200.0 | 3.29× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,515.0 | 460.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,700.0 | 3.30× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,485.0 | 2,270.0 | 3.30× faster |
| operator.divmod | 1,024 elements | 9,719.0 | 2,946.7 | 3.30× faster |
| diag | 3 elements | 1,169.5 | 354.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| integer divmod | 1,024 elements, int64 | 9,617.1 | 2,909.5 | 3.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,300.0 | 3.31× faster |
| copy | 1,024 elements | 883.5 | 266.5 | 3.32× faster |
| vstack | 1,024 elements | 3,088.5 | 931.5 | 3.32× faster |
| divmod | 1,024 elements | 14,004.5 | 4,223.3 | 3.32× faster |
| array equal | 1,024 elements | 2,264.5 | 682.5 | 3.32× faster |
| Arguments: fromiter count | 512 Python integers | 8,810.0 | 2,655.0 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,900.0 | 3.32× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,130.0 | 340.0 | 3.32× faster |
| linspace: dtype=bool | 512 samples | 8,420.0 | 2,530.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,200.0 | 660.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| eye | 32 × 32 | 1,632.0 | 489.0 | 3.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,120.0 | 635.0 | 3.34× faster |
| 3D vector unary plus | pre-existing rows | 426.3 | 127.5 | 3.34× faster |
| diag | 32 elements | 1,541.5 | 461.0 | 3.34× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 290.0 | 3.34× faster |
| squeeze | 1 × 3 | 358.5 | 107.0 | 3.35× faster |
| integer operator.absolute | 3 elements, int64 | 411.1 | 122.5 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: invert | 512 × 3, int64 | 1,245.0 | 370.0 | 3.36× faster |
| vstack | 3 elements | 2,367.0 | 703.0 | 3.37× faster |
| linspace: retstep=True | 512 samples | 6,770.0 | 2,010.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| isclose | 1,024 elements | 18,815.0 | 5,567.5 | 3.38× faster |
| moveaxis | 16 × 64 | 2,352.0 | 695.5 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,675.0 | 790.0 | 3.39× faster |
| fliplr | 3 elements | 423.5 | 125.0 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector unary plus | pre-existing rows | 427.0 | 125.9 | 3.39× faster |
| Array method: sum | 1,024 elements | 964.3 | 284.1 | 3.39× faster |
| bitwise or | 1,024 elements | 1,165.0 | 343.1 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,600.0 | 3.41× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,572.0 | 9,264.4 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,332.0 | 684.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.0 | 4,300.0 | 3.42× faster |
| Arguments: index range | 512 × 3, float64 | 30,745.0 | 8,985.0 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,335.0 | 390.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| Array method: prod | 1,024 elements | 1,764.5 | 513.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 740.0 | 215.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| integer operator.positive | 3 elements, int64 | 423.3 | 122.4 | 3.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,660.0 | 480.0 | 3.46× faster |
| 2D vector negation | pre-existing rows | 441.7 | 127.5 | 3.46× faster |
| random.uniform | 1,024 elements | 8,785.5 | 2,536.0 | 3.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,500.0 | 3.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,840.0 | 530.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 3,600.0 | 3.47× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 950.0 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 948.4 | 273.0 | 3.47× faster |
| fromiter | 1,024 elements | 16,821.5 | 4,841.5 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 987.3 | 284.1 | 3.48× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 990.2 | 284.4 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,700.0 | 3.49× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,465.0 | 420.0 | 3.49× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,500.0 | 430.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,250.0 | 3,500.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 1,300.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,600.0 | 1,600.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,179.1 | 2,336.7 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 947.4 | 270.2 | 3.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,500.0 | 4,700.0 | 3.51× faster |
| array equiv | 3 elements | 2,150.5 | 612.5 | 3.51× faster |
| array equiv | 1,024 elements | 2,336.0 | 663.0 | 3.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| ptp | 1,024 elements | 3,051.0 | 862.5 | 3.54× faster |
| Output reuse: copysign | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 984.4 | 277.4 | 3.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,100.0 | 2,000.0 | 3.55× faster |
| diff | 3 elements | 1,958.0 | 551.0 | 3.55× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,025.1 | 288.4 | 3.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,350.0 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,735.0 | 1,050.0 | 3.56× faster |
| integer add | 1,024 elements, int64 | 1,124.8 | 316.2 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 31,991.0 | 8,992.3 | 3.56× faster |
| bincount | 1,024 elements | 1,524.5 | 428.5 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| divmod | 3 elements | 1,125.4 | 315.0 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 1,030.0 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 987.0 | 275.7 | 3.58× faster |
| operator.xor | 1,024 elements | 1,189.5 | 331.8 | 3.58× faster |
| random.rand | 3 elements | 643.0 | 179.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,060.0 | 850.0 | 3.60× faster |
| integer multiply | 1,024 elements, int64 | 1,185.6 | 328.8 | 3.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 4,200.0 | 3.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 760.0 | 210.0 | 3.62× faster |
| Output reuse: minimum | 8 × 3, float64 | 760.0 | 210.0 | 3.62× faster |
| where | 1,024 elements | 2,509.1 | 693.0 | 3.62× faster |
| operator.floordiv | 1,024 elements | 8,512.0 | 2,348.8 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,950.0 | 4,400.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| ix  | 1,024 elements | 2,082.1 | 574.2 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,031.4 | 284.0 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,000.1 | 275.3 | 3.63× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,485.0 | 2,060.0 | 3.63× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,580.0 | 1,260.0 | 3.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 1,100.0 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 362.5 | 99.5 | 3.64× faster |
| linspace: endpoint=False | 512 samples | 5,850.0 | 1,605.0 | 3.64× faster |
| Arguments: take clip | 8 × 3, float64 | 1,130.0 | 310.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,027.7 | 281.7 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 4,000.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,300.0 | 2,000.0 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,022.7 | 279.7 | 3.66× faster |
| sign | 1,024 elements | 1,532.2 | 418.0 | 3.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,171.7 | 319.4 | 3.67× faster |
| cumsum | 1,024 elements | 4,544.0 | 1,238.5 | 3.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,435.0 | 8,015.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,400.0 | 3.68× faster |
| Arguments: searchsorted right | 8 elements | 1,030.0 | 280.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| count nonzero | 1,024 elements | 1,067.5 | 289.5 | 3.69× faster |
| allclose | 1,024 elements | 20,881.0 | 5,662.5 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,012.3 | 274.5 | 3.69× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,025.7 | 278.1 | 3.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,600.0 | 2,600.0 | 3.69× faster |
| isneginf | 1,024 elements | 2,498.0 | 676.0 | 3.70× faster |
| bitwise invert | 1,024 elements | 999.2 | 270.4 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,400.0 | 2,000.0 | 3.70× faster |
| invert | 1,024 elements | 1,012.9 | 273.6 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| int64 | scalar 3 | 310.5 | 83.5 | 3.72× faster |
| int64 | scalar 1,024 | 318.0 | 85.5 | 3.72× faster |
| intp | scalar 1,024 | 318.0 | 85.5 | 3.72× faster |
| flatnonzero | 3 elements | 1,113.0 | 299.0 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,010.2 | 271.3 | 3.72× faster |
| distance | 1,024 elements | 2,745.6 | 734.6 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,250.0 | 3.74× faster |
| amax | 1,024 elements | 1,555.2 | 415.0 | 3.75× faster |
| ix  | 3 elements | 2,085.9 | 556.6 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| broadcast arrays | 3 elements | 1,275.0 | 339.5 | 3.76× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,150.0 | 4,300.0 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,440.0 | 3,575.0 | 3.76× faster |
| intp | scalar 3 | 318.0 | 84.5 | 3.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,400.0 | 1,700.0 | 3.76× faster |
| 3D vector negation | pre-existing rows | 451.0 | 119.6 | 3.77× faster |
| broadcast arrays | 1,024 elements | 1,280.5 | 339.5 | 3.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,170.0 | 310.0 | 3.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,680.0 | 445.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| bitwise not | 1,024 elements | 1,028.6 | 272.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,300.0 | 1,400.0 | 3.79× faster |
| rollaxis | 1 × 3 | 710.0 | 187.5 | 3.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.0 | 4,000.0 | 3.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,900.0 | 3.79× faster |
| trace | 32 × 32 | 1,235.5 | 326.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: equal | 8 × 3, float64 | 760.0 | 200.0 | 3.80× faster |
| Output reuse: greater equal | 8 × 3, float64 | 760.0 | 200.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,550.0 | 3,300.0 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,370.0 | 360.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 2,600.0 | 3.81× faster |
| stack | 1,024 elements | 3,099.0 | 813.2 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,032.4 | 270.8 | 3.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,211.8 | 317.7 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,950.0 | 2,600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,900.0 | 4,400.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 2,600.0 | 3.85× faster |
| Array method: any | 3 elements | 1,410.5 | 366.5 | 3.85× faster |
| Output reuse: less | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 200.0 | 3.85× faster |
| Array protocol: iter | 3 int64 elements | 597.2 | 155.1 | 3.85× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 5,500.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,950.0 | 3,100.0 | 3.85× faster |
| degrees | 1,024 elements | 1,978.2 | 512.9 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 1,800.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 610.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,625.0 | 1,450.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| rad2deg | 1,024 elements | 1,980.4 | 509.6 | 3.89× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,205.0 | 310.0 | 3.89× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,168.0 | 300.4 | 3.89× faster |
| identity | 2 × 2 | 1,644.0 | 422.0 | 3.90× faster |
| Output reuse: less equal | 8 × 3, float64 | 760.0 | 195.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,650.0 | 3,500.0 | 3.90× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,795.0 | 460.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,500.0 | 3.91× faster |
| unique: return index | 512 elements | 17,490.0 | 4,465.0 | 3.92× faster |
| amin | 1,024 elements | 1,542.3 | 393.7 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,150.0 | 3,100.0 | 3.92× faster |
| identity | 32 × 32 | 2,131.5 | 542.0 | 3.93× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,860.0 | 980.0 | 3.94× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,380.0 | 350.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: greater | 8 × 3, float64 | 750.0 | 190.0 | 3.95× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,485.0 | 375.0 | 3.96× faster |
| Output reuse: stack | 8 × 3, float64 | 2,615.0 | 660.0 | 3.96× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 340.0 | 3.97× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,085.0 | 1,280.0 | 3.97× faster |
| 2D vector addition | existing row, tuple as right operand | 775.4 | 194.9 | 3.98× faster |
| eye | 2 × 2 | 1,520.5 | 381.5 | 3.99× faster |
| take | 3 elements | 1,009.5 | 253.0 | 3.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 3,600.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 750.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 190.0 | 4.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 190.0 | 4.00× faster |
| arange | 1,024 elements | 812.2 | 202.9 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 988.0 | 246.8 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 5,100.0 | 4.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 805.0 | 200.0 | 4.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,950.0 | 5,200.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 1,500.0 | 4.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 5,200.0 | 4.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 5,200.0 | 4.04× faster |
| determinant | 32 × 32 | 10,928.0 | 2,705.2 | 4.04× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 680.0 | 4.04× faster |
| integer operator.add | 1,024 elements, int64 | 1,176.5 | 290.8 | 4.05× faster |
| clip | 1,024 elements | 2,795.5 | 689.6 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| fliplr | 1,024 elements | 499.5 | 123.0 | 4.06× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,300.0 | 320.0 | 4.06× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,360.0 | 580.0 | 4.07× faster |
| full | 3 elements | 819.0 | 201.0 | 4.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,590.0 | 390.0 | 4.08× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,590.0 | 390.0 | 4.08× faster |
| rollaxis | 16 × 64 | 758.5 | 186.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,250.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,250.0 | 4.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 890.1 | 218.1 | 4.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,320.0 | 1,300.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,150.0 | 3,700.0 | 4.09× faster |
| Output reuse: round | 512 × 3, float64 | 1,680.0 | 410.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,050.0 | 500.0 | 4.10× faster |
| trace | 1 × 3 | 1,187.0 | 289.5 | 4.10× faster |
| positive | 1,024 elements | 809.8 | 197.4 | 4.10× faster |
| 3D vector addition | existing row, tuple as right operand | 813.0 | 197.9 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 3,600.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,020.0 | 490.0 | 4.12× faster |
| searchsorted | 1,024 elements | 15,263.5 | 3,701.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,300.0 | 800.0 | 4.12× faster |
| integer operator.invert | 1,024 elements, int64 | 1,060.1 | 256.6 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 773.1 | 187.1 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 5,250.0 | 4.13× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,770.0 | 670.0 | 4.13× faster |
| linalg.det | 32 × 32 | 11,249.0 | 2,716.7 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,900.0 | 1,180.0 | 4.15× faster |
| ravel multi index | 3 elements | 1,086.0 | 261.5 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,600.0 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| copysign | 1,024 elements | 2,802.5 | 672.0 | 4.17× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 170.0 | 4.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,350.0 | 800.0 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 769.9 | 183.4 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,616.5 | 384.5 | 4.20× faster |
| meshgrid | two 32-element vectors | 12,657.0 | 3,008.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 190.0 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as right operand | 781.2 | 185.5 | 4.21× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 1,400.0 | 4.21× faster |
| cross | 1,024 × 3 | 25,976.0 | 6,162.8 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 774.7 | 183.6 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 793.7 | 188.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,600.0 | 4.22× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,835.0 | 1,380.0 | 4.23× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,373.5 | 797.5 | 4.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| Output reuse: sum | 512 × 3, float64 | 7,405.0 | 1,750.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,250.0 | 4.24× faster |
| 2D vector addition | existing row, tuple as left operand | 775.4 | 182.8 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 800.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 850.0 | 200.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 814.6 | 190.8 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,615.5 | 841.5 | 4.30× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,300.0 | 4.30× faster |
| Arguments: take clip | 512 × 3, float64 | 6,200.0 | 1,440.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,550.0 | 1,750.0 | 4.31× faster |
| integer true divide | 3 elements, int64 | 1,024.6 | 237.4 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,250.0 | 4.32× faster |
| diff | 1,024 elements | 2,834.0 | 655.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,100.0 | 5,100.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 814.8 | 187.8 | 4.34× faster |
| Output reuse: prod | 512 × 3, float64 | 6,725.0 | 1,550.0 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 826.1 | 189.8 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,850.0 | 1,800.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 811.2 | 185.8 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| integer divide | 3 elements, int64 | 1,027.9 | 234.9 | 4.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,900.0 | 5,000.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,422.5 | 324.5 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,500.0 | 4,900.0 | 4.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,000.0 | 5,000.0 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,450.0 | 5,100.0 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,250.0 | 5,500.0 | 4.41× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 2,200.0 | 4.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 5,000.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.0 | 5,000.0 | 4.42× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,360.0 | 760.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,100.0 | 4.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 5,100.0 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 831.4 | 187.6 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,200.0 | 5,000.0 | 4.44× faster |
| stack | 3 elements | 2,263.3 | 508.8 | 4.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 5,100.0 | 4.45× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,465.0 | 1,675.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,800.0 | 4.46× faster |
| 3D vector addition | existing row, tuple as left operand | 817.9 | 183.3 | 4.46× faster |
| vecdot | 3 elements | 797.0 | 178.5 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| full like | 3 elements | 1,151.0 | 257.5 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,400.0 | 5,450.0 | 4.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,850.0 | 5,100.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,850.0 | 1,750.0 | 4.49× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,470.0 | 1,440.0 | 4.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 817.7 | 181.9 | 4.50× faster |
| expand dims | 3 elements | 1,461.0 | 325.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,825.0 | 850.0 | 4.50× faster |
| in-place left shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| outer | 1,024 elements | 15,809.0 | 3,510.5 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,070.0 | 1,120.0 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| linspace: dtype=int64 | 512 samples | 19,035.0 | 4,195.0 | 4.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 799.9 | 176.1 | 4.54× faster |
| integer positive | 1,024 elements, int64 | 944.1 | 207.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,300.0 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 500.0 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,000.0 | 4.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,180.0 | 690.0 | 4.61× faster |
| broadcast to | 3 elements | 2,268.0 | 491.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| isposinf | 1,024 elements | 3,156.0 | 681.5 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,900.0 | 4,700.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 750.0 | 4.67× faster |
| Array method: mean | 1,024 elements | 2,551.0 | 546.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,400.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 28,945.0 | 6,160.0 | 4.70× faster |
| broadcast to | 1,024 elements | 2,361.5 | 502.5 | 4.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,090.0 | 2,140.0 | 4.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,480.0 | 2,220.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| interp.unordered | 3 elements | 1,113.5 | 235.5 | 4.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,325.0 | 490.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,220.0 | 5,940.0 | 4.75× faster |
| all | 1,024 elements | 3,364.5 | 707.9 | 4.75× faster |
| interp | 3 elements | 987.0 | 207.5 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| prod | 1,024 elements | 2,558.5 | 536.0 | 4.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,270.0 | 1,730.0 | 4.78× faster |
| broadcast shapes | 1,024 elements | 1,310.0 | 274.0 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,300.0 | 4,650.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,300.0 | 4.81× faster |
| nonzero | 1,024 elements | 4,530.5 | 941.5 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,150.0 | 4,600.0 | 4.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,400.0 | 5,050.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| Output reuse: std | 512 × 3, float64 | 30,075.0 | 6,190.0 | 4.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,200.0 | 4.86× faster |
| searchsorted | 3 elements | 990.5 | 203.0 | 4.88× faster |
| Arguments: var correction | 512 × 3, float64 | 28,795.0 | 5,900.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| full like | 1,024 elements | 1,467.5 | 300.0 | 4.89× faster |
| full | 1,024 elements | 1,150.0 | 235.0 | 4.89× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,201.5 | 650.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,910.0 | 6,055.0 | 4.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,660.0 | 740.0 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 1,900.0 | 4.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,450.0 | 4.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,550.0 | 4,550.0 | 4.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,010.0 | 5,850.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| integer operator.positive | 1,024 elements, int64 | 930.0 | 186.8 | 4.98× faster |
| around | 1,024 elements | 1,540.5 | 308.5 | 4.99× faster |
| repeat | 3 elements | 997.0 | 199.5 | 5.00× faster |
| broadcast shapes | 3 elements | 1,337.0 | 267.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,500.0 | 900.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| matmul | 3 elements | 955.9 | 190.5 | 5.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,965.0 | 1,585.0 | 5.03× faster |
| flatnonzero | 1,024 elements | 4,988.5 | 989.5 | 5.04× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 98,855.0 | 19,575.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,030.0 | 1,970.0 | 5.09× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,845.0 | 1,540.0 | 5.09× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,740.0 | 1,910.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,600.0 | 900.0 | 5.11× faster |
| Array method: mean | 3 elements | 2,037.0 | 398.5 | 5.11× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 2,400.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,550.0 | 300.0 | 5.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| Arguments: std correction | 512 × 3, float64 | 29,860.0 | 5,750.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Array protocol: repr | 1,024 int64 elements | 31,570.0 | 6,047.3 | 5.22× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,925.0 | 560.0 | 5.22× faster |
| hstack | 1,024 elements | 2,322.7 | 442.5 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 400.0 | 5.25× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 510.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| integer operator.matmul | 3 elements, int64 | 903.4 | 171.3 | 5.27× faster |
| round | 1,024 elements | 1,542.4 | 291.2 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,950.0 | 744.5 | 5.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,900.0 | 1,300.0 | 5.31× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,670.0 | 690.0 | 5.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,800.0 | 5.32× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,800.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,850.0 | 2,400.0 | 5.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,040.0 | 940.0 | 5.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,520.0 | 470.0 | 5.36× faster |
| hypot | 1,024 elements | 5,214.4 | 972.5 | 5.36× faster |
| fabs | 1,024 elements | 2,816.5 | 525.0 | 5.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,300.0 | 800.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,100.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 1,700.0 | 5.41× faster |
| meshgrid | two 3-element vectors | 11,329.5 | 2,092.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,250.0 | 4,100.0 | 5.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 1,750.0 | 5.43× faster |
| integer operator.true divide | 3 elements, int64 | 1,025.3 | 188.4 | 5.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,900.0 | 2,000.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: stack | 512 × 3, float64 | 7,760.0 | 1,410.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,300.0 | 4,050.0 | 5.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 4,100.0 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,000.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,700.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,700.0 | 4,100.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,650.0 | 1,200.0 | 5.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,830.0 | 870.0 | 5.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| sum | 1,024 elements | 1,646.9 | 293.3 | 5.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,880.0 | 1,225.0 | 5.62× faster |
| argmin | 3 elements | 1,044.0 | 185.0 | 5.64× faster |
| argmax | 3 elements | 1,025.0 | 181.5 | 5.65× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,835.0 | 1,030.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,695.0 | 2,240.0 | 5.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,420.0 | 250.0 | 5.68× faster |
| right shift | 1,024 elements | 1,881.4 | 331.2 | 5.68× faster |
| Arguments: unique equal nan | 512 elements | 14,195.0 | 2,495.0 | 5.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,690.0 | 1,000.0 | 5.69× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,764.5 | 660.5 | 5.70× faster |
| zeros like: dtype=bool | 8 elements | 1,370.0 | 240.0 | 5.71× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,000.0 | 2,800.0 | 5.71× faster |
| Output reuse: round | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| random.randint | 1,024 elements | 11,650.5 | 2,034.0 | 5.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,800.0 | 5.75× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,925.0 | 11,620.0 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,250.0 | 1,600.0 | 5.78× faster |
| Array method: sum | 3 elements | 669.0 | 115.6 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 500.0 | 5.80× faster |
| interp | 1,024 elements | 7,824.5 | 1,348.5 | 5.80× faster |
| array split | 1,024 elements | 6,589.5 | 1,134.5 | 5.81× faster |
| left shift | 1,024 elements | 1,586.2 | 272.8 | 5.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 2,800.0 | 5.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,745.0 | 13,005.0 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 1,261.0 | 215.5 | 5.85× faster |
| Array method: all | 3 elements | 1,370.5 | 234.2 | 5.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,800.0 | 5.86× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,865.0 | 1,000.0 | 5.87× faster |
| split | 3 elements | 6,341.5 | 1,081.0 | 5.87× faster |
| split | 1,024 elements | 7,272.0 | 1,239.5 | 5.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,640.0 | 790.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 1,600.0 | 5.88× faster |
| take | 1,024 elements | 4,383.0 | 745.5 | 5.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 900.0 | 5.89× faster |
| indices | 32 × 32 | 3,998.5 | 676.5 | 5.91× faster |
| 2D vector cross product | pre-existing rows | 492.4 | 83.3 | 5.91× faster |
| array split | 3 elements | 5,693.0 | 962.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 1,600.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,550.0 | 3,755.0 | 6.01× faster |
| where | 3 elements | 1,156.2 | 192.3 | 6.01× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,025.0 | 170.0 | 6.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 2,800.0 | 6.04× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,100.0 | 2,170.0 | 6.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,500.0 | 6.07× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,740.0 | 11,460.0 | 6.09× faster |
| ravel multi index | 1,024 elements | 6,046.5 | 987.5 | 6.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,760.0 | 775.0 | 6.14× faster |
| deg2rad | 1,024 elements | 1,967.6 | 319.7 | 6.15× faster |
| radians | 1,024 elements | 1,986.6 | 320.9 | 6.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,405.0 | 550.0 | 6.19× faster |
| operator.right shift | 1,024 elements | 2,040.6 | 329.3 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 1,082.5 | 174.5 | 6.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,760.0 | 1,250.0 | 6.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| operator.matmul | 3 elements | 896.5 | 143.5 | 6.25× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,655.0 | 2,180.0 | 6.26× faster |
| zeros like: dtype=float | 8 elements | 1,380.0 | 220.0 | 6.27× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| linspace: dtype=float64 | 512 samples | 14,890.0 | 2,360.0 | 6.31× faster |
| zeros like: dtype=int | 8 elements | 1,390.0 | 220.0 | 6.32× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,970.0 | 470.0 | 6.32× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,770.0 | 3,120.0 | 6.34× faster |
| zeros like: dtype=bool | 512 elements | 1,460.0 | 230.0 | 6.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,150.0 | 2,850.0 | 6.37× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,415.0 | 2,890.0 | 6.37× faster |
| array | 1,024 elements | 35,760.0 | 5,589.6 | 6.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 2,900.0 | 6.41× faster |
| operator.left shift | 1,024 elements | 1,746.3 | 270.7 | 6.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,850.0 | 900.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,990.0 | 460.0 | 6.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,495.0 | 3,150.0 | 6.51× faster |
| zeros like: dtype=int | 512 elements | 1,630.0 | 250.0 | 6.52× faster |
| zeros like: dtype=float | 512 elements | 1,630.0 | 250.0 | 6.52× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 2,900.0 | 6.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 900.0 | 6.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,700.0 | 6.56× faster |
| ones | 1,024 elements | 1,190.7 | 181.6 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,090.0 | 620.0 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,960.0 | 600.0 | 6.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,500.0 | 3,100.0 | 6.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,485.0 | 825.0 | 6.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,300.0 | 2,900.0 | 6.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,210.0 | 780.0 | 6.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,335.0 | 4,365.0 | 6.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,150.0 | 3,100.0 | 6.82× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,245.0 | 1,060.0 | 6.83× faster |
| Output reuse: mean | 512 × 3, float64 | 10,555.0 | 1,540.0 | 6.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,400.0 | 3,700.0 | 6.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,480.0 | 360.0 | 6.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,300.0 | 1,200.0 | 6.92× faster |
| argwhere | 1,024 elements | 7,295.0 | 1,052.0 | 6.93× faster |
| Output reuse: amin | 8 × 3, float64 | 2,430.0 | 350.0 | 6.94× faster |
| Output reuse: amax | 8 × 3, float64 | 2,430.0 | 350.0 | 6.94× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,700.0 | 6.96× faster |
| prod | 3 elements | 1,352.5 | 194.0 | 6.97× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,315.0 | 760.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 12,516.0 | 1,785.5 | 7.01× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,455.0 | 920.0 | 7.02× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,140.0 | 870.0 | 7.06× faster |
| Arguments: unique options | 512 elements | 33,475.0 | 4,730.0 | 7.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,500.0 | 1,200.0 | 7.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,500.0 | 1,200.0 | 7.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,740.0 | 3,490.0 | 7.09× faster |
| ones like | 3 elements | 1,336.5 | 188.5 | 7.09× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,330.0 | 750.0 | 7.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,790.0 | 250.0 | 7.16× faster |
| inner | 3 elements | 896.0 | 125.0 | 7.17× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,005.0 | 5,010.0 | 7.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,600.0 | 500.0 | 7.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,030.0 | 280.0 | 7.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,960.0 | 270.0 | 7.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,600.0 | 3,800.0 | 7.26× faster |
| indices | 2 × 2 | 2,516.5 | 345.5 | 7.28× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,540.0 | 620.0 | 7.32× faster |
| cos | 1,024 elements | 4,192.0 | 570.0 | 7.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 315,690.0 | 42,810.0 | 7.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,348.5 | 3,432.5 | 7.38× faster |
| sin | 1,024 elements | 4,161.3 | 561.1 | 7.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| round | 3 elements | 1,061.6 | 142.2 | 7.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,250.0 | 1,100.0 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,000.0 | 3,300.0 | 7.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,525.0 | 860.0 | 7.59× faster |
| Array method: any | 1,024 elements | 2,665.5 | 351.0 | 7.59× faster |
| Arguments: interp period | 8 elements | 10,865.0 | 1,430.0 | 7.60× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,523.0 | 2,305.5 | 7.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,310.0 | 435.0 | 7.61× faster |
| Output reuse: all | 8 × 3, float64 | 2,320.0 | 300.0 | 7.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: prod | 8 × 3, float64 | 2,095.0 | 270.0 | 7.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,400.0 | 7.76× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,700.0 | 3,300.0 | 7.79× faster |
| ones like | 1,024 elements | 1,815.5 | 232.5 | 7.81× faster |
| zeros like | 1,024 elements | 1,455.3 | 185.8 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,931.5 | 2,669.5 | 7.84× faster |
| ones | 3 elements | 909.3 | 115.9 | 7.85× faster |
| mean | 1,024 elements | 3,165.5 | 403.0 | 7.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| Output reuse: sum | 8 × 3, float64 | 2,225.0 | 280.0 | 7.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,635.0 | 2,470.0 | 7.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,250.0 | 900.0 | 8.06× faster |
| Output reuse: take | 8 × 3, float64 | 1,775.0 | 220.0 | 8.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,420.0 | 670.0 | 8.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 350.0 | 8.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,490.0 | 670.0 | 8.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,200.0 | 8.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,980.0 | 240.0 | 8.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,820.0 | 220.0 | 8.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,010.0 | 240.0 | 8.38× faster |
| cumsum | 3 elements | 1,735.0 | 207.0 | 8.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 1,800.0 | 8.39× faster |
| hstack | 3 elements | 1,613.0 | 191.7 | 8.41× faster |
| linspace | 1,024 elements | 6,617.4 | 785.8 | 8.42× faster |
| random.uniform | 3 elements | 1,907.5 | 225.5 | 8.46× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,470.0 | 410.0 | 8.46× faster |
| ptp | 3 elements | 2,638.0 | 311.5 | 8.47× faster |
| any | 3 elements | 2,175.0 | 256.5 | 8.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 170.0 | 8.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,335.0 | 3,780.0 | 8.55× faster |
| clip | 3 elements | 2,054.7 | 237.7 | 8.64× faster |
| zeros like | 3 elements | 1,125.2 | 129.9 | 8.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| repeat | 1,024 elements | 6,624.0 | 761.5 | 8.70× faster |
| unique: return index | 8 elements | 5,930.0 | 680.0 | 8.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,660.0 | 190.0 | 8.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 3D vector dot product | pre-existing rows | 720.0 | 81.5 | 8.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| dot | 3 elements | 699.5 | 78.7 | 8.89× faster |
| 2D vector dot product | pre-existing rows | 725.0 | 81.5 | 8.90× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,440.0 | 610.0 | 8.92× faster |
| isneginf | 3 elements | 1,590.0 | 177.5 | 8.96× faster |
| diagflat | 32 elements | 4,810.0 | 535.0 | 8.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| outer | 3 elements | 2,005.5 | 220.5 | 9.10× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,550.0 | 610.0 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,550.0 | 500.0 | 9.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,235.0 | 790.0 | 9.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,990.0 | 215.0 | 9.26× faster |
| linspace: dtype=float64 | 8 samples | 11,430.0 | 1,230.0 | 9.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| interp.periodic | 3 elements | 10,077.0 | 1,076.5 | 9.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,750.0 | 400.0 | 9.38× faster |
| amin | 3 elements | 1,310.9 | 139.2 | 9.42× faster |
| amax | 3 elements | 1,294.6 | 137.4 | 9.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| Output reuse: all | 512 × 3, float64 | 9,920.0 | 1,050.0 | 9.45× faster |
| linspace: dtype=int64 | 8 samples | 7,250.0 | 760.0 | 9.54× faster |
| std | 1,024 elements | 11,553.5 | 1,202.5 | 9.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,850.0 | 400.0 | 9.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 800.0 | 9.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,400.0 | 1,600.0 | 9.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: any | 8 × 3, float64 | 2,425.0 | 250.0 | 9.70× faster |
| tile | 1,024 elements | 3,296.5 | 339.5 | 9.71× faster |
| tan | 1,024 elements | 6,027.4 | 617.3 | 9.76× faster |
| var | 1,024 elements | 10,792.5 | 1,101.5 | 9.80× faster |
| diagflat | 3 elements | 4,328.0 | 437.0 | 9.90× faster |
| nansum | 1,024 elements, finite/NaN | 10,832.0 | 1,091.0 | 9.93× faster |
| cumprod | 3 elements | 1,480.2 | 149.0 | 9.93× faster |
| sum | 3 elements | 1,336.2 | 134.4 | 9.94× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,290.0 | 230.0 | 9.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 4,000.0 | 400.0 | 10.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,100.0 | 2,900.0 | 10.03× faster |
| Output reuse: take | 512 × 3, float64 | 6,265.0 | 620.0 | 10.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,700.0 | 10.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,210.0 | 2,175.0 | 10.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,960.0 | 2,240.0 | 10.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,615.0 | 5,550.0 | 10.38× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,100.0 | 2,800.0 | 10.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 1,400.0 | 10.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 1,400.0 | 10.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,480.0 | 5,510.0 | 10.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 1,700.0 | 10.47× faster |
| arccos | 1,024 elements | 6,505.9 | 616.9 | 10.55× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,660.0 | 440.0 | 10.59× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,340.0 | 220.0 | 10.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,890.0 | 270.0 | 10.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,465.0 | 5,640.0 | 10.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,950.0 | 1,300.0 | 10.73× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,730.0 | 440.0 | 10.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,060.0 | 470.0 | 10.77× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,620.0 | 5,890.0 | 10.80× faster |
| squared length | 3 elements | 767.4 | 70.8 | 10.84× faster |
| 3D vector squared length | pre-existing rows | 789.9 | 72.8 | 10.85× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,855.0 | 170.0 | 10.91× faster |
| mean | 3 elements | 2,588.5 | 237.0 | 10.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,995.0 | 5,460.0 | 10.99× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,715.0 | 5,590.0 | 11.04× faster |
| 2D vector squared length | pre-existing rows | 796.7 | 72.0 | 11.07× faster |
| linspace: retstep=True | 8 samples | 5,660.0 | 510.0 | 11.10× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,690.0 | 240.0 | 11.21× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,315.0 | 5,410.0 | 11.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,150.0 | 1,600.0 | 11.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,700.0 | 1,200.0 | 11.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,965.0 | 2,790.0 | 11.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,350.0 | 1,600.0 | 11.47× faster |
| unique: axis=0, return counts | 512 × 2 | 230,840.0 | 20,110.0 | 11.48× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,450.0 | 300.0 | 11.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,600.0 | 4,900.0 | 11.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,300.0 | 630.0 | 11.59× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 4,700.0 | 11.60× faster |
| unravel index | 1,024 elements | 15,018.0 | 1,282.5 | 11.71× faster |
| linspace: endpoint=False | 8 samples | 5,045.0 | 430.0 | 11.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,150.0 | 2,100.0 | 11.98× faster |
| isposinf | 3 elements | 2,116.0 | 176.0 | 12.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,500.0 | 1,200.0 | 12.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 1,300.0 | 12.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,200.0 | 12.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,650.0 | 1,200.0 | 12.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,900.0 | 1,300.0 | 12.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,950.0 | 400.0 | 12.37× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,720.0 | 300.0 | 12.40× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,890.5 | 791.5 | 12.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.0 | 400.0 | 12.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,680.0 | 290.0 | 12.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,100.0 | 2,200.0 | 12.77× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,455.0 | 265.0 | 13.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 28,550.0 | 2,170.0 | 13.16× faster |
| any | 1,024 elements | 3,390.5 | 256.0 | 13.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| unique: axis=0, return index | 512 × 2 | 256,405.0 | 19,350.0 | 13.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,950.0 | 900.0 | 13.28× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 26,700.0 | 2,000.0 | 13.35× faster |
| tile | 3 elements | 2,725.5 | 202.0 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| all | 3 elements | 2,090.1 | 151.9 | 13.76× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 27,600.0 | 2,000.0 | 13.80× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,890.0 | 280.0 | 13.89× faster |
| distance | 3 elements | 1,952.4 | 137.8 | 14.17× faster |
| linalg.norm | 3 elements | 1,316.0 | 92.4 | 14.24× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,025.0 | 4,460.0 | 14.36× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,095.0 | 4,460.0 | 14.37× faster |
| 3D vector distance | pre-existing rows | 2,025.8 | 140.9 | 14.38× faster |
| random.randint | 3 elements | 4,554.5 | 316.5 | 14.39× faster |
| 2D vector length (norm) | pre-existing rows | 1,348.5 | 93.4 | 14.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,975.0 | 2,000.0 | 14.49× faster |
| 2D vector distance | pre-existing rows | 2,021.6 | 138.9 | 14.55× faster |
| roll | 1,024 elements | 8,586.5 | 583.5 | 14.72× faster |
| 3D vector length (norm) | pre-existing rows | 1,405.0 | 95.3 | 14.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 84,315.0 | 5,710.0 | 14.77× faster |
| random.seed | seed value | 1,407.0 | 95.0 | 14.81× faster |
| squared distance | 3 elements | 1,281.3 | 86.2 | 14.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 300.0 | 15.00× faster |
| 3D vector squared distance | pre-existing rows | 1,334.4 | 88.6 | 15.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,605.0 | 4,030.0 | 15.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,850.0 | 900.0 | 15.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 900.0 | 15.44× faster |
| 2D vector squared distance | pre-existing rows | 1,326.9 | 85.9 | 15.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,205.0 | 3,960.0 | 15.46× faster |
| argwhere | 3 elements | 2,327.3 | 150.3 | 15.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,950.0 | 900.0 | 15.50× faster |
| determinant | 3 × 3 | 2,860.2 | 184.5 | 15.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,310.0 | 210.0 | 15.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 300.0 | 15.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 400.0 | 15.88× faster |
| linalg.det | 3 × 3 | 2,933.9 | 184.2 | 15.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,650.0 | 850.0 | 16.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 900.0 | 16.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,850.0 | 300.0 | 16.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,880.0 | 240.0 | 16.17× faster |
| Output reuse: mean | 8 × 3, float64 | 4,740.0 | 290.0 | 16.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,050.0 | 900.0 | 16.72× faster |
| linspace | 3 elements | 4,832.1 | 288.3 | 16.76× faster |
| Output reuse: var | 8 × 3, float64 | 11,625.0 | 690.0 | 16.85× faster |
| roll | 3 elements | 7,621.0 | 445.5 | 17.11× faster |
| linspace: dtype=bool | 8 samples | 10,520.0 | 610.0 | 17.25× faster |
| nanmax | 3 elements, finite/NaN | 2,743.5 | 159.0 | 17.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 700.0 | 17.29× faster |
| in-place mod | 1,024 elements | 8,650.0 | 500.0 | 17.30× faster |
| normalize | 3 elements | 2,169.3 | 124.9 | 17.37× faster |
| unique | 1,024 elements | 14,078.0 | 804.7 | 17.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 8,750.0 | 500.0 | 17.50× faster |
| 3D vector normalization | pre-existing rows | 2,299.5 | 131.3 | 17.51× faster |
| Output reuse: any | 512 × 3, float64 | 9,265.0 | 520.0 | 17.82× faster |
| 2D vector normalization | pre-existing rows | 2,280.7 | 126.6 | 18.02× faster |
| unique: return counts | 8 elements | 10,690.0 | 590.0 | 18.12× faster |
| Output reuse: std | 8 × 3, float64 | 12,150.0 | 660.0 | 18.41× faster |
| nanmin | 3 elements, finite/NaN | 2,845.0 | 154.5 | 18.41× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,965.5 | 320.0 | 18.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 800.0 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.0 | 800.0 | 18.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,560.0 | 3,030.0 | 19.33× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,790.0 | 710.0 | 19.42× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,730.0 | 550.0 | 19.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,050.0 | 600.0 | 20.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,875.0 | 890.0 | 20.08× faster |
| nansum | 3 elements, finite/NaN | 4,469.0 | 222.5 | 20.09× faster |
| Arguments: var correction | 8 × 3, float64 | 10,450.0 | 510.0 | 20.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 600.0 | 20.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,360.0 | 3,670.0 | 20.53× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,535.0 | 220.0 | 20.61× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,015.0 | 290.0 | 20.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,215.0 | 2,695.0 | 21.23× faster |
| Arguments: unique equal nan | 8 elements | 10,005.0 | 470.0 | 21.29× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 87,270.0 | 4,095.0 | 21.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,860.0 | 970.0 | 21.51× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,950.0 | 600.0 | 21.58× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,200.0 | 600.0 | 22.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,195.0 | 2,590.0 | 22.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,920.0 | 2,615.0 | 22.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,620.0 | 470.0 | 22.60× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,895.0 | 3,400.0 | 22.62× faster |
| Arguments: unique options | 8 elements | 18,305.0 | 795.0 | 23.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,775.0 | 3,620.0 | 23.14× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 541,555.0 | 23,045.0 | 23.50× faster |
| Array protocol: contains | 3 int64 elements | 1,620.9 | 68.9 | 23.53× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,200.0 | 600.0 | 23.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,200.0 | 600.0 | 23.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,155.0 | 460.0 | 24.25× faster |
| Arguments: std correction | 8 × 3, float64 | 10,940.0 | 430.0 | 25.44× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,250.0 | 420.0 | 26.79× faster |
| unique | 3 elements | 7,800.0 | 273.9 | 28.48× faster |
| isclose | 3 elements | 14,712.5 | 427.0 | 34.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,570.0 | 960.0 | 44.34× faster |
| std | 3 elements | 9,760.5 | 209.0 | 46.70× faster |
| unique: axis=0, return index | 8 × 2 | 36,265.0 | 720.0 | 50.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,395.0 | 1,015.0 | 51.62× faster |
| var | 3 elements | 9,091.5 | 162.0 | 56.12× faster |
| unique: axis=0, return counts | 8 × 2 | 38,715.0 | 640.0 | 60.49× faster |
| allclose | 3 elements | 16,437.0 | 259.5 | 63.34× faster |
| 3D vector cross product | pre-existing rows | 17,629.0 | 139.0 | 126.83× faster |
| cross | 3 elements | 17,202.5 | 133.6 | 128.76× faster |
| Array protocol: repr | 3 int64 elements | 21,120.0 | 102.3 | 206.45× faster |
| coplanar | 4 points | 21,722.5 | 66.5 | 326.65× faster |
| coplanar | 1,024 points | 1,347,529.5 | 2,069.5 | 651.14× faster |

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
