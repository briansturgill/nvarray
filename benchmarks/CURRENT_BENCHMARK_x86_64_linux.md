# nvarray full benchmark (x86_64, linux)

**2026-12-16 09:17 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.32× faster** · Average nvarray vs NumPy: **5.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.3 | 90.7 | 1.10× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 87.3 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 86.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.2 | 87.6 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.2 | 48.8 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 47.1 | 46.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,107.2 | 24,818.7 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,093.2 | 62,279.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 219.9 | 213.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,608.9 | 21,523.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,287.6 | 67,541.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,915.9 | 12,812.3 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,720.6 | 2,499.4 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 138.6 | 127.1 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.9 | 129.9 | 1.09× faster |
| Array method: transpose | 1,024 elements | 233.5 | 213.2 | 1.10× faster |
| divmod | 1,024 elements | 10,287.9 | 9,368.8 | 1.10× faster |
| Array method: tolist | 3 elements | 126.1 | 113.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.8 | 120.4 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.3 | 120.4 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 138.4 | 121.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 284.4 | 247.5 | 1.15× faster |
| Array method: transpose | 3 elements | 236.0 | 205.2 | 1.15× faster |
| Array method: reshape | 1,024 elements | 206.3 | 177.8 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.1 | 148.5 | 1.18× faster |
| Array method: tobytes | 3 elements | 107.1 | 89.3 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,578.0 | 1,299.9 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,168.8 | 46,422.2 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,147.4 | 2,494.4 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,124.9 | 50,996.1 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,434.9 | 9,708.6 | 1.28× faster |
| integer true divide | 1,024 elements, int64 | 2,320.6 | 1,803.8 | 1.29× faster |
| integer divide | 1,024 elements, int64 | 2,346.7 | 1,802.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,488.5 | 9,569.3 | 1.31× faster |
| Array method: reshape | 3 elements | 206.7 | 156.9 | 1.32× faster |
| square | 3 elements | 376.0 | 283.7 | 1.33× faster |
| Output reuse: trunc | 8 × 3, float64 | 385.0 | 288.7 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 384.4 | 288.2 | 1.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,402.4 | 1,775.5 | 1.35× faster |
| Array method: all | 1,024 elements | 1,254.4 | 926.2 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.5 | 115.5 | 1.35× faster |
| integer negative | 1,024 elements, int64 | 527.0 | 388.4 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.3 | 115.6 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 767.8 | 564.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,578.0 | 1,158.0 | 1.36× faster |
| sqrt | 1,024 elements | 1,168.6 | 854.7 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 766.8 | 560.0 | 1.37× faster |
| Array method: ravel | 3 elements | 138.0 | 100.1 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,455.1 | 1,046.8 | 1.39× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,367.5 | 979.5 | 1.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 700.6 | 501.1 | 1.40× faster |
| Array method: ravel | 1,024 elements | 137.8 | 98.4 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,032.5 | 736.9 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,240.0 | 883.0 | 1.40× faster |
| ceil | 1,024 elements | 601.7 | 422.8 | 1.42× faster |
| Output reuse: cos | 8 × 3, float64 | 521.5 | 361.3 | 1.44× faster |
| sqrt out | 512 elements | 776.6 | 537.2 | 1.45× faster |
| isfinite | 1,024 elements | 603.4 | 416.1 | 1.45× faster |
| floor | 1,024 elements | 616.6 | 420.0 | 1.47× faster |
| iterable | 1,024 elements | 124.1 | 84.5 | 1.47× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 824.6 | 560.0 | 1.47× faster |
| negative | 1,024 elements | 568.4 | 385.8 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 822.3 | 558.1 | 1.47× faster |
| iterable | 3 elements | 124.3 | 84.2 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 541.2 | 365.4 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,342.0 | 896.9 | 1.50× faster |
| integer operator.negative | 1,024 elements, int64 | 570.9 | 380.7 | 1.50× faster |
| float64 | scalar 3 | 136.3 | 90.5 | 1.51× faster |
| float64 | scalar 1,024 | 136.1 | 90.2 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,034.8 | 681.9 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 547.2 | 360.4 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,018.6 | 668.4 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 696.3 | 455.4 | 1.53× faster |
| true divide | 1,024 elements | 963.7 | 630.1 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 541.0 | 353.6 | 1.53× faster |
| divide | 1,024 elements | 964.2 | 629.7 | 1.53× faster |
| normalize | 1,024 elements | 2,683.0 | 1,738.4 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,821.5 | 1,177.5 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.0 | 245.2 | 1.57× faster |
| zeros | 1,024 elements | 286.5 | 181.9 | 1.58× faster |
| nvarray | 3 elements | 169.7 | 107.4 | 1.58× faster |
| indices | 32 × 32 | 3,275.7 | 2,071.0 | 1.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 797.7 | 501.3 | 1.59× faster |
| trunc | 1,024 elements | 642.9 | 399.2 | 1.61× faster |
| zeros | 3 elements | 169.5 | 104.7 | 1.62× faster |
| add | 3 elements | 369.6 | 228.1 | 1.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,083.4 | 667.2 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,375.1 | 842.6 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 501.9 | 307.3 | 1.63× faster |
| in-place floor divide | 1,024 elements | 2,100.5 | 1,284.0 | 1.64× faster |
| log | 1,024 elements | 6,038.4 | 3,686.9 | 1.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,257.2 | 763.6 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 771.8 | 468.7 | 1.65× faster |
| rint | 1,024 elements | 618.6 | 375.5 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 499.3 | 302.4 | 1.65× faster |
| empty | 3 elements | 167.4 | 101.2 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 774.8 | 467.8 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 733.7 | 442.1 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,163.5 | 1,301.5 | 1.66× faster |
| less | 1,024 elements | 533.1 | 320.3 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,248.8 | 1,346.4 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,368.3 | 2,010.4 | 1.68× faster |
| less equal | 1,024 elements | 532.2 | 316.7 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,818.0 | 5,238.8 | 1.68× faster |
| ndim | 1,024 elements | 179.9 | 106.7 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,730.4 | 2,208.8 | 1.69× faster |
| ndim | 3 elements | 179.7 | 106.4 | 1.69× faster |
| Array method: astype | 1,024 elements | 782.8 | 463.4 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,785.5 | 2,832.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,185.0 | 10,140.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,461.7 | 1,451.6 | 1.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,898.0 | 2,885.0 | 1.70× faster |
| multiply | 3 elements | 369.2 | 217.1 | 1.70× faster |
| subtract | 1,024 elements | 803.3 | 472.0 | 1.70× faster |
| Array method: max | 1,024 elements | 683.7 | 400.6 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 419.1 | 244.9 | 1.71× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 880.0 | 513.0 | 1.72× faster |
| random.rand | 1,024 elements | 6,218.1 | 3,621.7 | 1.72× faster |
| greater equal | 1,024 elements | 553.1 | 321.5 | 1.72× faster |
| not equal | 1,024 elements | 551.7 | 318.8 | 1.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.6 | 218.4 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,192.5 | 685.8 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 2,751.8 | 1,581.7 | 1.74× faster |
| nvarray | 1,024 elements | 291.9 | 167.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 866.0 | 494.5 | 1.75× faster |
| subtract | 3 elements | 368.1 | 209.1 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 766.4 | 433.6 | 1.77× faster |
| Array method: min | 1,024 elements | 709.9 | 401.5 | 1.77× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,021.9 | 577.1 | 1.77× faster |
| Output reuse: add | 512 × 3, float64 | 1,020.6 | 575.8 | 1.77× faster |
| empty like | 3 elements | 282.4 | 159.3 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,649.0 | 929.5 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 693.7 | 390.9 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,645.3 | 4,870.4 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 732.8 | 411.9 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 596.6 | 334.8 | 1.78× faster |
| Output reuse: arctan | 8 × 3, float64 | 519.5 | 291.4 | 1.78× faster |
| equal | 1,024 elements | 571.1 | 320.1 | 1.78× faster |
| exp | 1,024 elements | 6,048.1 | 3,389.9 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,658.5 | 927.5 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,505.5 | 841.0 | 1.79× faster |
| size | 3 elements | 218.1 | 121.5 | 1.80× faster |
| isinf | 1,024 elements | 582.9 | 324.5 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,933.0 | 9,415.0 | 1.80× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,229.0 | 683.0 | 1.80× faster |
| where | 1,024 elements | 1,671.0 | 928.4 | 1.80× faster |
| size | 1,024 elements | 218.1 | 121.1 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 953.5 | 529.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,504.5 | 833.0 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 234.0 | 129.1 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,178.5 | 1,199.0 | 1.82× faster |
| concatenate | 1,024 elements | 992.5 | 544.9 | 1.82× faster |
| greater | 1,024 elements | 580.3 | 318.5 | 1.82× faster |
| fabs | 3 elements | 361.8 | 198.4 | 1.82× faster |
| integer add | 1,024 elements, int64 | 675.6 | 370.4 | 1.82× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,014.1 | 555.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,706.5 | 933.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 399.2 | 217.1 | 1.84× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,215.0 | 1,203.5 | 1.84× faster |
| 2D vector addition | pre-existing rows | 398.4 | 216.4 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 666.1 | 361.7 | 1.84× faster |
| array | 3 elements | 345.5 | 187.5 | 1.84× faster |
| empty | 1,024 elements | 217.5 | 117.9 | 1.84× faster |
| log1p | 3 elements | 381.7 | 206.5 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,533.0 | 828.5 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 533.0 | 288.0 | 1.85× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,257.5 | 1,218.5 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 776.0 | 1.86× faster |
| Output reuse: isinf | 512 × 3, float64 | 661.9 | 356.1 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,509.0 | 810.0 | 1.86× faster |
| arcsinh | 3 elements | 403.5 | 216.5 | 1.86× faster |
| sinh | 3 elements | 396.6 | 212.7 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,504.5 | 804.0 | 1.87× faster |
| sin out | 8 elements | 427.1 | 228.0 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,212.5 | 1,181.0 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,811.0 | 2,034.0 | 1.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,424.2 | 13,554.2 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 562.9 | 299.8 | 1.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,940.1 | 2,098.2 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,383.0 | 9,256.5 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.0 | 778.5 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,594.5 | 849.0 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,422.6 | 13,493.2 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,107.0 | 587.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,319.5 | 699.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,461.0 | 772.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.0 | 791.0 | 1.89× faster |
| Output reuse: isfinite | 512 × 3, float64 | 682.1 | 360.1 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 918.0 | 484.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,407.0 | 2,844.0 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 209.6 | 1.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,865.5 | 2,031.5 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,976.4 | 13,642.8 | 1.90× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 997.0 | 523.5 | 1.90× faster |
| frombuffer.writable | 3 elements | 244.2 | 128.0 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,106.0 | 579.0 | 1.91× faster |
| Output reuse: arcsin | 8 × 3, float64 | 539.1 | 282.2 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.3 | 209.0 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,815.0 | 1,995.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 961.9 | 503.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,767.0 | 924.0 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,672.6 | 2,439.2 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 936.4 | 486.4 | 1.93× faster |
| rint | 3 elements | 359.2 | 186.5 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,886.5 | 2,016.5 | 1.93× faster |
| log10 | 3 elements | 383.9 | 199.1 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 283.0 | 146.7 | 1.93× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,942.5 | 1,006.5 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,572.0 | 814.0 | 1.93× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.6 | 405.4 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.2 | 281.1 | 1.94× faster |
| arctan2 | 3 elements | 403.2 | 207.2 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,377.0 | 706.7 | 1.95× faster |
| integer add | 3 elements, int64 | 363.9 | 186.7 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,591.5 | 2,866.5 | 1.95× faster |
| signbit | 1,024 elements | 550.4 | 282.0 | 1.95× faster |
| Output reuse: greater equal | 512 × 3, float64 | 787.1 | 403.1 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.5 | 785.0 | 1.95× faster |
| log | 3 elements | 372.0 | 190.1 | 1.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,064.0 | 2,076.5 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 509.9 | 260.1 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,548.0 | 789.0 | 1.96× faster |
| logical or | 3 elements | 374.8 | 191.0 | 1.96× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 995.5 | 507.0 | 1.96× faster |
| column stack | 1,024 elements | 2,613.2 | 1,329.4 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 652.1 | 331.7 | 1.97× faster |
| expm1 | 3 elements | 376.1 | 191.3 | 1.97× faster |
| integer less | 1,024 elements, int64 | 651.2 | 330.8 | 1.97× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 526.3 | 267.2 | 1.97× faster |
| integer minimum | 1,024 elements, int64 | 664.5 | 337.0 | 1.97× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.7 | 201.2 | 1.98× faster |
| Array method: copy | 3 elements | 241.8 | 122.3 | 1.98× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,099.5 | 2,071.5 | 1.98× faster |
| logical xor | 3 elements | 374.4 | 189.1 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 395.3 | 199.3 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 654.7 | 330.0 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 655.8 | 330.2 | 1.99× faster |
| arctan | 3 elements | 375.6 | 188.9 | 1.99× faster |
| empty like | 1,024 elements | 315.1 | 158.3 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 396.2 | 198.8 | 1.99× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,122.0 | 2,066.5 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,531.5 | 766.0 | 2.00× faster |
| Array method: flatten | 3 elements | 247.3 | 123.5 | 2.00× faster |
| abs | 1,024 elements | 599.1 | 299.1 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 805.4 | 401.6 | 2.01× faster |
| integer multiply | 3 elements, int64 | 364.3 | 181.0 | 2.01× faster |
| fmax | 1,024 elements | 740.2 | 367.6 | 2.01× faster |
| log2 | 3 elements | 376.6 | 186.4 | 2.02× faster |
| fmin | 1,024 elements | 739.3 | 365.8 | 2.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,040.5 | 1,996.0 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 433.0 | 213.8 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,704.0 | 1,828.5 | 2.03× faster |
| arcsin | 3 elements | 374.1 | 184.4 | 2.03× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.6 | 292.0 | 2.03× faster |
| integer remainder | 3 elements, int64 | 385.2 | 189.4 | 2.03× faster |
| integer mod | 3 elements, int64 | 385.1 | 188.9 | 2.04× faster |
| Output reuse: radians | 8 × 3, float64 | 397.8 | 194.9 | 2.04× faster |
| fromiter | 3 elements | 589.7 | 288.8 | 2.04× faster |
| cumprod | 1,024 elements | 5,188.6 | 2,538.3 | 2.04× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,038.5 | 507.5 | 2.05× faster |
| exp | 3 elements | 373.9 | 182.6 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,530.0 | 1,721.0 | 2.05× faster |
| radians | 3 elements | 326.8 | 159.2 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,583.0 | 770.5 | 2.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 934.0 | 454.5 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 786.0 | 381.5 | 2.06× faster |
| Arguments: interp period | 512 elements | 16,558.2 | 8,023.3 | 2.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,344.5 | 651.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,234.0 | 2,050.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 797.4 | 385.3 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 893.0 | 431.0 | 2.07× faster |
| operator.divmod | 3 elements | 986.2 | 475.6 | 2.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,452.0 | 700.0 | 2.07× faster |
| integer operator.less | 1,024 elements, int64 | 677.6 | 326.6 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 843.5 | 406.5 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 386.0 | 186.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,240.0 | 2,042.0 | 2.08× faster |
| deg2rad | 3 elements | 329.7 | 158.7 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,996.5 | 4,327.0 | 2.08× faster |
| interp.periodic | 1,024 elements | 38,102.9 | 18,320.4 | 2.08× faster |
| integer operator.greater | 1,024 elements, int64 | 676.8 | 325.3 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,264.0 | 1,567.0 | 2.08× faster |
| where(condition): 1d | 8 elements | 370.9 | 177.6 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,983.5 | 1,906.0 | 2.09× faster |
| Output reuse: invert | 512 × 3, int64 | 665.9 | 318.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,312.0 | 1,582.0 | 2.09× faster |
| multiply | 1,024 elements | 737.6 | 352.3 | 2.09× faster |
| Output reuse: add | 8 × 3, float64 | 625.8 | 298.9 | 2.09× faster |
| hypot | 3 elements | 375.8 | 179.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,369.7 | 652.3 | 2.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 685.4 | 326.3 | 2.10× faster |
| random.uniform | 1,024 elements | 7,861.4 | 3,740.6 | 2.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 686.0 | 325.9 | 2.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,005.5 | 477.5 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,471.4 | 698.4 | 2.11× faster |
| frombuffer | 1,024 elements | 248.4 | 117.8 | 2.11× faster |
| frombuffer | 3 elements | 248.1 | 117.6 | 2.11× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.7 | 165.1 | 2.11× faster |
| integer divmod | 3 elements, int64 | 960.3 | 454.5 | 2.11× faster |
| Array method: astype | 3 elements | 308.4 | 145.9 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 787.5 | 372.5 | 2.11× faster |
| absolute | 1,024 elements | 624.2 | 295.1 | 2.12× faster |
| integer subtract | 3 elements, int64 | 365.7 | 172.8 | 2.12× faster |
| fmin.different | 1,024 elements | 686.8 | 324.4 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.5 | 590.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,331.0 | 4,402.5 | 2.12× faster |
| right shift | 3 elements | 363.3 | 171.4 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 579.2 | 273.2 | 2.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,894.1 | 893.0 | 2.12× faster |
| Arguments: take clip | 512 × 3, float64 | 2,420.1 | 1,140.4 | 2.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,097.5 | 513.5 | 2.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 621.8 | 290.6 | 2.14× faster |
| integer power | 3 elements, int64 | 366.4 | 170.9 | 2.14× faster |
| integer pow | 3 elements, int64 | 365.6 | 170.5 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 802.0 | 373.5 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,515.0 | 705.5 | 2.15× faster |
| degrees | 3 elements | 328.9 | 152.9 | 2.15× faster |
| floor divide | 1,024 elements | 8,973.0 | 4,163.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,324.0 | 1,542.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.9 | 216.1 | 2.16× faster |
| rad2deg | 3 elements | 329.0 | 152.6 | 2.16× faster |
| Output reuse: multiply | 8 × 3, float64 | 625.7 | 289.9 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,260.5 | 584.0 | 2.16× faster |
| power | 1,024 elements | 16,761.5 | 7,762.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,673.5 | 1,701.0 | 2.16× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 455.2 | 210.6 | 2.16× faster |
| pow | 1,024 elements | 16,741.7 | 7,744.7 | 2.16× faster |
| sqrt out | 8 elements | 368.7 | 170.0 | 2.17× faster |
| left shift | 3 elements | 368.9 | 169.9 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 663.8 | 305.6 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.1 | 214.4 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,304.0 | 599.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,915.0 | 880.0 | 2.18× faster |
| concatenate | 3 elements | 580.3 | 266.4 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,217.0 | 558.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 796.0 | 364.5 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 552.0 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.5 | 584.5 | 2.19× faster |
| arcsinh | 1,024 elements | 17,012.5 | 7,756.2 | 2.19× faster |
| integer multiply | 1,024 elements, int64 | 723.8 | 329.5 | 2.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,913.5 | 8,140.0 | 2.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 970.5 | 441.0 | 2.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,348.5 | 612.5 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.0 | 564.0 | 2.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 786.7 | 356.9 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,406.5 | 1,545.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 830.5 | 376.5 | 2.21× faster |
| Output reuse: less | 512 × 3, float64 | 787.8 | 356.8 | 2.21× faster |
| searchsorted | 1,024 elements | 13,603.3 | 6,159.5 | 2.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 785.9 | 355.4 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 787.4 | 355.9 | 2.21× faster |
| copy | 3 elements | 428.8 | 193.8 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,113.0 | 22,635.0 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,227.5 | 1,907.5 | 2.22× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,126.5 | 508.2 | 2.22× faster |
| ceil | 3 elements | 339.0 | 152.8 | 2.22× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,897.3 | 4,010.3 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,446.5 | 22,737.0 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,372.5 | 1,514.5 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.0 | 580.5 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,421.5 | 1,985.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,259.5 | 1,462.5 | 2.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.0 | 590.5 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 550.6 | 246.8 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.0 | 1,522.0 | 2.23× faster |
| integer not equal | 1,024 elements, int64 | 608.4 | 272.4 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 711.0 | 318.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.5 | 357.5 | 2.24× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,515.7 | 2,462.8 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 406.3 | 181.4 | 2.24× faster |
| bitwise or | 3 elements | 364.1 | 162.4 | 2.24× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,080.1 | 481.5 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,841.0 | 1,711.0 | 2.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 443.5 | 197.5 | 2.25× faster |
| bitwise and | 3 elements | 363.5 | 161.7 | 2.25× faster |
| floor | 3 elements | 338.9 | 150.7 | 2.25× faster |
| Arguments: bincount weights | 8 elements | 513.4 | 228.1 | 2.25× faster |
| Array method: flatten | 1,024 elements | 432.6 | 192.2 | 2.25× faster |
| bitwise or | 1,024 elements | 680.2 | 302.1 | 2.25× faster |
| Output reuse: square | 512 × 3, float64 | 773.9 | 343.6 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,110.3 | 1,824.3 | 2.25× faster |
| vstack | 1,024 elements | 2,262.6 | 999.1 | 2.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,335.0 | 589.0 | 2.27× faster |
| integer operator.equal | 1,024 elements, int64 | 607.9 | 268.2 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 853.5 | 376.5 | 2.27× faster |
| integer operator.multiply | 3 elements, int64 | 399.0 | 175.9 | 2.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,022.0 | 7,940.0 | 2.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,954.0 | 7,466.5 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.5 | 560.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,447.0 | 1,515.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.5 | 577.0 | 2.28× faster |
| bitwise xor | 3 elements | 370.4 | 162.5 | 2.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,959.0 | 7,440.0 | 2.28× faster |
| reshape | 1,024 elements | 628.1 | 275.5 | 2.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,591.5 | 698.0 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,298.0 | 568.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,433.5 | 627.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,885.5 | 825.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,275.5 | 558.0 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 423.0 | 185.0 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 396.6 | 173.4 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,298.5 | 566.5 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 573.0 | 2.29× faster |
| atleast 2d | 3 elements | 464.4 | 202.4 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,352.0 | 588.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 865.0 | 375.5 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,508.5 | 654.5 | 2.30× faster |
| all | 1,024 elements | 2,019.7 | 875.9 | 2.31× faster |
| atleast 2d | 1,024 elements | 465.1 | 201.5 | 2.31× faster |
| Array method: copy | 1,024 elements | 435.1 | 188.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,559.0 | 1,975.0 | 2.31× faster |
| unravel index | 3 elements | 743.2 | 321.7 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,251.5 | 541.5 | 2.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 398.3 | 172.2 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,786.5 | 5,527.5 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 385.5 | 166.6 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,894.5 | 818.5 | 2.31× faster |
| copy | 1,024 elements | 629.3 | 271.7 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 446.0 | 192.5 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,410.0 | 1,902.0 | 2.32× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,461.6 | 11,407.4 | 2.32× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 811.3 | 349.3 | 2.32× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 166.0 | 2.32× faster |
| signbit | 3 elements | 363.9 | 156.6 | 2.32× faster |
| unique: return counts | 512 elements | 12,578.0 | 5,406.8 | 2.33× faster |
| argmax | 1,024 elements | 1,184.7 | 509.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,706.0 | 1,591.5 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.4 | 270.5 | 2.33× faster |
| squared distance | 1,024 elements | 1,533.5 | 656.8 | 2.33× faster |
| copysign | 3 elements | 395.3 | 169.3 | 2.33× faster |
| full | 1,024 elements | 987.9 | 422.2 | 2.34× faster |
| logical and | 3 elements | 373.5 | 159.6 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 429.5 | 183.0 | 2.35× faster |
| isnan | 1,024 elements | 561.2 | 239.1 | 2.35× faster |
| isnan | 3 elements | 378.1 | 160.9 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,869.5 | 2,071.5 | 2.35× faster |
| tan | 3 elements | 341.5 | 145.1 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,374.5 | 584.0 | 2.35× faster |
| isinf | 3 elements | 377.0 | 160.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 614.6 | 260.7 | 2.36× faster |
| pow | 3 elements | 414.7 | 175.8 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,243.0 | 1,374.0 | 2.36× faster |
| power | 3 elements | 414.6 | 175.6 | 2.36× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,274.7 | 963.2 | 2.36× faster |
| atleast 1d | 3 elements | 242.8 | 102.8 | 2.36× faster |
| nonzero | 3 elements | 504.8 | 213.6 | 2.36× faster |
| atleast 1d | 1,024 elements | 243.0 | 102.8 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,368.5 | 1,845.0 | 2.37× faster |
| cos | 3 elements | 342.4 | 144.5 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,378.0 | 1,423.5 | 2.37× faster |
| trunc | 3 elements | 372.5 | 156.6 | 2.38× faster |
| integer operator.not equal | 1,024 elements, int64 | 632.5 | 265.9 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 851.0 | 357.5 | 2.38× faster |
| bitwise xor | 1,024 elements | 710.4 | 298.2 | 2.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,134.0 | 7,191.5 | 2.38× faster |
| transpose | 16 × 64 | 358.2 | 150.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,759.5 | 7,853.5 | 2.39× faster |
| Output reuse: sign | 8 × 3, float64 | 401.1 | 167.9 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.5 | 491.5 | 2.39× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 889.0 | 371.8 | 2.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,169.5 | 7,179.5 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,128.5 | 1,726.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,207.0 | 7,606.0 | 2.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,320.5 | 1,386.8 | 2.39× faster |
| transpose | 1 × 3 | 359.9 | 150.3 | 2.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,461.2 | 610.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,381.0 | 1,409.5 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,797.0 | 1,582.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,996.5 | 1,247.5 | 2.40× faster |
| bincount | 3 elements | 356.4 | 148.3 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,883.5 | 2,032.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,847.5 | 2,015.5 | 2.41× faster |
| sin | 3 elements | 341.9 | 142.1 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 429.5 | 178.5 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,706.0 | 709.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,147.0 | 7,951.0 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,943.5 | 807.0 | 2.41× faster |
| integer operator.subtract | 3 elements, int64 | 395.8 | 164.3 | 2.41× faster |
| operator.right shift | 3 elements | 393.3 | 163.1 | 2.41× faster |
| isfinite | 3 elements | 380.7 | 157.8 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.5 | 541.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,520.5 | 630.0 | 2.41× faster |
| integer equal | 3 elements, int64 | 367.1 | 152.0 | 2.42× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 442.0 | 183.0 | 2.42× faster |
| integer not equal | 3 elements, int64 | 366.4 | 151.6 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 905.4 | 373.8 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,302.0 | 537.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,945.0 | 2,039.5 | 2.42× faster |
| integer greater | 3 elements, int64 | 368.3 | 151.9 | 2.42× faster |
| integer abs | 1,024 elements, int64 | 630.6 | 259.9 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 368.2 | 151.7 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,284.0 | 529.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,864.5 | 2,004.0 | 2.43× faster |
| integer less | 3 elements, int64 | 368.1 | 151.6 | 2.43× faster |
| shape | 3 elements | 203.0 | 83.6 | 2.43× faster |
| Output reuse: rint | 8 × 3, float64 | 373.0 | 153.6 | 2.43× faster |
| shape | 1,024 elements | 203.0 | 83.5 | 2.43× faster |
| integer less equal | 3 elements, int64 | 367.3 | 151.0 | 2.43× faster |
| bitwise and | 1,024 elements | 700.2 | 287.8 | 2.43× faster |
| integer operator.power | 3 elements, int64 | 385.7 | 158.4 | 2.43× faster |
| full like | 1,024 elements | 1,141.9 | 468.8 | 2.44× faster |
| divmod | 3 elements | 940.9 | 386.2 | 2.44× faster |
| arccos | 3 elements | 337.0 | 138.1 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,965.5 | 1,623.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,149.5 | 7,832.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,954.0 | 2,026.0 | 2.45× faster |
| right shift | 1,024 elements | 760.7 | 310.6 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 377.3 | 154.0 | 2.45× faster |
| logical and | 1,024 elements | 1,589.7 | 648.2 | 2.45× faster |
| maximum | 1,024 elements | 710.6 | 289.6 | 2.45× faster |
| Output reuse: sqrt | 8 × 3, float64 | 373.5 | 152.2 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,439.1 | 993.9 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,341.0 | 7,880.5 | 2.45× faster |
| integer operator.add | 1,024 elements, int64 | 748.3 | 304.8 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 533.5 | 2.46× faster |
| in-place right shift | 1,024 elements | 1,277.5 | 520.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,110.0 | 451.0 | 2.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,869.5 | 1,572.0 | 2.46× faster |
| equal | 3 elements | 380.0 | 154.2 | 2.46× faster |
| integer negative | 3 elements, int64 | 333.5 | 135.2 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,547.5 | 2,248.0 | 2.47× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,140.0 | 866.3 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.5 | 532.5 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 525.0 | 2.47× faster |
| copysign | 1,024 elements | 1,248.4 | 504.7 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.5 | 482.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,519.0 | 2,230.5 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,889.0 | 1,571.5 | 2.47× faster |
| arctan | 1,024 elements | 6,189.3 | 2,499.7 | 2.48× faster |
| not equal | 3 elements | 377.0 | 152.2 | 2.48× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.2 | 155.5 | 2.48× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 725.3 | 292.7 | 2.48× faster |
| less | 3 elements | 379.2 | 153.0 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,942.0 | 1,589.5 | 2.48× faster |
| isscalar | 3 elements | 680.5 | 274.2 | 2.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,720.6 | 1,498.5 | 2.48× faster |
| less equal | 3 elements | 377.4 | 152.0 | 2.48× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,383.0 | 557.0 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,336.5 | 538.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,958.5 | 1,995.0 | 2.49× faster |
| operator.left shift | 3 elements | 399.7 | 160.7 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,277.5 | 7,748.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 836.0 | 336.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,400.0 | 7,392.5 | 2.49× faster |
| matmul | 1,024 elements | 831.5 | 334.0 | 2.49× faster |
| random.randint | 1,024 elements | 11,802.6 | 4,734.9 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,975.5 | 1,996.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,052.5 | 10,043.0 | 2.49× faster |
| greater equal | 3 elements | 379.0 | 151.9 | 2.50× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,941.1 | 3,982.5 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 384.0 | 153.7 | 2.50× faster |
| isscalar | 1,024 elements | 681.8 | 272.8 | 2.50× faster |
| log1p | 1,024 elements | 8,362.4 | 3,343.2 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 532.5 | 2.50× faster |
| square | 1,024 elements | 622.9 | 249.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,501.5 | 599.0 | 2.51× faster |
| operator.floordiv | 3 elements | 430.1 | 171.4 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,495.5 | 7,365.0 | 2.51× faster |
| operator.xor | 1,024 elements | 682.9 | 271.9 | 2.51× faster |
| result type | 3 elements | 183.4 | 72.9 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,986.5 | 1,186.5 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,327.0 | 527.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,804.0 | 1,510.5 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,004.0 | 1,986.5 | 2.52× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,179.5 | 2,056.0 | 2.52× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 736.9 | 292.3 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,388.5 | 7,690.0 | 2.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,876.5 | 743.5 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.8 | 155.9 | 2.53× faster |
| integer minimum | 3 elements, int64 | 376.9 | 149.2 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,109.5 | 1,626.5 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.0 | 538.0 | 2.53× faster |
| integer abs | 3 elements, int64 | 330.2 | 130.4 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,540.0 | 10,480.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,557.5 | 10,485.5 | 2.53× faster |
| interp | 3 elements | 772.9 | 305.1 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,335.5 | 2,105.0 | 2.53× faster |
| integer maximum | 3 elements, int64 | 375.0 | 147.9 | 2.54× faster |
| result type | 1,024 elements | 183.6 | 72.4 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,331.5 | 2,101.5 | 2.54× faster |
| integer absolute | 3 elements, int64 | 331.7 | 130.6 | 2.54× faster |
| arcsin | 1,024 elements | 6,199.9 | 2,438.7 | 2.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 377.3 | 148.3 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,814.5 | 1,498.0 | 2.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,482.0 | 581.6 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,290.0 | 2,075.5 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,476.0 | 579.0 | 2.55× faster |
| minimum | 3 elements | 381.5 | 149.6 | 2.55× faster |
| maximum | 3 elements | 380.7 | 149.2 | 2.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 645.7 | 253.0 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.1 | 154.6 | 2.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,336.0 | 522.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,126.5 | 1,220.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,862.0 | 7,362.5 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,452.0 | 7,197.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,187.0 | 1,243.0 | 2.56× faster |
| fmax | 3 elements | 427.7 | 166.8 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,541.0 | 9,951.0 | 2.57× faster |
| bitwise invert | 3 elements | 341.9 | 133.2 | 2.57× faster |
| operator.xor | 3 elements | 401.8 | 156.5 | 2.57× faster |
| greater | 3 elements | 391.7 | 152.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,087.0 | 1,201.5 | 2.57× faster |
| invert | 3 elements | 341.9 | 133.0 | 2.57× faster |
| minimum | 1,024 elements | 736.4 | 286.4 | 2.57× faster |
| bitwise not | 3 elements | 342.7 | 133.2 | 2.57× faster |
| where(condition): 2d | 8 × 2 | 679.4 | 264.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,355.0 | 526.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,183.0 | 1,234.0 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,532.5 | 593.0 | 2.58× faster |
| round.decimals | 3 elements | 2,295.1 | 887.8 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,333.0 | 515.5 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,644.5 | 7,201.5 | 2.59× faster |
| around.decimals | 3 elements | 2,299.4 | 886.9 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,623.5 | 7,183.0 | 2.59× faster |
| reshape | 3 elements | 651.9 | 251.4 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,175.0 | 6,611.0 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,376.0 | 9,759.0 | 2.60× faster |
| sign | 3 elements | 346.1 | 133.1 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,394.0 | 2,073.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,076.0 | 9,634.5 | 2.60× faster |
| Output reuse: isnan | 8 × 3, float64 | 391.7 | 150.4 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,379.0 | 529.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,449.0 | 2,089.5 | 2.61× faster |
| logical xor | 1,024 elements | 1,599.7 | 613.2 | 2.61× faster |
| Output reuse: positive | 8 × 3, float64 | 385.6 | 147.6 | 2.61× faster |
| count nonzero | 3 elements | 272.3 | 104.2 | 2.61× faster |
| flip | 1,024 elements | 406.8 | 155.6 | 2.61× faster |
| log2 | 1,024 elements | 7,397.8 | 2,826.1 | 2.62× faster |
| Output reuse: negative | 8 × 3, float64 | 387.7 | 148.1 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,765.0 | 7,163.5 | 2.62× faster |
| flip | 3 elements | 406.9 | 155.2 | 2.62× faster |
| Output reuse: abs | 8 × 3, float64 | 388.1 | 148.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,493.5 | 569.0 | 2.62× faster |
| diagonal | 1 × 3 | 641.6 | 244.4 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,454.5 | 2,076.0 | 2.63× faster |
| squeeze | 1 × 3 | 277.6 | 105.6 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.0 | 519.5 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,232.5 | 8,068.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,324.0 | 503.0 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,296.5 | 492.0 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 703.0 | 266.5 | 2.64× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,222.0 | 463.0 | 2.64× faster |
| true divide | 3 elements | 357.2 | 135.2 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,072.0 | 783.5 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,327.0 | 1,257.0 | 2.65× faster |
| sign | 1,024 elements | 1,190.4 | 449.4 | 2.65× faster |
| fmin | 3 elements | 437.4 | 165.1 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,049.5 | 9,453.0 | 2.65× faster |
| integer positive | 3 elements, int64 | 328.2 | 123.7 | 2.65× faster |
| diagonal | 32 × 32 | 649.2 | 244.4 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,298.0 | 488.0 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 704.0 | 264.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,412.0 | 529.0 | 2.67× faster |
| operator.right shift | 1,024 elements | 802.6 | 300.3 | 2.67× faster |
| Output reuse: invert | 8 × 3, int64 | 386.3 | 144.3 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 396.8 | 148.2 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.0 | 2,024.0 | 2.68× faster |
| interp.unordered | 3 elements | 832.3 | 310.5 | 2.68× faster |
| Output reuse: isfinite | 8 × 3, float64 | 393.7 | 146.8 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,361.5 | 9,822.5 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,445.5 | 2,029.0 | 2.68× faster |
| vstack | 3 elements | 1,731.3 | 644.6 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,388.0 | 1,260.0 | 2.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,954.5 | 726.5 | 2.69× faster |
| Output reuse: hypot | 8 × 3, float64 | 809.2 | 300.6 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,261.5 | 1,211.5 | 2.69× faster |
| floor divide | 3 elements | 391.5 | 145.4 | 2.69× faster |
| integer operator.equal | 3 elements, int64 | 394.7 | 146.4 | 2.70× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,008.7 | 744.8 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,298.5 | 1,223.0 | 2.70× faster |
| integer operator.greater equal | 3 elements, int64 | 394.5 | 146.2 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,786.0 | 6,954.5 | 2.70× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,235.9 | 3,417.9 | 2.70× faster |
| positive | 3 elements | 334.7 | 123.8 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,373.5 | 508.0 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,819.7 | 3,998.6 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,206.5 | 1,922.5 | 2.71× faster |
| integer operator.less | 3 elements, int64 | 394.9 | 145.7 | 2.71× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,869.9 | 4,745.6 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,476.0 | 544.1 | 2.71× faster |
| integer true divide | 3 elements, int64 | 821.8 | 302.9 | 2.71× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 145.4 | 2.71× faster |
| divide | 3 elements | 360.6 | 132.8 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 394.6 | 145.3 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.5 | 405.5 | 2.72× faster |
| integer operator.not equal | 3 elements, int64 | 394.9 | 145.1 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,388.5 | 1,245.0 | 2.72× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.0 | 144.7 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,070.0 | 9,196.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,283.5 | 2,304.5 | 2.73× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 409.6 | 150.2 | 2.73× faster |
| sqrt | 3 elements | 327.3 | 119.9 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,031.0 | 1,476.5 | 2.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 824.5 | 301.9 | 2.73× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,158.5 | 7,015.0 | 2.73× faster |
| column stack | 3 elements | 1,577.6 | 577.3 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.5 | 419.5 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,374.0 | 502.5 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,174.0 | 1,160.6 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,369.5 | 2,328.5 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,567.0 | 6,778.0 | 2.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,476.4 | 538.9 | 2.74× faster |
| integer divide | 3 elements, int64 | 830.7 | 303.1 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,107.0 | 6,602.0 | 2.74× faster |
| operator.matmul | 1,024 elements | 818.9 | 298.3 | 2.75× faster |
| arccos | 1,024 elements | 6,333.0 | 2,306.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,271.5 | 8,459.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,363.5 | 2,313.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,066.5 | 1,478.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,480.0 | 537.5 | 2.75× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,653.5 | 5,682.5 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,317.0 | 478.0 | 2.76× faster |
| diff | 1,024 elements | 2,236.1 | 811.5 | 2.76× faster |
| around.decimals | 1,024 elements | 3,449.6 | 1,250.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,282.5 | 2,274.5 | 2.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,208.5 | 1,884.5 | 2.76× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 716.0 | 259.0 | 2.76× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,366.0 | 494.0 | 2.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,977.0 | 5,410.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,564.5 | 1,287.5 | 2.77× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,496.6 | 538.8 | 2.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,134.9 | 1,128.2 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,480.5 | 9,170.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,677.0 | 4,920.0 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,456.5 | 523.5 | 2.78× faster |
| dot | 1,024 elements | 648.8 | 232.9 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,733.0 | 8,863.0 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.5 | 409.0 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,295.0 | 463.5 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,797.5 | 8,873.5 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,783.5 | 1,711.5 | 2.79× faster |
| integer operator.negative | 3 elements, int64 | 353.0 | 126.3 | 2.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,818.5 | 1,366.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 399.5 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.5 | 394.0 | 2.80× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,020.8 | 364.4 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,896.0 | 1,390.0 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 346.8 | 123.6 | 2.81× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,415.1 | 504.3 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 745.5 | 265.5 | 2.81× faster |
| negative | 3 elements | 344.4 | 122.4 | 2.81× faster |
| fmin.different | 3 elements | 399.0 | 141.8 | 2.81× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,597.0 | 6,959.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,705.0 | 5,574.0 | 2.82× faster |
| remainder | 3 elements | 389.2 | 138.1 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,764.5 | 8,074.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,919.5 | 5,284.0 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.0 | 400.0 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,256.6 | 797.9 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,094.5 | 6,745.0 | 2.83× faster |
| mod | 3 elements | 390.2 | 137.8 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,367.0 | 1,542.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,048.5 | 8,485.5 | 2.83× faster |
| left shift | 1,024 elements | 695.5 | 245.1 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,190.8 | 418.6 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.5 | 409.5 | 2.85× faster |
| logical not | 3 elements | 336.3 | 118.1 | 2.85× faster |
| round.decimals | 1,024 elements | 3,563.7 | 1,250.6 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 346.3 | 121.5 | 2.85× faster |
| arange | 3 elements | 369.3 | 129.5 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,507.0 | 1,580.0 | 2.85× faster |
| fliplr | 1,024 elements | 344.2 | 120.6 | 2.85× faster |
| absolute | 3 elements | 346.6 | 121.4 | 2.86× faster |
| vecdot | 1,024 elements | 762.9 | 267.2 | 2.86× faster |
| array equiv | 1,024 elements | 1,897.8 | 664.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,752.0 | 1,662.5 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,348.0 | 1,521.0 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 122.6 | 2.86× faster |
| abs | 3 elements | 347.3 | 121.4 | 2.86× faster |
| sort | 3 elements, non-monotonic | 809.5 | 282.6 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 361.3 | 126.1 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,373.0 | 1,525.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,325.5 | 1,508.0 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 758.0 | 264.0 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,499.5 | 522.0 | 2.87× faster |
| random.rand | 3 elements | 500.2 | 174.1 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,617.7 | 3,343.3 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,283.0 | 1,140.5 | 2.88× faster |
| diag | 32 elements | 1,289.9 | 448.0 | 2.88× faster |
| Arguments: index range | 512 × 3, float64 | 26,982.5 | 9,370.6 | 2.88× faster |
| hypot | 1,024 elements | 9,134.2 | 3,171.9 | 2.88× faster |
| fliplr | 3 elements | 344.2 | 119.5 | 2.88× faster |
| linspace: dtype=bool | 512 samples | 5,976.3 | 2,074.3 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,777.0 | 1,310.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,544.0 | 1,229.0 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.0 | 401.0 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.5 | 397.5 | 2.89× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,314.0 | 455.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,488.5 | 1,554.0 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,410.0 | 488.0 | 2.89× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,951.4 | 674.6 | 2.89× faster |
| array equal | 1,024 elements | 1,614.7 | 556.3 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,468.5 | 1,539.0 | 2.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 591.8 | 203.8 | 2.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,276.5 | 6,293.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.0 | 1,522.5 | 2.90× faster |
| add | 1,024 elements | 788.4 | 271.4 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,447.0 | 1,530.0 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 763.0 | 262.5 | 2.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,293.5 | 6,288.5 | 2.91× faster |
| diag | 3 elements | 1,024.1 | 351.3 | 2.92× faster |
| linspace: dtype=float64 | 512 samples | 5,413.5 | 1,856.3 | 2.92× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 751.0 | 257.5 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.5 | 1,594.0 | 2.92× faster |
| inner | 1,024 elements | 834.9 | 285.9 | 2.92× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,375.0 | 470.0 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,604.0 | 1,573.5 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,166.2 | 739.3 | 2.93× faster |
| integer operator.positive | 3 elements, int64 | 348.0 | 118.5 | 2.94× faster |
| linspace: dtype=int64 | 512 samples | 6,633.2 | 2,257.6 | 2.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,451.5 | 494.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,468.0 | 1,519.5 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,158.0 | 1,073.5 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,527.0 | 519.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,530.0 | 1,538.0 | 2.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,651.5 | 1,918.0 | 2.95× faster |
| in-place floor divide | 3 elements | 928.5 | 315.0 | 2.95× faster |
| Arguments: unique equal nan | 512 elements | 11,145.3 | 3,779.9 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.5 | 435.5 | 2.95× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,681.5 | 1,922.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,322.5 | 8,224.5 | 2.96× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 722.0 | 244.0 | 2.96× faster |
| arange | 1,024 elements | 686.3 | 231.9 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,680.5 | 1,579.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,527.0 | 1,189.0 | 2.97× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,620.5 | 1,555.5 | 2.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,994.5 | 1,008.0 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,785.5 | 1,274.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,196.0 | 401.5 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 353.6 | 118.6 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,828.6 | 612.3 | 2.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.0 | 384.0 | 2.99× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,166.3 | 724.6 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.0 | 426.0 | 2.99× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,462.0 | 1,157.5 | 2.99× faster |
| broadcast arrays | 3 elements | 1,058.1 | 353.7 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,254.5 | 1,421.5 | 2.99× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,251.7 | 1,754.6 | 2.99× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,509.0 | 1,172.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,683.0 | 1,230.0 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,060.6 | 353.9 | 3.00× faster |
| ptp | 1,024 elements | 2,335.5 | 779.2 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,450.5 | 483.5 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,664.0 | 1,553.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 769.5 | 256.0 | 3.01× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,224.5 | 2,734.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,387.5 | 7,774.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 747.5 | 248.0 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,586.0 | 1,521.5 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.5 | 379.0 | 3.01× faster |
| 3D vector unary plus | pre-existing rows | 354.0 | 117.4 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 377.0 | 3.02× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 752.0 | 249.0 | 3.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,890.5 | 625.1 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,321.0 | 1,428.5 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.0 | 422.5 | 3.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,483.1 | 820.7 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,204.5 | 1,058.0 | 3.03× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,560.4 | 845.2 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,491.5 | 2,801.5 | 3.03× faster |
| logical not | 1,024 elements | 1,069.3 | 352.7 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,390.5 | 458.5 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.5 | 378.0 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,374.0 | 452.5 | 3.04× faster |
| stack | 1,024 elements | 2,596.4 | 854.4 | 3.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,805.0 | 1,251.0 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 441.0 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 639.7 | 210.2 | 3.04× faster |
| in-place power | 3 elements | 420.0 | 138.0 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 638.7 | 209.8 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,762.5 | 1,235.5 | 3.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,448.5 | 2,117.0 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.5 | 426.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,657.5 | 2,183.5 | 3.05× faster |
| integer operator.true divide | 3 elements, int64 | 845.1 | 277.1 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.0 | 376.0 | 3.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,549.5 | 4,440.5 | 3.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,051.0 | 5,914.0 | 3.05× faster |
| expm1 | 1,024 elements | 7,458.2 | 2,438.9 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,994.5 | 5,881.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,321.5 | 1,084.5 | 3.06× faster |
| bitwise invert | 1,024 elements | 590.2 | 192.7 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.0 | 380.0 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.0 | 419.5 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,448.0 | 7,651.5 | 3.06× faster |
| Output reuse: sign | 512 × 3, float64 | 1,717.4 | 560.4 | 3.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,916.8 | 4,867.4 | 3.06× faster |
| nanmin | 1,024 elements, finite/NaN | 2,740.6 | 893.8 | 3.07× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,173.0 | 382.5 | 3.07× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,188.5 | 387.5 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,631.0 | 4,438.9 | 3.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,270.4 | 413.6 | 3.07× faster |
| invert | 1,024 elements | 593.1 | 192.9 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 1,368.2 | 444.8 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.0 | 419.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 634.1 | 206.0 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,973.0 | 1,289.5 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,735.5 | 7,053.5 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,789.0 | 1,229.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.5 | 425.0 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,025.5 | 1,629.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,798.5 | 1,231.0 | 3.09× faster |
| operator.left shift | 1,024 elements | 740.0 | 239.7 | 3.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,651.0 | 1,505.5 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,914.0 | 1,265.5 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.5 | 423.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,034.0 | 1,301.0 | 3.10× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,031.5 | 332.5 | 3.10× faster |
| bool | scalar 1,024 | 259.9 | 83.7 | 3.11× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,275.0 | 410.5 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,994.0 | 1,285.5 | 3.11× faster |
| flatnonzero | 3 elements | 928.0 | 298.3 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,040.0 | 1,296.5 | 3.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.5 | 413.5 | 3.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 765.0 | 245.5 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,566.5 | 502.5 | 3.12× faster |
| Output reuse: radians | 512 × 3, float64 | 2,395.6 | 768.4 | 3.12× faster |
| eye | 2 × 2 | 1,049.8 | 336.5 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,912.5 | 1,254.0 | 3.12× faster |
| distance | 1,024 elements | 2,339.1 | 749.1 | 3.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 771.5 | 247.0 | 3.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.0 | 429.0 | 3.12× faster |
| Array method: sum | 1,024 elements | 735.1 | 235.3 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,968.0 | 1,590.0 | 3.12× faster |
| bitwise not | 1,024 elements | 602.9 | 192.7 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,230.5 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 586.2 | 187.3 | 3.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,809.0 | 578.0 | 3.13× faster |
| bool | scalar 3 | 259.8 | 83.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,954.0 | 1,262.5 | 3.13× faster |
| argmin | 1,024 elements | 1,169.0 | 372.9 | 3.13× faster |
| array equiv | 3 elements | 1,494.0 | 476.5 | 3.14× faster |
| frombuffer.offset | 3 elements | 580.5 | 184.9 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,449.0 | 1,417.0 | 3.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,516.5 | 6,851.5 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,042.5 | 1,285.5 | 3.14× faster |
| isneginf | 1,024 elements | 1,753.2 | 557.2 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,748.0 | 1,509.0 | 3.15× faster |
| Array method: prod | 3 elements | 669.3 | 212.7 | 3.15× faster |
| Array method: prod | 1,024 elements | 1,723.4 | 547.6 | 3.15× faster |
| 2D vector negation | pre-existing rows | 362.7 | 115.1 | 3.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,562.5 | 1,128.5 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,546.0 | 489.0 | 3.16× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,869.5 | 1,222.0 | 3.17× faster |
| ix  | 1,024 elements | 1,921.3 | 606.1 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,371.0 | 432.5 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 706.0 | 222.7 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,064.0 | 966.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,878.0 | 1,537.5 | 3.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,818.7 | 573.0 | 3.17× faster |
| 3D vector negation | pre-existing rows | 363.2 | 114.2 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,513.0 | 1,419.0 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.5 | 409.5 | 3.18× faster |
| array equal | 3 elements | 1,216.3 | 380.7 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 651.8 | 204.0 | 3.20× faster |
| Arguments: index range | 8 × 3, float64 | 2,088.6 | 653.4 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,632.0 | 1,134.5 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.5 | 426.5 | 3.20× faster |
| Array method: max | 3 elements | 516.7 | 161.3 | 3.20× faster |
| moveaxis | 1 × 3 | 2,102.6 | 656.0 | 3.21× faster |
| squared length | 1,024 elements | 727.2 | 226.8 | 3.21× faster |
| radians | 1,024 elements | 1,727.1 | 537.7 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,365.5 | 424.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,452.5 | 451.5 | 3.22× faster |
| deg2rad | 1,024 elements | 1,727.9 | 536.9 | 3.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,318.0 | 409.5 | 3.22× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 371.7 | 115.4 | 3.22× faster |
| Arguments: searchsorted right | 512 elements | 963.6 | 299.1 | 3.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,998.9 | 928.6 | 3.23× faster |
| in-place left shift | 1,024 elements | 1,117.5 | 346.0 | 3.23× faster |
| moveaxis | 16 × 64 | 2,130.6 | 659.1 | 3.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 804.0 | 248.5 | 3.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,486.5 | 459.0 | 3.24× faster |
| take | 3 elements | 833.9 | 257.4 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,336.5 | 412.5 | 3.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,319.0 | 405.5 | 3.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 811.0 | 249.0 | 3.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,803.0 | 1,166.0 | 3.26× faster |
| integer positive | 1,024 elements, int64 | 616.5 | 188.7 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 413.0 | 3.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,972.6 | 602.4 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,453.0 | 443.0 | 3.28× faster |
| trace | 32 × 32 | 1,027.3 | 312.7 | 3.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 830.5 | 252.5 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,067.5 | 1,236.5 | 3.29× faster |
| cumsum | 1,024 elements | 3,844.8 | 1,168.0 | 3.29× faster |
| diff | 3 elements | 1,724.6 | 523.7 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,330.5 | 1,010.5 | 3.30× faster |
| ix  | 3 elements | 1,916.1 | 581.2 | 3.30× faster |
| log10 | 1,024 elements | 9,334.8 | 2,828.4 | 3.30× faster |
| integer operator.invert | 1,024 elements, int64 | 619.5 | 187.7 | 3.30× faster |
| in-place power | 1,024 elements | 760.5 | 230.0 | 3.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,568.0 | 474.0 | 3.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 612.8 | 185.1 | 3.31× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,069.3 | 322.7 | 3.31× faster |
| linspace: retstep=True | 512 samples | 5,058.8 | 1,526.4 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,860.0 | 1,164.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,991.5 | 1,202.0 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,788.0 | 1,140.5 | 3.32× faster |
| Arguments: take clip | 8 × 3, float64 | 992.0 | 298.4 | 3.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,691.0 | 1,711.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,528.0 | 459.0 | 3.33× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,376.0 | 413.3 | 3.33× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,053.3 | 316.3 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,304.0 | 390.5 | 3.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,317.5 | 394.5 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,433.5 | 7,904.0 | 3.34× faster |
| Array method: min | 3 elements | 537.9 | 160.8 | 3.35× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,388.5 | 415.0 | 3.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,573.0 | 470.0 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,446.0 | 432.0 | 3.35× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.5 | 407.0 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,145.1 | 937.9 | 3.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,485.9 | 442.6 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,328.5 | 990.5 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,641.5 | 1,081.8 | 3.37× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,562.6 | 3,422.8 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,978.5 | 1,177.5 | 3.38× faster |
| nanmax | 1,024 elements, finite/NaN | 2,840.9 | 840.7 | 3.38× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,026.4 | 303.7 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,634.9 | 4,029.6 | 3.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,511.0 | 1,332.5 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,981.8 | 879.2 | 3.39× faster |
| integer operator.positive | 1,024 elements, int64 | 604.2 | 178.1 | 3.39× faster |
| Array protocol: contains | 1,024 int64 elements | 1,861.9 | 548.1 | 3.40× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,376.9 | 404.9 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,606.0 | 5,471.0 | 3.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,373.4 | 403.8 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,409.5 | 1,001.5 | 3.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,421.0 | 1,004.5 | 3.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,513.0 | 1,031.5 | 3.41× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,383.4 | 2,166.7 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,645.4 | 1,066.8 | 3.42× faster |
| Arguments: fromiter count | 512 Python integers | 10,392.2 | 3,040.7 | 3.42× faster |
| Array method: any | 3 elements | 1,129.4 | 330.4 | 3.42× faster |
| take | 1,024 elements | 2,244.5 | 656.6 | 3.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,437.5 | 1,297.0 | 3.42× faster |
| trace | 1 × 3 | 1,007.0 | 293.7 | 3.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,471.0 | 429.0 | 3.43× faster |
| Output reuse: maximum | 8 × 3, float64 | 637.2 | 185.8 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,488.0 | 433.0 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 898.8 | 261.3 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,855.0 | 3,443.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,443.5 | 1,287.0 | 3.45× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,979.5 | 6,067.5 | 3.46× faster |
| where(condition): 2d | 512 × 2 | 5,479.8 | 1,579.9 | 3.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,523.0 | 1,303.5 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,206.0 | 347.5 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,597.0 | 1,322.0 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,598.0 | 459.5 | 3.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,507.5 | 1,293.5 | 3.48× faster |
| isposinf | 1,024 elements | 2,155.8 | 618.5 | 3.49× faster |
| eye | 32 × 32 | 1,476.1 | 423.4 | 3.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,862.0 | 1,394.0 | 3.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,064.8 | 878.6 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,550.0 | 444.0 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,493.0 | 427.5 | 3.49× faster |
| Output reuse: argmax | 8 × 3, float64 | 907.3 | 258.9 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.5 | 1,393.5 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,098.5 | 5,427.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,524.0 | 1,285.5 | 3.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,829.0 | 517.5 | 3.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,040.5 | 1,709.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,237.0 | 3,462.0 | 3.53× faster |
| Output reuse: stack | 8 × 3, float64 | 2,319.4 | 654.4 | 3.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,051.5 | 1,707.0 | 3.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,021.0 | 288.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,446.0 | 1,252.0 | 3.55× faster |
| logical or | 1,024 elements | 1,605.0 | 451.1 | 3.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,555.0 | 436.5 | 3.56× faster |
| ravel multi index | 3 elements | 948.3 | 266.1 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,094.5 | 3,668.5 | 3.57× faster |
| rollaxis | 1 × 3 | 616.1 | 172.3 | 3.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,505.5 | 421.0 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,683.0 | 1,309.5 | 3.58× faster |
| rollaxis | 16 × 64 | 617.4 | 172.6 | 3.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,971.2 | 551.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,654.5 | 1,300.5 | 3.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 661.8 | 184.9 | 3.58× faster |
| cross | 1,024 × 3 | 22,959.6 | 6,412.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,444.0 | 1,796.5 | 3.59× faster |
| int64 | scalar 1,024 | 290.8 | 81.0 | 3.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,996.5 | 5,563.5 | 3.59× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,307.5 | 363.5 | 3.60× faster |
| intp | scalar 3 | 291.1 | 80.8 | 3.60× faster |
| int64 | scalar 3 | 290.8 | 80.7 | 3.60× faster |
| intp | scalar 1,024 | 292.9 | 81.2 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,317.5 | 919.7 | 3.61× faster |
| linalg.norm | 1,024 elements | 1,137.5 | 315.3 | 3.61× faster |
| fromiter | 1,024 elements | 19,954.4 | 5,530.2 | 3.61× faster |
| Output reuse: cos | 512 × 3, float64 | 10,651.1 | 2,951.2 | 3.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,408.0 | 390.1 | 3.61× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,519.5 | 5,955.5 | 3.61× faster |
| around | 1,024 elements | 1,315.5 | 364.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,972.0 | 3,312.0 | 3.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,744.5 | 1,312.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,746.0 | 7,671.5 | 3.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,296.6 | 634.5 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,621.5 | 3,210.5 | 3.62× faster |
| linspace: endpoint=False | 512 samples | 4,628.0 | 1,277.9 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,757.0 | 1,313.5 | 3.62× faster |
| sin | 1,024 elements | 6,805.8 | 1,879.2 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,209.5 | 333.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,575.5 | 1,259.5 | 3.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,888.0 | 1,345.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,985.0 | 3,292.5 | 3.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,611.7 | 716.8 | 3.64× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,979.5 | 6,029.5 | 3.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,541.5 | 422.5 | 3.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,512.0 | 414.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,563.0 | 1,249.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,881.5 | 1,336.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,833.0 | 3,510.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,131.0 | 3,584.5 | 3.66× faster |
| cos | 1,024 elements | 7,573.0 | 2,063.2 | 3.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,472.0 | 401.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,328.5 | 361.5 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,709.5 | 1,280.0 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,044.0 | 3,537.5 | 3.69× faster |
| stack | 3 elements | 1,827.6 | 495.4 | 3.69× faster |
| Output reuse: equal | 8 × 3, float64 | 622.2 | 168.6 | 3.69× faster |
| Output reuse: less equal | 8 × 3, float64 | 623.8 | 168.8 | 3.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 622.0 | 168.2 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,705.0 | 1,538.5 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,516.0 | 3,102.5 | 3.71× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,368.8 | 637.7 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,695.0 | 1,531.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,657.5 | 1,520.0 | 3.72× faster |
| argwhere | 1,024 elements | 5,147.9 | 1,381.0 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,197.7 | 321.3 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 620.4 | 166.4 | 3.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,912.5 | 5,339.0 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,194.1 | 319.7 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,527.0 | 1,212.0 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,350.5 | 1,698.5 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,418.0 | 3,049.5 | 3.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,691.0 | 1,252.0 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,658.5 | 1,241.5 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.5 | 1,228.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,622.0 | 432.0 | 3.75× faster |
| hstack | 1,024 elements | 1,966.4 | 523.3 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,979.5 | 1,325.0 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 1,000.1 | 265.9 | 3.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,649.5 | 1,234.5 | 3.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,510.0 | 400.5 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,626.5 | 1,227.0 | 3.77× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,682.3 | 445.7 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,724.5 | 1,515.5 | 3.78× faster |
| Output reuse: greater equal | 8 × 3, float64 | 630.3 | 166.8 | 3.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,048.0 | 276.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,033.0 | 1,062.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,900.5 | 1,027.0 | 3.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,771.4 | 992.9 | 3.80× faster |
| Array protocol: iter | 1,024 int64 elements | 29,130.4 | 7,659.8 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,610.5 | 422.5 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,678.5 | 3,062.5 | 3.81× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,072.5 | 5,777.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,091.0 | 1,331.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,425.0 | 3,245.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,469.5 | 3,250.0 | 3.84× faster |
| Output reuse: sin | 512 × 3, float64 | 10,437.7 | 2,720.4 | 3.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,718.0 | 1,229.5 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,949.0 | 1,029.0 | 3.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,236.0 | 582.0 | 3.84× faster |
| repeat | 3 elements | 824.2 | 214.3 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,240.5 | 322.5 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,076.0 | 1,059.0 | 3.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,109.5 | 807.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,070.5 | 2,869.0 | 3.86× faster |
| full like | 3 elements | 844.6 | 218.5 | 3.87× faster |
| sin out | 512 elements | 4,355.0 | 1,126.5 | 3.87× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,433.6 | 629.3 | 3.87× faster |
| Output reuse: greater | 8 × 3, float64 | 646.0 | 166.9 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,903.0 | 3,579.0 | 3.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,935.0 | 1,526.0 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,973.0 | 3,579.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,898.0 | 3,558.0 | 3.91× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,406.0 | 359.5 | 3.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,572.5 | 1,424.5 | 3.91× faster |
| expand dims | 1,024 elements | 1,270.0 | 324.3 | 3.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,606.5 | 1,431.5 | 3.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,821.9 | 975.1 | 3.92× faster |
| outer | 1,024 elements | 12,199.6 | 3,108.4 | 3.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,507.5 | 638.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,870.0 | 1,237.5 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 951.3 | 241.6 | 3.94× faster |
| expand dims | 3 elements | 1,275.5 | 323.9 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 851.4 | 216.1 | 3.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 870.5 | 220.7 | 3.94× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,856.8 | 470.6 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,073.0 | 1,285.0 | 3.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,501.5 | 3,161.5 | 3.95× faster |
| identity | 2 × 2 | 1,413.3 | 357.3 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,519.5 | 2,910.5 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,656.5 | 3,197.0 | 3.96× faster |
| Output reuse: tan | 512 × 3, float64 | 11,309.1 | 2,853.7 | 3.96× faster |
| in-place bitwise and | 1,024 elements | 1,096.0 | 276.5 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,203.5 | 2,823.0 | 3.97× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,420.5 | 609.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,530.5 | 2,893.0 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,105.5 | 1,280.0 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 847.4 | 212.2 | 3.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.5 | 581.0 | 4.00× faster |
| rad2deg | 1,024 elements | 1,731.7 | 433.2 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,039.0 | 1,260.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,135.6 | 283.9 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 855.8 | 213.8 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,945.5 | 984.5 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 872.1 | 217.6 | 4.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,272.0 | 563.5 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 871.5 | 215.8 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,170.4 | 289.7 | 4.04× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,699.5 | 420.6 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,384.5 | 342.5 | 4.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,015.5 | 1,240.5 | 4.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,993.8 | 987.6 | 4.04× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,334.0 | 576.5 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,404.5 | 3,306.0 | 4.05× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,520.5 | 1,361.0 | 4.06× faster |
| degrees | 1,024 elements | 1,739.4 | 428.7 | 4.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 880.6 | 217.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,550.5 | 628.5 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,008.0 | 1,233.5 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 907.5 | 223.5 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,546.0 | 627.0 | 4.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,678.5 | 905.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,482.0 | 610.5 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,462.0 | 3,556.0 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,710.5 | 420.5 | 4.07× faster |
| broadcast shapes | 3 elements | 1,121.2 | 275.4 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,125.5 | 276.2 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 572.2 | 140.4 | 4.08× faster |
| unique: return index | 512 elements | 14,436.7 | 3,541.6 | 4.08× faster |
| round | 1,024 elements | 1,305.4 | 320.2 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 612.5 | 4.08× faster |
| amax | 1,024 elements | 1,437.2 | 352.1 | 4.08× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,600.0 | 2,106.6 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 898.6 | 219.9 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,227.0 | 1,278.0 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 884.3 | 215.6 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,698.0 | 1,387.5 | 4.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,687.5 | 4,792.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,407.5 | 585.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,080.5 | 1,235.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,123.0 | 1,244.0 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 902.9 | 219.2 | 4.12× faster |
| clip | 1,024 elements | 2,307.1 | 560.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,589.0 | 870.5 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 912.3 | 221.2 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,351.5 | 570.0 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,176.7 | 285.2 | 4.13× faster |
| tan | 1,024 elements | 8,117.1 | 1,964.7 | 4.13× faster |
| linalg.det | 32 × 32 | 9,619.6 | 2,326.4 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,498.5 | 604.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,437.0 | 1,555.5 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,597.0 | 1,834.5 | 4.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,096.5 | 988.5 | 4.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,198.0 | 1,011.5 | 4.15× faster |
| amin | 1,024 elements | 1,451.8 | 349.6 | 4.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,002.9 | 481.7 | 4.16× faster |
| full | 3 elements | 698.6 | 167.7 | 4.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.0 | 583.0 | 4.17× faster |
| meshgrid | two 32-element vectors | 11,750.7 | 2,819.2 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.0 | 210.3 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 908.9 | 217.9 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,524.5 | 605.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,457.0 | 3,218.5 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,390.0 | 332.0 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 902.1 | 214.8 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,365.5 | 3,180.5 | 4.20× faster |
| Array method: any | 1,024 elements | 1,374.2 | 326.9 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,520.0 | 5,347.0 | 4.21× faster |
| determinant | 32 × 32 | 9,628.7 | 2,282.3 | 4.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,136.0 | 1,217.0 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,590.0 | 5,346.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,794.0 | 1,607.5 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,406.5 | 3,171.0 | 4.23× faster |
| ones | 1,024 elements | 1,088.9 | 257.1 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,225.5 | 997.0 | 4.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,570.2 | 1,313.2 | 4.24× faster |
| identity | 32 × 32 | 1,893.3 | 446.3 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,423.0 | 571.0 | 4.24× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,353.5 | 2,203.1 | 4.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,878.7 | 442.1 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,872.5 | 440.2 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 887.3 | 208.2 | 4.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,670.0 | 1,330.0 | 4.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,327.0 | 1,718.5 | 4.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,209.0 | 283.5 | 4.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,460.5 | 1,514.0 | 4.27× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,409.6 | 2,197.2 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,542.5 | 593.5 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 564.0 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 328.5 | 4.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 722.7 | 168.2 | 4.30× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 761.0 | 177.0 | 4.30× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,460.0 | 1,967.7 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,093.0 | 5,131.0 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,218.5 | 515.0 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.5 | 345.0 | 4.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,167.5 | 5,136.5 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,430.0 | 563.0 | 4.32× faster |
| Output reuse: sum | 512 × 3, float64 | 8,884.7 | 2,056.5 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,562.0 | 5,200.5 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,274.0 | 524.0 | 4.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,337.0 | 537.0 | 4.35× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,541.5 | 354.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,386.0 | 547.5 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,451.5 | 562.0 | 4.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,038.0 | 695.5 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,584.5 | 5,168.0 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,436.0 | 328.5 | 4.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,293.0 | 982.0 | 4.37× faster |
| vecdot | 3 elements | 688.5 | 157.4 | 4.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,295.0 | 296.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,652.0 | 1,063.0 | 4.38× faster |
| in-place bitwise xor | 1,024 elements | 1,127.5 | 257.5 | 4.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,807.5 | 1,553.5 | 4.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,402.5 | 319.5 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,828.5 | 4,972.5 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,973.0 | 5,000.0 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,826.0 | 1,552.5 | 4.40× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 717.7 | 163.2 | 4.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,620.5 | 1,050.5 | 4.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 327.5 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,635.5 | 1,051.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,436.0 | 552.5 | 4.41× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 721.8 | 163.7 | 4.41× faster |
| integer power | 1,024 elements, int64 | 2,393.4 | 542.4 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,671.5 | 1,285.0 | 4.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,445.0 | 326.5 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,529.5 | 345.5 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,446.0 | 326.5 | 4.43× faster |
| integer pow | 1,024 elements, int64 | 2,392.9 | 540.2 | 4.43× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 720.1 | 162.5 | 4.43× faster |
| Output reuse: std | 512 × 3, float64 | 29,699.8 | 6,695.7 | 4.44× faster |
| interp | 1,024 elements | 7,259.7 | 1,635.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,841.5 | 864.5 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,435.0 | 772.8 | 4.44× faster |
| Output reuse: left shift | 8 × 3, int64 | 727.5 | 163.3 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.0 | 255.0 | 4.46× faster |
| in-place bitwise or | 1,024 elements | 1,110.0 | 248.5 | 4.47× faster |
| matmul | 3 elements | 727.3 | 162.7 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,506.0 | 560.5 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,617.0 | 1,255.5 | 4.47× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,395.0 | 534.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,539.5 | 566.0 | 4.49× faster |
| where | 3 elements | 808.6 | 180.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,373.0 | 528.0 | 4.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,649.5 | 812.0 | 4.49× faster |
| sinh | 1,024 elements | 13,893.4 | 3,084.8 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,505.5 | 556.0 | 4.51× faster |
| ravel multi index | 1,024 elements | 5,729.9 | 1,269.8 | 4.51× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,534.0 | 561.0 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,850.0 | 1,512.5 | 4.53× faster |
| positive | 1,024 elements | 824.9 | 181.7 | 4.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,644.0 | 1,241.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,440.0 | 536.5 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,754.0 | 605.0 | 4.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,100.3 | 2,656.5 | 4.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,622.5 | 1,232.5 | 4.56× faster |
| bincount | 1,024 elements | 1,275.6 | 279.3 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,579.0 | 564.0 | 4.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,434.2 | 750.6 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,398.5 | 523.5 | 4.58× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 652.8 | 142.4 | 4.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.0 | 309.5 | 4.58× faster |
| integer operator.power | 1,024 elements, int64 | 2,397.0 | 522.4 | 4.59× faster |
| ones like | 1,024 elements | 1,361.1 | 296.5 | 4.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,753.0 | 817.5 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,548.0 | 554.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,431.5 | 529.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,442.0 | 531.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.5 | 598.0 | 4.60× faster |
| Output reuse: var | 512 × 3, float64 | 28,615.9 | 6,208.7 | 4.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,917.5 | 632.8 | 4.61× faster |
| 2D vector addition | existing row, tuple as right operand | 694.7 | 150.4 | 4.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,941.4 | 636.7 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,128.5 | 5,872.0 | 4.62× faster |
| count nonzero | 1,024 elements | 788.2 | 170.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,524.5 | 545.0 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,441.5 | 526.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,553.5 | 550.5 | 4.64× faster |
| fabs | 1,024 elements | 1,754.8 | 377.6 | 4.65× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 946.5 | 203.6 | 4.65× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,313.4 | 2,862.1 | 4.65× faster |
| broadcast to | 1,024 elements | 2,155.1 | 462.9 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,724.5 | 584.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,538.5 | 544.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,624.5 | 562.5 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,470.5 | 315.0 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,336.0 | 928.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,326.0 | 498.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,540.0 | 5,891.5 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,971.0 | 848.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,282.5 | 1,128.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,519.5 | 1,179.0 | 4.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 242.5 | 4.68× faster |
| broadcast to | 3 elements | 2,167.3 | 462.4 | 4.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,507.0 | 534.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,462.5 | 524.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,416.0 | 514.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,629.0 | 559.5 | 4.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,293.5 | 913.5 | 4.70× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,474.0 | 313.5 | 4.70× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,131.1 | 2,154.7 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,673.5 | 568.5 | 4.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,467.0 | 524.5 | 4.70× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,327.8 | 6,445.3 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,190.5 | 1,102.0 | 4.71× faster |
| Arguments: std correction | 512 × 3, float64 | 29,513.4 | 6,264.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,356.5 | 499.5 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 665.7 | 141.1 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,360.5 | 500.0 | 4.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,573.0 | 545.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.5 | 572.0 | 4.72× faster |
| 2D vector addition | existing row, tuple as left operand | 695.7 | 147.3 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,478.0 | 524.0 | 4.73× faster |
| 3D vector addition | existing row, tuple as right operand | 728.1 | 153.8 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,344.5 | 284.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 696.8 | 147.1 | 4.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.0 | 563.0 | 4.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,586.5 | 968.0 | 4.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,636.5 | 556.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,164.0 | 5,516.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 697.3 | 147.0 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,222.0 | 257.5 | 4.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,805.0 | 1,223.0 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 28,484.6 | 5,997.1 | 4.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.5 | 243.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,534.0 | 1,164.0 | 4.75× faster |
| repeat | 1,024 elements | 2,794.4 | 587.6 | 4.76× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,567.5 | 6,421.3 | 4.76× faster |
| Output reuse: stack | 512 × 3, float64 | 7,132.2 | 1,497.6 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,473.0 | 519.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,647.5 | 555.5 | 4.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,264.5 | 4,460.5 | 4.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,459.5 | 1,773.5 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 693.1 | 145.2 | 4.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,994.5 | 1,046.0 | 4.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,128.0 | 4,423.0 | 4.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,293.5 | 5,499.5 | 4.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,972.0 | 4,595.5 | 4.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,753.5 | 1,203.0 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,095.0 | 4,409.0 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,587.5 | 540.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,078.0 | 1,059.5 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,850.3 | 594.7 | 4.79× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,261.5 | 263.0 | 4.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,060.5 | 4,593.5 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,174.5 | 244.5 | 4.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,168.5 | 243.0 | 4.81× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,473.0 | 514.0 | 4.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,479.0 | 722.9 | 4.81× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,258.1 | 1,299.6 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,349.0 | 487.5 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,183.0 | 245.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,649.0 | 549.5 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,221.0 | 253.0 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 704.3 | 145.9 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,386.0 | 494.0 | 4.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,850.0 | 4,521.0 | 4.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,171.0 | 1,689.5 | 4.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,607.0 | 4,461.0 | 4.84× faster |
| interp.unordered | 1,024 elements | 61,479.1 | 12,679.3 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,268.5 | 261.5 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,538.0 | 523.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,415.0 | 497.5 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 730.7 | 150.4 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,718.0 | 969.0 | 4.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.0 | 240.0 | 4.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,430.5 | 498.5 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,015.5 | 1,028.5 | 4.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,488.0 | 510.0 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 726.9 | 148.9 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,583.5 | 938.5 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 732.8 | 149.9 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 689.1 | 140.7 | 4.90× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,606.4 | 6,037.3 | 4.90× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,178.6 | 5,945.0 | 4.91× faster |
| prod | 1,024 elements | 2,409.2 | 490.2 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 728.4 | 148.0 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,197.0 | 4,510.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,224.5 | 451.5 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,122.5 | 1,033.5 | 4.96× faster |
| nonzero | 1,024 elements | 2,879.4 | 580.6 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,751.0 | 1,159.5 | 4.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,259.3 | 858.7 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,672.5 | 1,143.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,639.5 | 532.0 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 679.8 | 137.0 | 4.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,606.0 | 927.5 | 4.97× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,400.7 | 1,485.2 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 721.7 | 144.6 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,344.5 | 269.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,560.0 | 512.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,178.5 | 235.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 511.5 | 5.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,201.5 | 239.0 | 5.03× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,077.0 | 214.0 | 5.03× faster |
| Array method: sum | 3 elements | 512.0 | 101.7 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,440.0 | 1,080.5 | 5.03× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,701.0 | 536.4 | 5.04× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,333.0 | 264.5 | 5.04× faster |
| Array method: mean | 1,024 elements | 2,254.6 | 447.2 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,212.5 | 240.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,238.0 | 245.0 | 5.05× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,006.0 | 199.0 | 5.06× faster |
| flatnonzero | 1,024 elements | 3,401.0 | 672.5 | 5.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,542.0 | 699.7 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,770.0 | 1,138.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,629.5 | 913.0 | 5.07× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,201.6 | 432.8 | 5.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,345.0 | 460.5 | 5.09× faster |
| outer | 3 elements | 1,753.0 | 344.1 | 5.09× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,202.5 | 236.0 | 5.10× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 948.5 | 186.0 | 5.10× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 950.0 | 186.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,427.5 | 474.5 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,535.0 | 495.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,928.0 | 1,155.5 | 5.13× faster |
| integer operator.matmul | 3 elements, int64 | 730.9 | 142.2 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,774.5 | 1,123.0 | 5.14× faster |
| meshgrid | two 3-element vectors | 10,494.5 | 2,039.8 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,428.0 | 470.5 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,378.0 | 847.5 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,328.0 | 257.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,599.0 | 1,079.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,456.0 | 471.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,924.0 | 1,135.5 | 5.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,702.0 | 901.0 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,503.5 | 479.0 | 5.23× faster |
| zeros like: dtype=bool | 8 elements | 1,053.2 | 201.4 | 5.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,335.5 | 446.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.0 | 441.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,401.0 | 1,793.0 | 5.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,215.5 | 231.5 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,365.5 | 450.5 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,045.0 | 199.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,474.0 | 471.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,380.5 | 1,024.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,596.5 | 494.0 | 5.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,603.0 | 494.5 | 5.26× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,069.1 | 773.0 | 5.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 982.5 | 186.5 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,569.5 | 1,057.0 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,330.0 | 252.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,578.5 | 867.5 | 5.28× faster |
| split | 1,024 elements | 6,395.0 | 1,210.4 | 5.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,753.0 | 898.0 | 5.29× faster |
| array split | 1,024 elements | 5,898.0 | 1,114.3 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,438.5 | 460.5 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,743.5 | 1,084.5 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,609.5 | 492.5 | 5.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,337.5 | 441.0 | 5.30× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,050.5 | 198.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,413.5 | 454.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,379.0 | 448.0 | 5.31× faster |
| arctan2 | 1,024 elements | 16,647.0 | 3,133.9 | 5.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,400.0 | 828.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,439.5 | 458.5 | 5.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,384.0 | 259.0 | 5.34× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,405.1 | 1,010.9 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,660.0 | 1,058.5 | 5.35× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,343.0 | 438.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,483.0 | 464.0 | 5.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,097.0 | 952.0 | 5.35× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,422.1 | 1,012.6 | 5.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,210.5 | 412.5 | 5.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,227.5 | 7,691.5 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,992.5 | 931.0 | 5.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,561.5 | 1,596.0 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,317.0 | 245.5 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,492.5 | 1,023.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,748.0 | 1,070.0 | 5.37× faster |
| Array protocol: repr | 1,024 int64 elements | 29,491.9 | 5,488.9 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,511.0 | 467.0 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,348.0 | 436.0 | 5.39× faster |
| around | 3 elements | 955.9 | 177.3 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,672.0 | 495.0 | 5.40× faster |
| array | 1,024 elements | 30,110.7 | 5,577.3 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,452.0 | 454.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,372.5 | 439.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,514.0 | 465.0 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,591.0 | 478.0 | 5.42× faster |
| searchsorted | 3 elements | 901.8 | 166.3 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,250.5 | 968.0 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,613.0 | 850.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,236.0 | 411.0 | 5.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,364.0 | 434.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,352.0 | 430.5 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,379.5 | 435.5 | 5.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,408.5 | 440.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,311.5 | 1,700.5 | 5.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,324.0 | 241.5 | 5.48× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,313.0 | 239.3 | 5.49× faster |
| Output reuse: mean | 512 × 3, float64 | 11,458.2 | 2,087.8 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,591.0 | 471.5 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,894.5 | 890.0 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 1,106.6 | 200.7 | 5.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,349.0 | 426.0 | 5.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,799.0 | 1,233.0 | 5.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,585.9 | 468.8 | 5.52× faster |
| array split | 3 elements | 5,113.9 | 925.6 | 5.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,229.0 | 940.5 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,271.5 | 408.5 | 5.56× faster |
| Array method: all | 3 elements | 974.6 | 175.2 | 5.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.0 | 460.5 | 5.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.5 | 416.5 | 5.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,314.8 | 595.7 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,276.5 | 409.0 | 5.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,787.1 | 2,117.3 | 5.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,679.0 | 836.5 | 5.59× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,606.9 | 465.5 | 5.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,711.5 | 7,263.0 | 5.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,323.0 | 413.5 | 5.62× faster |
| Arguments: interp period | 8 elements | 9,257.8 | 1,647.7 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,146.9 | 203.9 | 5.62× faster |
| split | 3 elements | 5,723.0 | 1,016.5 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 1,058.1 | 187.8 | 5.63× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,907.9 | 865.5 | 5.67× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,711.3 | 829.9 | 5.68× faster |
| zeros like: dtype=float | 8 elements | 1,063.7 | 187.3 | 5.68× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,933.4 | 514.4 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,854.0 | 851.0 | 5.70× faster |
| zeros like: dtype=int | 512 elements | 1,257.4 | 219.8 | 5.72× faster |
| Output reuse: round | 8 × 3, float64 | 924.8 | 161.5 | 5.73× faster |
| zeros like: dtype=float | 512 elements | 1,266.6 | 220.9 | 5.73× faster |
| operator.matmul | 3 elements | 750.8 | 130.7 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,250.5 | 914.0 | 5.74× faster |
| in-place bitwise and | 3 elements | 810.5 | 141.0 | 5.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,882.5 | 849.0 | 5.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,402.7 | 416.6 | 5.77× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,047.8 | 3,627.7 | 5.80× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,728.1 | 297.6 | 5.81× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,909.7 | 1,016.0 | 5.82× faster |
| in-place left shift | 3 elements | 833.0 | 143.0 | 5.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,366.0 | 1,091.5 | 5.83× faster |
| in-place bitwise xor | 3 elements | 823.5 | 141.0 | 5.84× faster |
| inner | 3 elements | 699.3 | 119.7 | 5.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,385.5 | 750.5 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,863.5 | 831.0 | 5.85× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,515.0 | 2,122.3 | 5.90× faster |
| interp.periodic | 3 elements | 8,781.0 | 1,476.8 | 5.95× faster |
| in-place bitwise or | 3 elements | 839.0 | 141.0 | 5.95× faster |
| in-place mod | 3 elements | 840.0 | 141.0 | 5.96× faster |
| Output reuse: take | 512 × 3, float64 | 3,502.9 | 586.4 | 5.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,301.0 | 1,053.0 | 5.98× faster |
| isclose | 1,024 elements | 16,978.3 | 2,828.8 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,709.5 | 783.5 | 6.01× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,376.0 | 1,555.3 | 6.03× faster |
| in-place right shift | 3 elements | 860.5 | 142.5 | 6.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,963.5 | 656.0 | 6.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,131.0 | 840.0 | 6.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,153.9 | 843.1 | 6.11× faster |
| hstack | 3 elements | 1,198.0 | 195.9 | 6.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,945.9 | 2,096.3 | 6.18× faster |
| Array method: mean | 3 elements | 1,917.0 | 309.5 | 6.19× faster |
| 2D vector cross product | pre-existing rows | 444.1 | 71.4 | 6.22× faster |
| argmax | 3 elements | 933.6 | 149.0 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,537.5 | 1,358.5 | 6.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,317.4 | 2,914.6 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,529.5 | 1,350.5 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,249.0 | 1,305.5 | 6.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,950.5 | 1,098.0 | 6.33× faster |
| ones like | 3 elements | 1,041.6 | 164.3 | 6.34× faster |
| argmin | 3 elements | 980.3 | 154.4 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,903.5 | 1,081.5 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,979.0 | 623.0 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,227.9 | 348.7 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,511.0 | 1,324.5 | 6.43× faster |
| sum | 1,024 elements | 1,515.3 | 235.8 | 6.43× faster |
| mod | 1,024 elements | 8,105.5 | 1,260.7 | 6.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,196.5 | 341.5 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,662.0 | 1,345.5 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,426.5 | 1,307.5 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,567.0 | 1,329.0 | 6.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,265.1 | 660.8 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,438.0 | 1,297.5 | 6.50× faster |
| round | 3 elements | 866.4 | 132.5 | 6.54× faster |
| ptp | 3 elements | 1,980.3 | 302.8 | 6.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,877.0 | 1,047.0 | 6.57× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,754.0 | 267.0 | 6.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,555.6 | 10,394.4 | 6.60× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,911.6 | 10,402.8 | 6.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,794.4 | 5,543.6 | 6.64× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,483.7 | 976.0 | 6.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,488.4 | 523.6 | 6.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,058.0 | 608.0 | 6.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,796.5 | 1,168.0 | 6.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,310.0 | 346.0 | 6.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,790.0 | 1,166.5 | 6.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,351.5 | 349.5 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,902.5 | 577.0 | 6.76× faster |
| linspace | 1,024 elements | 5,111.5 | 753.0 | 6.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,290.5 | 1,368.4 | 6.79× faster |
| remainder | 1,024 elements | 8,104.1 | 1,173.3 | 6.91× faster |
| zeros like | 1,024 elements | 1,224.2 | 177.1 | 6.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,456.5 | 353.0 | 6.96× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,411.3 | 202.0 | 6.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,225.0 | 318.0 | 7.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,890.0 | 268.3 | 7.04× faster |
| tile | 1,024 elements | 2,873.1 | 407.5 | 7.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,947.5 | 1,688.5 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,848.0 | 402.0 | 7.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,384.5 | 335.5 | 7.11× faster |
| Arguments: unique options | 512 elements | 31,102.9 | 4,330.9 | 7.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,296.5 | 319.0 | 7.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,331.5 | 323.5 | 7.21× faster |
| cumsum | 3 elements | 1,304.4 | 180.7 | 7.22× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,908.3 | 4,414.4 | 7.23× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,655.5 | 2,440.0 | 7.24× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,218.0 | 306.5 | 7.24× faster |
| Output reuse: take | 8 × 3, float64 | 1,498.6 | 206.2 | 7.27× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,526.5 | 347.0 | 7.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,199.0 | 302.0 | 7.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,665.7 | 8,602.4 | 7.28× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,469.8 | 613.2 | 7.29× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,097.0 | 8,632.1 | 7.31× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,469.6 | 610.0 | 7.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,434.5 | 331.5 | 7.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,708.5 | 368.5 | 7.35× faster |
| allclose | 1,024 elements | 19,026.0 | 2,587.8 | 7.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,805.2 | 245.3 | 7.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,380.0 | 323.0 | 7.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,975.0 | 402.5 | 7.39× faster |
| Output reuse: amin | 512 × 3, float64 | 18,820.1 | 2,542.1 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,806.0 | 378.5 | 7.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,112.0 | 416.5 | 7.47× faster |
| ones | 3 elements | 811.5 | 108.2 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,801.1 | 240.1 | 7.50× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,361.1 | 1,646.8 | 7.51× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,532.0 | 337.0 | 7.51× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,917.5 | 388.0 | 7.52× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,437.0 | 589.6 | 7.53× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,590.0 | 344.0 | 7.53× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,108.5 | 280.0 | 7.53× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,896.0 | 382.5 | 7.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,723.5 | 621.2 | 7.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,965.2 | 3,672.8 | 7.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,640.5 | 215.3 | 7.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,780.0 | 364.0 | 7.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,114.5 | 276.0 | 7.66× faster |
| indices | 2 × 2 | 2,391.2 | 312.0 | 7.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,033.0 | 395.5 | 7.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,325.0 | 302.5 | 7.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,409.5 | 313.0 | 7.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,694.0 | 349.0 | 7.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,832.5 | 366.5 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,397.5 | 309.0 | 7.76× faster |
| random.uniform | 3 elements | 1,711.3 | 219.9 | 7.78× faster |
| var | 1,024 elements | 10,202.4 | 1,309.0 | 7.79× faster |
| linspace: dtype=int64 | 8 samples | 5,334.4 | 683.7 | 7.80× faster |
| isneginf | 3 elements | 1,200.4 | 153.5 | 7.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,212.0 | 282.5 | 7.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,655.8 | 211.2 | 7.84× faster |
| std | 1,024 elements | 10,734.4 | 1,366.9 | 7.85× faster |
| zeros like | 3 elements | 920.0 | 116.8 | 7.88× faster |
| clip | 3 elements | 1,756.4 | 222.5 | 7.89× faster |
| Output reuse: amax | 8 × 3, float64 | 2,066.9 | 261.8 | 7.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,172.0 | 274.5 | 7.91× faster |
| 2D vector dot product | pre-existing rows | 544.4 | 68.7 | 7.92× faster |
| unique: return index | 8 elements | 4,693.0 | 591.7 | 7.93× faster |
| 3D vector dot product | pre-existing rows | 545.5 | 68.6 | 7.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,252.5 | 282.5 | 7.97× faster |
| operator.divmod | 1,024 elements | 10,128.5 | 1,269.0 | 7.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,894.0 | 362.0 | 7.99× faster |
| Output reuse: amin | 8 × 3, float64 | 2,113.9 | 263.9 | 8.01× faster |
| dot | 3 elements | 550.4 | 68.6 | 8.02× faster |
| Output reuse: all | 8 × 3, float64 | 1,925.6 | 240.0 | 8.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,355.5 | 293.5 | 8.03× faster |
| diagflat | 32 elements | 4,250.7 | 529.1 | 8.03× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,190.0 | 272.0 | 8.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,824.5 | 350.0 | 8.07× faster |
| any | 3 elements | 1,726.1 | 213.7 | 8.08× faster |
| nansum | 1,024 elements, finite/NaN | 7,108.9 | 878.7 | 8.09× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,374.5 | 293.0 | 8.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,867.0 | 353.0 | 8.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,304.0 | 283.5 | 8.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,765.5 | 2,677.0 | 8.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,411.5 | 295.5 | 8.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,900.5 | 353.5 | 8.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,131.5 | 989.0 | 8.22× faster |
| integer divmod | 1,024 elements, int64 | 10,209.1 | 1,239.3 | 8.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,407.0 | 291.5 | 8.26× faster |
| Output reuse: any | 8 × 3, float64 | 1,914.7 | 231.7 | 8.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,019.5 | 365.0 | 8.27× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,403.0 | 289.5 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,524.0 | 304.0 | 8.30× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,460.5 | 175.4 | 8.33× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,226.2 | 147.1 | 8.34× faster |
| mean | 1,024 elements | 2,572.2 | 307.2 | 8.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,319.0 | 275.0 | 8.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,619.0 | 310.0 | 8.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 261.5 | 8.50× faster |
| linspace: dtype=float64 | 8 samples | 4,632.0 | 544.2 | 8.51× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,199.9 | 2,371.4 | 8.52× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,973.5 | 349.0 | 8.52× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,900.5 | 574.0 | 8.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,873.5 | 3,380.0 | 8.54× faster |
| Output reuse: amax | 512 × 3, float64 | 18,789.5 | 2,178.8 | 8.62× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,591.0 | 184.2 | 8.64× faster |
| linspace: dtype=bool | 8 samples | 5,092.9 | 589.4 | 8.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,492.0 | 286.5 | 8.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,175.0 | 365.0 | 8.70× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,023.1 | 577.1 | 8.70× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,670.8 | 191.3 | 8.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,103.0 | 240.5 | 8.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,937.9 | 563.2 | 8.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,854.5 | 2,931.9 | 8.82× faster |
| prod | 3 elements | 1,336.0 | 151.4 | 8.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,257.5 | 254.5 | 8.87× faster |
| diagflat | 3 elements | 3,875.8 | 434.1 | 8.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,277.0 | 255.0 | 8.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,881.0 | 320.5 | 8.99× faster |
| cumprod | 3 elements | 1,234.5 | 137.2 | 9.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,576.5 | 1,729.5 | 9.01× faster |
| determinant | 3 × 3 | 2,358.4 | 260.9 | 9.04× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,266.5 | 250.5 | 9.05× faster |
| linalg.det | 3 × 3 | 2,370.2 | 261.5 | 9.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,616.8 | 2,156.2 | 9.10× faster |
| linspace: endpoint=False | 8 samples | 3,788.2 | 415.0 | 9.13× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,316.0 | 253.5 | 9.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,714.6 | 2,157.6 | 9.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,410.0 | 2,231.9 | 9.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,211.5 | 2,839.5 | 9.23× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,261.0 | 243.5 | 9.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,854.9 | 629.4 | 9.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,509.5 | 269.0 | 9.33× faster |
| squared length | 3 elements | 596.6 | 63.9 | 9.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,308.5 | 1,631.5 | 9.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,977.0 | 1,590.5 | 9.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,241.5 | 2,997.5 | 9.42× faster |
| 3D vector squared length | pre-existing rows | 601.4 | 63.6 | 9.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,372.5 | 1,625.0 | 9.46× faster |
| Output reuse: all | 512 × 3, float64 | 8,409.5 | 885.5 | 9.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,284.5 | 1,607.5 | 9.51× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.5 | 240.5 | 9.57× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,891.8 | 2,079.5 | 9.57× faster |
| 2D vector squared length | pre-existing rows | 602.2 | 62.9 | 9.57× faster |
| any | 1,024 elements | 2,090.2 | 214.2 | 9.76× faster |
| Output reuse: prod | 512 × 3, float64 | 8,578.5 | 878.0 | 9.77× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,614.8 | 266.0 | 9.83× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,766.5 | 177.2 | 9.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,987.7 | 196.6 | 10.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,848.5 | 1,947.2 | 10.19× faster |
| linspace: retstep=True | 8 samples | 4,407.7 | 432.1 | 10.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,298.0 | 1,498.5 | 10.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,550.6 | 151.3 | 10.25× faster |
| isposinf | 3 elements | 1,574.1 | 152.9 | 10.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,629.9 | 347.9 | 10.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,844.3 | 265.7 | 10.70× faster |
| amin | 3 elements | 1,204.6 | 111.4 | 10.81× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,731.9 | 341.2 | 10.94× faster |
| amax | 3 elements | 1,222.7 | 111.0 | 11.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,951.1 | 267.6 | 11.03× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,595.2 | 597.6 | 11.04× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,166.2 | 195.1 | 11.10× faster |
| sum | 3 elements | 1,261.6 | 112.5 | 11.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,898.3 | 258.2 | 11.23× faster |
| unravel index | 1,024 elements | 15,376.0 | 1,366.5 | 11.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,352.9 | 5,403.6 | 11.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,685.2 | 5,423.4 | 11.56× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,821.4 | 5,409.2 | 11.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,552.0 | 390.0 | 11.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,568.5 | 1,074.0 | 11.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,608.2 | 5,419.7 | 11.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,562.5 | 387.5 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,506.5 | 1,062.0 | 11.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,634.0 | 1,072.5 | 11.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,336.3 | 5,445.3 | 11.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,541.8 | 5,460.4 | 11.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,550.5 | 1,057.5 | 11.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,765.8 | 5,436.4 | 11.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,021.2 | 5,361.7 | 11.94× faster |
| nansum | 3 elements, finite/NaN | 3,566.3 | 296.3 | 12.04× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,180.3 | 1,503.6 | 12.09× faster |
| mean | 3 elements | 2,196.6 | 179.2 | 12.26× faster |
| integer remainder | 1,024 elements, int64 | 8,384.5 | 674.7 | 12.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,401.5 | 354.0 | 12.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,408.5 | 353.0 | 12.49× faster |
| tile | 3 elements | 2,389.5 | 191.1 | 12.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,443.4 | 667.3 | 12.65× faster |
| integer mod | 1,024 elements, int64 | 8,472.5 | 667.4 | 12.69× faster |
| linalg.norm | 3 elements | 1,040.1 | 81.6 | 12.75× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,260.9 | 5,423.3 | 12.77× faster |
| roll | 1,024 elements | 6,477.6 | 501.0 | 12.93× faster |
| 2D vector length (norm) | pre-existing rows | 1,042.0 | 80.5 | 12.94× faster |
| 3D vector length (norm) | pre-existing rows | 1,059.0 | 81.3 | 13.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,786.0 | 1,053.5 | 13.09× faster |
| integer floor divide | 1,024 elements, int64 | 8,271.6 | 630.5 | 13.12× faster |
| argwhere | 3 elements | 1,935.0 | 146.3 | 13.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,938.0 | 1,051.0 | 13.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,641.0 | 1,023.0 | 13.33× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,293.1 | 4,820.6 | 13.34× faster |
| 3D vector distance | pre-existing rows | 1,505.9 | 112.9 | 13.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,227.0 | 1,213.4 | 13.37× faster |
| distance | 3 elements | 1,517.0 | 113.1 | 13.41× faster |
| 2D vector distance | pre-existing rows | 1,506.9 | 112.2 | 13.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,761.0 | 1,024.5 | 13.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,627.5 | 2,128.5 | 13.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,842.0 | 1,990.0 | 13.49× faster |
| Output reuse: any | 512 × 3, float64 | 7,613.4 | 563.9 | 13.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,588.2 | 5,361.3 | 13.54× faster |
| squared distance | 3 elements | 990.1 | 72.7 | 13.62× faster |
| operator.floordiv | 1,024 elements | 8,338.8 | 610.8 | 13.65× faster |
| unique: axis=0, return counts | 512 × 2 | 195,732.5 | 14,205.5 | 13.78× faster |
| 3D vector squared distance | pre-existing rows | 1,002.7 | 72.6 | 13.81× faster |
| 2D vector squared distance | pre-existing rows | 991.5 | 71.6 | 13.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,985.5 | 359.5 | 13.87× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,991.7 | 19,525.2 | 13.98× faster |
| all | 3 elements | 1,722.8 | 123.2 | 13.98× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,076.1 | 1,647.0 | 14.01× faster |
| random.seed | seed value | 1,382.3 | 98.5 | 14.03× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,857.8 | 199.6 | 14.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,160.5 | 913.9 | 14.40× faster |
| unique: axis=0, return index | 512 × 2 | 206,438.2 | 14,017.1 | 14.73× faster |
| Output reuse: mean | 8 × 3, float64 | 3,999.7 | 271.5 | 14.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,499.8 | 169.5 | 14.75× faster |
| normalize | 3 elements | 1,763.0 | 117.9 | 14.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,687.6 | 4,705.3 | 15.02× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,756.5 | 1,903.5 | 15.11× faster |
| random.randint | 3 elements | 4,268.0 | 276.1 | 15.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,704.0 | 303.0 | 15.52× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,740.5 | 1,849.0 | 15.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,232.0 | 786.5 | 15.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.5 | 242.5 | 15.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,132.1 | 14,647.9 | 15.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,183.0 | 776.5 | 15.69× faster |
| 2D vector normalization | pre-existing rows | 1,849.5 | 117.5 | 15.74× faster |
| linspace | 3 elements | 3,966.5 | 250.9 | 15.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,978.0 | 755.0 | 15.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,769.0 | 362.5 | 15.91× faster |
| roll | 3 elements | 5,779.5 | 363.0 | 15.92× faster |
| 3D vector normalization | pre-existing rows | 1,869.1 | 117.1 | 15.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,170.0 | 756.5 | 16.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,801.0 | 360.5 | 16.09× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,113.5 | 193.4 | 16.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,967.0 | 242.0 | 16.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,164.0 | 251.0 | 16.59× faster |
| Output reuse: var | 8 × 3, float64 | 9,902.5 | 589.0 | 16.81× faster |
| Output reuse: std | 8 × 3, float64 | 10,393.2 | 617.7 | 16.83× faster |
| unique: return counts | 8 elements | 8,950.1 | 531.5 | 16.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,090.5 | 769.0 | 17.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,720.5 | 333.0 | 17.18× faster |
| nanmax | 3 elements, finite/NaN | 2,370.5 | 137.8 | 17.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,075.0 | 760.0 | 17.20× faster |
| unique | 1,024 elements | 10,319.2 | 595.5 | 17.33× faster |
| nanmin | 3 elements, finite/NaN | 2,332.4 | 133.8 | 17.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,832.0 | 734.0 | 17.48× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,609.0 | 318.5 | 17.61× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,129.5 | 3,526.6 | 17.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,566.6 | 3,587.2 | 17.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,429.9 | 3,579.4 | 17.72× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,574.2 | 821.9 | 17.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,767.3 | 3,520.1 | 17.83× faster |
| Arguments: unique equal nan | 8 elements | 8,729.5 | 489.1 | 17.85× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,737.2 | 261.3 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,183.0 | 722.0 | 18.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,053.0 | 561.0 | 19.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,084.6 | 498.3 | 20.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,171.7 | 2,826.9 | 20.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,869.5 | 523.0 | 20.78× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,211.0 | 1,153.5 | 20.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,496.0 | 543.0 | 21.17× faster |
| Arguments: var correction | 8 × 3, float64 | 9,883.1 | 463.0 | 21.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,825.0 | 1,156.5 | 21.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,169.6 | 835.7 | 21.74× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,747.5 | 467.7 | 22.98× faster |
| Arguments: unique options | 8 elements | 18,134.4 | 787.2 | 23.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,761.0 | 506.0 | 23.24× faster |
| Array protocol: contains | 3 int64 elements | 1,500.6 | 64.3 | 23.34× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,922.3 | 419.5 | 23.65× faster |
| Arguments: std correction | 8 × 3, float64 | 10,265.9 | 433.2 | 23.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,336.3 | 430.9 | 23.99× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,838.0 | 531.5 | 24.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,916.5 | 524.5 | 24.63× faster |
| unique | 3 elements | 6,936.0 | 274.7 | 25.25× faster |
| isclose | 3 elements | 13,413.0 | 527.6 | 25.42× faster |
| in-place mod | 1,024 elements | 8,980.0 | 352.5 | 25.48× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,209.0 | 517.5 | 27.46× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,513.5 | 499.5 | 29.06× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,937.5 | 2,061.5 | 29.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,702.9 | 1,996.6 | 29.40× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,310.4 | 2,045.1 | 29.49× faster |
| allclose | 3 elements | 15,221.5 | 351.5 | 43.30× faster |
| std | 3 elements | 9,135.0 | 203.7 | 44.85× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,181.8 | 881.0 | 47.88× faster |
| unique: axis=0, return index | 8 × 2 | 33,119.6 | 681.8 | 48.58× faster |
| var | 3 elements | 8,612.9 | 155.6 | 55.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,382.6 | 926.2 | 55.48× faster |
| unique: axis=0, return counts | 8 × 2 | 39,535.0 | 694.6 | 56.92× faster |
| cross | 3 elements | 14,855.0 | 125.1 | 118.75× faster |
| 3D vector cross product | pre-existing rows | 14,837.0 | 124.7 | 118.98× faster |
| Array protocol: repr | 3 int64 elements | 19,009.0 | 101.6 | 187.10× faster |
| coplanar | 4 points | 20,491.0 | 67.3 | 304.47× faster |
| coplanar | 1,024 points | 1,155,368.5 | 2,329.2 | 496.04× faster |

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
