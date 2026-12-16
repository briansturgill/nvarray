# nvarray full benchmark (x86_64, linux)

**2026-12-16 12:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.32× faster** · Average nvarray vs NumPy: **5.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.8 | 87.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.3 | 87.3 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 86.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.7 | 86.8 | 1.04× slower |
| divmod | 1,024 elements | 10,200.5 | 10,190.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.5 | 47.3 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.0 | 46.8 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,103.1 | 24,882.4 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,721.5 | 21,562.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,867.2 | 59,560.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,255.9 | 66,265.8 | 1.06× faster |
| Arguments: bincount weights | 512 elements | 1,048.2 | 987.1 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,836.9 | 12,924.8 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 215.9 | 198.8 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,704.7 | 2,488.2 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.8 | 123.5 | 1.12× faster |
| Array method: tolist | 3 elements | 126.3 | 113.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.6 | 123.8 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 141.1 | 124.3 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 142.3 | 124.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.3 | 120.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 285.0 | 246.9 | 1.15× faster |
| Array method: reshape | 1,024 elements | 206.8 | 178.6 | 1.16× faster |
| Array method: transpose | 1,024 elements | 240.1 | 206.0 | 1.17× faster |
| Array method: transpose | 3 elements | 240.1 | 205.4 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.8 | 148.6 | 1.18× faster |
| Array method: tobytes | 3 elements | 108.1 | 87.9 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,582.5 | 1,273.2 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,119.6 | 2,487.9 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,513.1 | 51,591.7 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,712.1 | 45,858.8 | 1.28× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 826.1 | 641.2 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,648.4 | 9,716.5 | 1.30× faster |
| square | 3 elements | 371.1 | 284.7 | 1.30× faster |
| Array method: reshape | 3 elements | 206.3 | 156.7 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,705.3 | 9,573.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 391.5 | 291.1 | 1.34× faster |
| Array method: all | 1,024 elements | 1,245.4 | 925.0 | 1.35× faster |
| integer negative | 1,024 elements, int64 | 533.0 | 394.5 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 766.9 | 566.9 | 1.35× faster |
| subtract | 1,024 elements | 744.5 | 547.8 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,584.5 | 1,155.0 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.2 | 116.0 | 1.37× faster |
| sqrt | 1,024 elements | 1,181.2 | 860.6 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.6 | 115.4 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,459.2 | 1,052.5 | 1.39× faster |
| Array method: ravel | 1,024 elements | 137.7 | 99.2 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 777.6 | 560.1 | 1.39× faster |
| Array method: ravel | 3 elements | 137.8 | 99.2 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 401.5 | 287.4 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,312.3 | 915.0 | 1.43× faster |
| Output reuse: add | 512 × 3, float64 | 983.3 | 678.8 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 844.6 | 580.9 | 1.45× faster |
| isfinite | 1,024 elements | 604.0 | 414.6 | 1.46× faster |
| ceil | 1,024 elements | 623.0 | 426.6 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,091.3 | 2,105.2 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 733.7 | 499.4 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 531.3 | 361.0 | 1.47× faster |
| iterable | 3 elements | 124.7 | 84.7 | 1.47× faster |
| float64 | scalar 3 | 134.0 | 90.5 | 1.48× faster |
| floor | 1,024 elements | 627.3 | 423.5 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 541.4 | 364.8 | 1.48× faster |
| sqrt out | 512 elements | 782.1 | 525.9 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,276.0 | 854.0 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,421.0 | 943.0 | 1.51× faster |
| float64 | scalar 1,024 | 136.3 | 90.0 | 1.51× faster |
| iterable | 1,024 elements | 127.0 | 83.4 | 1.52× faster |
| in-place floor divide | 1,024 elements | 1,945.0 | 1,271.5 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,046.6 | 684.1 | 1.53× faster |
| integer operator.negative | 1,024 elements, int64 | 589.9 | 385.3 | 1.53× faster |
| Output reuse: tan | 8 × 3, float64 | 547.7 | 356.1 | 1.54× faster |
| normalize | 1,024 elements | 2,671.5 | 1,736.5 | 1.54× faster |
| not equal | 1,024 elements | 541.2 | 345.8 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,447.0 | 1,563.2 | 1.57× faster |
| integer true divide | 1,024 elements, int64 | 2,448.5 | 1,563.4 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 552.1 | 351.9 | 1.57× faster |
| zeros | 3 elements | 169.6 | 107.7 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.3 | 246.1 | 1.58× faster |
| indices | 32 × 32 | 3,203.7 | 2,029.1 | 1.58× faster |
| integer operator.subtract | 1,024 elements, int64 | 711.8 | 449.6 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,031.8 | 650.3 | 1.59× faster |
| divide | 1,024 elements | 991.4 | 621.3 | 1.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,456.3 | 1,537.7 | 1.60× faster |
| true divide | 1,024 elements | 993.6 | 619.6 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,821.0 | 1,135.0 | 1.60× faster |
| trunc | 1,024 elements | 638.2 | 397.5 | 1.61× faster |
| nvarray | 3 elements | 169.5 | 105.4 | 1.61× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,240.5 | 767.3 | 1.62× faster |
| add | 3 elements | 369.8 | 228.6 | 1.62× faster |
| empty | 3 elements | 167.6 | 102.5 | 1.64× faster |
| integer add | 1,024 elements, int64 | 651.2 | 397.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,375.7 | 834.4 | 1.65× faster |
| log | 1,024 elements | 6,091.3 | 3,679.8 | 1.66× faster |
| Output reuse: remainder | 8 × 3, float64 | 819.6 | 495.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,663.7 | 1,607.6 | 1.66× faster |
| Output reuse: trunc | 512 × 3, float64 | 783.1 | 472.3 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 788.9 | 471.8 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,844.6 | 5,271.3 | 1.68× faster |
| ndim | 1,024 elements | 179.1 | 106.7 | 1.68× faster |
| array | 3 elements | 319.0 | 189.6 | 1.68× faster |
| ndim | 3 elements | 179.4 | 106.6 | 1.68× faster |
| Array method: astype | 1,024 elements | 786.3 | 465.9 | 1.69× faster |
| Output reuse: subtract | 512 × 3, float64 | 970.1 | 573.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,213.0 | 10,115.0 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 534.1 | 313.0 | 1.71× faster |
| less equal | 1,024 elements | 549.0 | 320.5 | 1.71× faster |
| zeros | 1,024 elements | 320.6 | 186.9 | 1.72× faster |
| greater equal | 1,024 elements | 549.8 | 320.1 | 1.72× faster |
| multiply | 3 elements | 368.7 | 214.4 | 1.72× faster |
| equal | 1,024 elements | 546.7 | 317.6 | 1.72× faster |
| greater | 1,024 elements | 552.1 | 319.3 | 1.73× faster |
| nvarray | 1,024 elements | 292.4 | 169.0 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,142.9 | 1,238.1 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,338.6 | 1,349.2 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,751.1 | 2,159.7 | 1.74× faster |
| exp | 1,024 elements | 5,999.1 | 3,438.6 | 1.74× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.0 | 506.5 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 529.9 | 302.8 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,305.0 | 1,887.0 | 1.75× faster |
| less | 1,024 elements | 559.2 | 319.1 | 1.75× faster |
| Arguments: tobytes order | 512 × 3, float64 | 888.2 | 506.4 | 1.75× faster |
| Output reuse: multiply | 512 × 3, float64 | 996.7 | 568.0 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 764.6 | 435.6 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,671.8 | 4,921.4 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 2,526.3 | 1,431.1 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,550.0 | 878.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,666.5 | 941.5 | 1.77× faster |
| subtract | 3 elements | 367.7 | 207.3 | 1.77× faster |
| rint | 1,024 elements | 624.2 | 351.8 | 1.77× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,239.4 | 1,261.1 | 1.78× faster |
| integer subtract | 1,024 elements, int64 | 664.5 | 373.6 | 1.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,225.2 | 688.6 | 1.78× faster |
| empty like | 3 elements | 281.7 | 158.3 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,616.5 | 4,836.5 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 784.5 | 440.2 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,945.0 | 9,505.5 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,644.5 | 919.5 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 441.6 | 246.6 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,530.0 | 854.0 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,255.0 | 1,256.0 | 1.80× faster |
| size | 3 elements | 217.0 | 120.7 | 1.80× faster |
| empty | 1,024 elements | 218.8 | 121.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 780.5 | 432.5 | 1.80× faster |
| arcsinh | 3 elements | 401.6 | 222.2 | 1.81× faster |
| size | 1,024 elements | 218.5 | 120.8 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 607.8 | 334.5 | 1.82× faster |
| isinf | 1,024 elements | 586.7 | 322.8 | 1.82× faster |
| integer operator.add | 1,024 elements, int64 | 718.3 | 394.8 | 1.82× faster |
| fabs | 3 elements | 360.5 | 198.0 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 759.6 | 416.6 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,524.5 | 835.5 | 1.82× faster |
| where | 1,024 elements | 1,684.2 | 922.7 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.5 | 284.8 | 1.83× faster |
| Array method: max | 1,024 elements | 735.7 | 402.3 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.4 | 206.7 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,624.0 | 4,709.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,526.5 | 833.0 | 1.83× faster |
| random.rand | 1,024 elements | 6,190.0 | 3,377.8 | 1.83× faster |
| frombuffer.writable | 1,024 elements | 242.1 | 132.1 | 1.83× faster |
| fromiter | 3 elements | 547.6 | 298.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,727.0 | 938.5 | 1.84× faster |
| 3D vector addition | pre-existing rows | 399.1 | 215.9 | 1.85× faster |
| 2D vector addition | pre-existing rows | 398.6 | 215.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,884.5 | 2,639.0 | 1.85× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 901.5 | 486.5 | 1.85× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 959.5 | 517.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,823.0 | 2,598.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,415.0 | 9,367.5 | 1.86× faster |
| sinh | 3 elements | 397.4 | 213.2 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,729.5 | 927.5 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 849.5 | 455.5 | 1.86× faster |
| Output reuse: isinf | 512 × 3, float64 | 667.4 | 356.7 | 1.87× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.3 | 283.3 | 1.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,216.5 | 1,181.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 476.3 | 253.4 | 1.88× faster |
| Array method: min | 1,024 elements | 753.8 | 400.5 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 797.0 | 423.0 | 1.88× faster |
| searchsorted | 1,024 elements | 13,619.2 | 7,226.6 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,292.5 | 684.0 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 903.5 | 478.0 | 1.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,488.7 | 13,455.1 | 1.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,590.5 | 13,485.2 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 695.5 | 366.2 | 1.90× faster |
| abs | 1,024 elements | 573.3 | 301.7 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,484.5 | 781.0 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,673.6 | 2,458.2 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 842.0 | 442.5 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 571.3 | 300.2 | 1.90× faster |
| logical xor | 3 elements | 373.6 | 196.2 | 1.90× faster |
| concatenate | 1,024 elements | 1,033.9 | 541.9 | 1.91× faster |
| signbit | 1,024 elements | 537.3 | 281.3 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,867.5 | 2,024.5 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 881.5 | 460.5 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 687.5 | 359.0 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.8 | 408.5 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 285.9 | 148.3 | 1.93× faster |
| arctan2 | 3 elements | 400.4 | 207.5 | 1.93× faster |
| integer add | 3 elements, int64 | 363.9 | 188.5 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,591.0 | 822.5 | 1.93× faster |
| expm1 | 3 elements | 375.9 | 194.2 | 1.94× faster |
| frombuffer.writable | 3 elements | 252.3 | 130.3 | 1.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,479.6 | 13,672.0 | 1.94× faster |
| Output reuse: log2 | 8 × 3, float64 | 558.0 | 287.9 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.3 | 205.9 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,485.5 | 765.5 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,515.0 | 780.5 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,261.0 | 1,163.5 | 1.94× faster |
| negative | 1,024 elements | 594.6 | 304.9 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.0 | 204.3 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 989.4 | 506.3 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 443.5 | 226.9 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 823.0 | 420.5 | 1.96× faster |
| log10 | 3 elements | 383.5 | 195.8 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.5 | 2,015.5 | 1.96× faster |
| sin out | 8 elements | 433.1 | 220.4 | 1.97× faster |
| interp.periodic | 1,024 elements | 38,215.3 | 19,435.5 | 1.97× faster |
| fmin | 1,024 elements | 736.9 | 374.2 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 852.0 | 432.5 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 396.5 | 201.0 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,064.5 | 2,055.0 | 1.98× faster |
| fmax | 1,024 elements | 740.0 | 372.5 | 1.99× faster |
| Output reuse: degrees | 8 × 3, float64 | 407.1 | 204.9 | 1.99× faster |
| empty like | 1,024 elements | 312.7 | 157.3 | 1.99× faster |
| arcsin | 3 elements | 374.0 | 188.0 | 1.99× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 829.0 | 1.99× faster |
| log1p | 3 elements | 383.0 | 192.4 | 1.99× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 439.4 | 220.6 | 1.99× faster |
| integer maximum | 1,024 elements, int64 | 791.9 | 397.4 | 1.99× faster |
| integer less | 1,024 elements, int64 | 666.6 | 334.2 | 1.99× faster |
| Output reuse: greater | 512 × 3, float64 | 830.9 | 416.3 | 2.00× faster |
| arctan | 3 elements | 375.3 | 188.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,286.0 | 1,645.5 | 2.00× faster |
| integer multiply | 3 elements, int64 | 364.3 | 182.4 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 844.0 | 422.5 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 951.0 | 476.0 | 2.00× faster |
| logical or | 3 elements | 377.3 | 188.7 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 557.6 | 278.8 | 2.00× faster |
| integer greater | 1,024 elements, int64 | 667.2 | 333.5 | 2.00× faster |
| exp | 3 elements | 373.8 | 186.7 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 988.5 | 493.5 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 395.7 | 197.5 | 2.00× faster |
| radians | 3 elements | 327.8 | 163.6 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 524.5 | 261.3 | 2.01× faster |
| integer minimum | 1,024 elements, int64 | 798.9 | 397.7 | 2.01× faster |
| column stack | 1,024 elements | 2,709.4 | 1,348.1 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,537.5 | 765.0 | 2.01× faster |
| log2 | 3 elements | 378.3 | 188.2 | 2.01× faster |
| log | 3 elements | 381.4 | 189.5 | 2.01× faster |
| Array method: copy | 3 elements | 241.3 | 119.8 | 2.01× faster |
| operator.divmod | 3 elements | 966.8 | 478.9 | 2.02× faster |
| Array method: flatten | 3 elements | 246.5 | 122.1 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,490.6 | 737.2 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,147.0 | 2,048.0 | 2.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 816.8 | 402.9 | 2.03× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,033.0 | 1,002.0 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 674.7 | 332.0 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,585.5 | 779.0 | 2.04× faster |
| integer greater equal | 1,024 elements, int64 | 673.8 | 330.5 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,420.1 | 696.4 | 2.04× faster |
| integer divmod | 3 elements, int64 | 932.5 | 457.1 | 2.04× faster |
| deg2rad | 3 elements | 329.5 | 161.4 | 2.04× faster |
| integer mod | 3 elements, int64 | 384.8 | 188.4 | 2.04× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,555.5 | 761.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,388.0 | 2,636.5 | 2.04× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,617.0 | 790.5 | 2.05× faster |
| integer remainder | 3 elements, int64 | 385.3 | 188.1 | 2.05× faster |
| Output reuse: invert | 512 × 3, int64 | 654.2 | 318.9 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,574.0 | 766.0 | 2.05× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,858.2 | 904.3 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,154.5 | 561.0 | 2.06× faster |
| cumprod | 1,024 elements | 5,236.8 | 2,543.2 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 385.2 | 187.0 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,607.0 | 778.0 | 2.07× faster |
| absolute | 1,024 elements | 622.2 | 300.8 | 2.07× faster |
| integer subtract | 3 elements, int64 | 362.4 | 174.2 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 673.0 | 323.5 | 2.08× faster |
| Array method: astype | 3 elements | 308.8 | 148.2 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,527.0 | 2,649.5 | 2.09× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 789.6 | 377.9 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,415.0 | 677.0 | 2.09× faster |
| right shift | 3 elements | 362.9 | 173.5 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 868.0 | 414.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,241.5 | 2,020.5 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,261.0 | 597.5 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 868.5 | 411.5 | 2.11× faster |
| Output reuse: radians | 8 × 3, float64 | 407.9 | 193.2 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 643.5 | 304.0 | 2.12× faster |
| rad2deg | 3 elements | 328.6 | 155.1 | 2.12× faster |
| fmin.different | 1,024 elements | 694.0 | 327.4 | 2.12× faster |
| frombuffer | 3 elements | 251.5 | 118.4 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 471.2 | 221.8 | 2.12× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 563.5 | 265.1 | 2.13× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.3 | 220.4 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 874.5 | 410.5 | 2.13× faster |
| frombuffer | 1,024 elements | 251.7 | 118.1 | 2.13× faster |
| unique: return counts | 512 elements | 12,185.0 | 5,716.4 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,539.5 | 1,660.0 | 2.13× faster |
| where(condition): 1d | 8 elements | 374.4 | 175.4 | 2.13× faster |
| degrees | 3 elements | 330.9 | 155.0 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,415.2 | 661.3 | 2.14× faster |
| hypot | 3 elements | 375.7 | 175.5 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,064.5 | 496.5 | 2.14× faster |
| power | 1,024 elements | 16,758.0 | 7,808.7 | 2.15× faster |
| pow | 1,024 elements | 16,729.9 | 7,795.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,404.5 | 2,049.5 | 2.15× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 921.5 | 428.5 | 2.15× faster |
| integer pow | 3 elements, int64 | 365.8 | 169.7 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 435.5 | 202.0 | 2.16× faster |
| integer power | 3 elements, int64 | 366.4 | 169.7 | 2.16× faster |
| left shift | 3 elements | 368.5 | 170.6 | 2.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,338.5 | 619.5 | 2.16× faster |
| concatenate | 3 elements | 580.7 | 268.7 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 624.6 | 288.9 | 2.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,172.5 | 541.5 | 2.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,004.5 | 463.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,726.5 | 1,716.5 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 651.6 | 299.9 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,918.0 | 882.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,463.0 | 673.0 | 2.17× faster |
| integer equal | 1,024 elements, int64 | 596.9 | 273.6 | 2.18× faster |
| reshape | 1,024 elements | 632.7 | 289.9 | 2.18× faster |
| Arguments: astype dtype | 8 × 3, float64 | 347.9 | 159.4 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,983.5 | 908.5 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 4,056.9 | 1,858.0 | 2.18× faster |
| floor | 3 elements | 338.6 | 155.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,082.5 | 495.0 | 2.19× faster |
| floor divide | 1,024 elements | 9,059.8 | 4,138.3 | 2.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 940.5 | 429.0 | 2.19× faster |
| argmax | 1,024 elements | 1,140.6 | 519.6 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,406.0 | 640.5 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,297.5 | 590.5 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,491.7 | 2,498.2 | 2.20× faster |
| ceil | 3 elements | 338.4 | 153.9 | 2.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,091.0 | 496.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,370.5 | 1,531.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,728.5 | 1,694.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,408.5 | 1,547.5 | 2.20× faster |
| integer operator.less | 1,024 elements, int64 | 723.8 | 328.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,419.5 | 2,002.5 | 2.21× faster |
| arcsinh | 1,024 elements | 17,021.6 | 7,709.3 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,309.5 | 8,279.5 | 2.21× faster |
| rint | 3 elements | 360.3 | 162.9 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 645.9 | 291.9 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,089.5 | 22,629.0 | 2.21× faster |
| bincount | 3 elements | 349.6 | 157.8 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,838.0 | 1,732.0 | 2.22× faster |
| bitwise xor | 3 elements | 363.7 | 164.0 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.5 | 1,531.0 | 2.22× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,117.8 | 503.8 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 576.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,358.0 | 611.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,902.0 | 855.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,625.5 | 7,915.5 | 2.23× faster |
| Arguments: bincount weights | 8 elements | 519.6 | 233.2 | 2.23× faster |
| integer operator.greater | 1,024 elements, int64 | 722.7 | 324.3 | 2.23× faster |
| integer operator.less equal | 1,024 elements, int64 | 731.9 | 327.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,387.0 | 1,513.0 | 2.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,121.2 | 1,393.6 | 2.24× faster |
| integer abs | 1,024 elements, int64 | 598.9 | 266.9 | 2.24× faster |
| integer operator.greater equal | 1,024 elements, int64 | 729.6 | 324.7 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 406.8 | 181.0 | 2.25× faster |
| Array method: copy | 1,024 elements | 409.6 | 182.2 | 2.25× faster |
| copy | 3 elements | 427.3 | 189.8 | 2.25× faster |
| squared distance | 1,024 elements | 1,614.9 | 716.9 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.0 | 557.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,530.0 | 678.5 | 2.25× faster |
| random.uniform | 1,024 elements | 7,875.2 | 3,490.7 | 2.26× faster |
| Output reuse: square | 512 × 3, float64 | 772.8 | 342.4 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 602.4 | 266.5 | 2.26× faster |
| bitwise or | 3 elements | 368.0 | 162.8 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,431.0 | 8,147.0 | 2.26× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,360.0 | 601.0 | 2.26× faster |
| signbit | 3 elements | 364.1 | 160.9 | 2.26× faster |
| bitwise and | 3 elements | 366.9 | 162.0 | 2.26× faster |
| integer not equal | 1,024 elements, int64 | 621.3 | 274.2 | 2.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 659.5 | 291.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,640.5 | 7,778.0 | 2.27× faster |
| tan | 3 elements | 340.9 | 150.2 | 2.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.5 | 579.5 | 2.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.5 | 578.0 | 2.27× faster |
| Output reuse: not equal | 512 × 3, float64 | 822.6 | 361.7 | 2.27× faster |
| Arguments: interp period | 512 elements | 16,641.9 | 7,317.3 | 2.27× faster |
| Array method: flatten | 1,024 elements | 432.4 | 190.1 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,390.5 | 1,488.5 | 2.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,291.5 | 22,511.0 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,279.0 | 1,436.5 | 2.28× faster |
| unravel index | 3 elements | 768.5 | 336.6 | 2.28× faster |
| all | 1,024 elements | 2,006.3 | 878.6 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,323.5 | 579.5 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,009.5 | 10,503.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 394.2 | 172.4 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,968.0 | 7,418.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,315.5 | 1,886.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.5 | 564.5 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 871.1 | 380.4 | 2.29× faster |
| 3D vector component-wise division | pre-existing rows | 386.1 | 168.6 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,107.0 | 1,792.5 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,238.5 | 540.5 | 2.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 973.0 | 424.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,598.5 | 2,006.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,507.5 | 1,529.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 16,788.0 | 7,317.5 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,780.0 | 1,647.0 | 2.30× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,719.0 | 748.0 | 2.30× faster |
| Output reuse: less | 512 × 3, float64 | 829.9 | 361.0 | 2.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,052.0 | 7,416.0 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 572.0 | 2.30× faster |
| Output reuse: equal | 512 × 3, float64 | 825.2 | 358.4 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 401.9 | 174.2 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,417.0 | 5,380.5 | 2.31× faster |
| cos | 3 elements | 341.7 | 148.0 | 2.31× faster |
| Output reuse: less equal | 512 × 3, float64 | 832.1 | 360.3 | 2.31× faster |
| Arguments: take clip | 512 × 3, float64 | 2,466.8 | 1,067.9 | 2.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 406.2 | 175.6 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 385.4 | 166.6 | 2.31× faster |
| sin | 3 elements | 341.4 | 147.4 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,306.0 | 563.5 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,664.5 | 2,443.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,450.5 | 10,961.5 | 2.32× faster |
| arccos | 3 elements | 336.2 | 144.7 | 2.32× faster |
| full | 1,024 elements | 985.8 | 423.7 | 2.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,064.0 | 7,307.5 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 559.5 | 2.34× faster |
| copysign | 3 elements | 396.9 | 169.7 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,921.5 | 820.5 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,291.5 | 551.0 | 2.34× faster |
| operator.xor | 1,024 elements | 674.6 | 287.7 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,522.2 | 11,294.6 | 2.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,019.9 | 434.3 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.0 | 575.0 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,369.5 | 581.5 | 2.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,152.0 | 7,278.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,453.5 | 1,886.5 | 2.36× faster |
| integer operator.subtract | 3 elements, int64 | 392.9 | 166.4 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,603.5 | 10,842.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,429.5 | 7,804.0 | 2.36× faster |
| sqrt out | 8 elements | 377.2 | 159.6 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,807.0 | 7,954.5 | 2.36× faster |
| trunc | 3 elements | 373.7 | 158.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,823.0 | 10,488.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,805.0 | 2,029.5 | 2.37× faster |
| divmod | 3 elements | 920.1 | 388.4 | 2.37× faster |
| operator.right shift | 3 elements | 392.4 | 165.4 | 2.37× faster |
| logical and | 3 elements | 377.1 | 158.9 | 2.37× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 464.0 | 195.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,234.5 | 520.0 | 2.37× faster |
| atleast 1d | 3 elements | 243.6 | 102.6 | 2.37× faster |
| multiply | 1,024 elements | 839.7 | 353.4 | 2.38× faster |
| isinf | 3 elements | 380.2 | 159.9 | 2.38× faster |
| atleast 1d | 1,024 elements | 243.1 | 102.2 | 2.38× faster |
| isnan | 3 elements | 377.1 | 158.5 | 2.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 662.5 | 278.0 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.0 | 576.0 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,176.4 | 912.9 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,094.0 | 1,717.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,147.0 | 1,739.0 | 2.38× faster |
| operator.floordiv | 3 elements | 413.0 | 173.1 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,622.5 | 7,801.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,445.0 | 10,235.5 | 2.39× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,442.9 | 1,022.8 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,361.0 | 568.5 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,331.5 | 556.0 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,758.0 | 1,568.5 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,397.5 | 1,418.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,830.0 | 7,841.0 | 2.40× faster |
| isnan | 1,024 elements | 565.6 | 235.3 | 2.40× faster |
| integer not equal | 3 elements, int64 | 365.3 | 151.9 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 435.5 | 181.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,862.5 | 2,020.0 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,884.5 | 7,426.5 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 429.0 | 178.0 | 2.41× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,606.5 | 666.5 | 2.41× faster |
| integer equal | 3 elements, int64 | 366.7 | 152.1 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 434.0 | 180.0 | 2.41× faster |
| invert | 3 elements | 329.4 | 136.6 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.0 | 570.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,964.0 | 2,057.5 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 697.5 | 289.0 | 2.41× faster |
| in-place right shift | 1,024 elements | 1,282.0 | 530.5 | 2.42× faster |
| integer less equal | 3 elements, int64 | 367.0 | 151.8 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.3 | 156.4 | 2.42× faster |
| bitwise invert | 3 elements | 329.7 | 136.2 | 2.42× faster |
| bitwise not | 3 elements | 329.5 | 136.1 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 584.0 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 411.2 | 169.8 | 2.42× faster |
| integer operator.power | 3 elements, int64 | 387.0 | 159.8 | 2.42× faster |
| Output reuse: isnan | 512 × 3, float64 | 654.2 | 269.9 | 2.42× faster |
| isfinite | 3 elements | 377.9 | 155.9 | 2.42× faster |
| transpose | 16 × 64 | 385.3 | 158.9 | 2.42× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 436.5 | 180.0 | 2.43× faster |
| integer greater | 3 elements, int64 | 368.2 | 151.7 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,505.0 | 620.0 | 2.43× faster |
| full like | 1,024 elements | 1,131.2 | 465.9 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,912.5 | 2,022.5 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 627.0 | 258.1 | 2.43× faster |
| copy | 1,024 elements | 632.9 | 260.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,067.0 | 2,083.0 | 2.43× faster |
| shape | 1,024 elements | 203.0 | 83.4 | 2.43× faster |
| operator.left shift | 3 elements | 397.3 | 163.1 | 2.44× faster |
| integer less | 3 elements, int64 | 367.2 | 150.7 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 368.3 | 151.1 | 2.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,354.5 | 555.0 | 2.44× faster |
| shape | 3 elements | 202.6 | 83.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,379.5 | 565.0 | 2.44× faster |
| atleast 2d | 3 elements | 471.5 | 193.1 | 2.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,829.8 | 747.9 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,626.0 | 2,299.5 | 2.45× faster |
| integer operator.equal | 1,024 elements, int64 | 653.6 | 266.7 | 2.45× faster |
| atleast 2d | 1,024 elements | 475.5 | 194.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,638.5 | 2,297.5 | 2.45× faster |
| nonzero | 3 elements | 522.1 | 212.7 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 655.5 | 267.0 | 2.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,925.0 | 1,598.0 | 2.46× faster |
| hypot | 1,024 elements | 9,277.5 | 3,774.4 | 2.46× faster |
| not equal | 3 elements | 376.9 | 153.2 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,091.0 | 7,349.5 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,261.5 | 10,259.5 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,024.5 | 1,227.5 | 2.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,995.5 | 1,620.0 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 655.5 | 265.5 | 2.47× faster |
| sign | 3 elements | 341.0 | 138.0 | 2.47× faster |
| equal | 3 elements | 379.0 | 153.3 | 2.47× faster |
| integer abs | 3 elements, int64 | 330.1 | 133.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,973.0 | 7,260.5 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.5 | 552.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,470.5 | 594.0 | 2.48× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,252.8 | 2,121.6 | 2.48× faster |
| copysign | 1,024 elements | 1,254.9 | 506.6 | 2.48× faster |
| isscalar | 3 elements | 680.9 | 274.5 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,136.0 | 457.8 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,417.0 | 571.0 | 2.48× faster |
| integer negative | 3 elements, int64 | 348.7 | 140.4 | 2.48× faster |
| greater | 3 elements | 382.7 | 153.9 | 2.49× faster |
| where(condition): 2d | 8 × 2 | 658.0 | 264.6 | 2.49× faster |
| greater equal | 3 elements | 382.2 | 153.6 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,212.5 | 7,319.0 | 2.49× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 669.8 | 269.1 | 2.49× faster |
| integer absolute | 3 elements, int64 | 331.8 | 133.3 | 2.49× faster |
| Output reuse: vecdot | 8 × 3, float64 | 944.4 | 379.2 | 2.49× faster |
| isscalar | 1,024 elements | 684.2 | 274.7 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,282.0 | 514.5 | 2.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,019.5 | 2,013.5 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,951.0 | 1,582.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,363.0 | 1,345.5 | 2.50× faster |
| integer minimum | 3 elements, int64 | 373.0 | 149.1 | 2.50× faster |
| Output reuse: ceil | 8 × 3, float64 | 389.1 | 155.3 | 2.51× faster |
| operator.xor | 3 elements | 394.8 | 157.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,211.5 | 7,265.0 | 2.51× faster |
| less equal | 3 elements | 381.2 | 152.0 | 2.51× faster |
| pow | 3 elements | 413.6 | 164.9 | 2.51× faster |
| arctan | 1,024 elements | 6,200.5 | 2,471.1 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,118.1 | 844.0 | 2.51× faster |
| less | 3 elements | 382.8 | 152.5 | 2.51× faster |
| integer maximum | 3 elements, int64 | 371.2 | 147.8 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,358.0 | 540.0 | 2.51× faster |
| logical and | 1,024 elements | 1,611.5 | 640.7 | 2.52× faster |
| arcsin | 1,024 elements | 6,186.6 | 2,459.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,768.5 | 9,818.0 | 2.52× faster |
| power | 3 elements | 416.5 | 165.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,637.0 | 5,005.0 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.5 | 594.0 | 2.53× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.5 | 462.0 | 2.53× faster |
| reshape | 3 elements | 639.9 | 253.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,774.5 | 1,492.0 | 2.53× faster |
| integer operator.multiply | 1,024 elements, int64 | 825.4 | 326.0 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,975.0 | 1,565.0 | 2.54× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.8 | 156.5 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,056.5 | 809.0 | 2.54× faster |
| frombuffer.offset | 1,024 elements | 476.6 | 187.4 | 2.54× faster |
| result type | 3 elements | 185.2 | 72.8 | 2.54× faster |
| log1p | 1,024 elements | 8,364.9 | 3,286.7 | 2.55× faster |
| integer multiply | 1,024 elements, int64 | 796.4 | 312.9 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.6 | 156.6 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 657.0 | 258.0 | 2.55× faster |
| diagonal | 1 × 3 | 610.8 | 239.8 | 2.55× faster |
| fmax | 3 elements | 429.3 | 168.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,599.0 | 7,298.0 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,371.5 | 538.0 | 2.55× faster |
| maximum | 3 elements | 380.5 | 149.1 | 2.55× faster |
| square | 1,024 elements | 627.2 | 245.6 | 2.55× faster |
| fmin | 3 elements | 428.9 | 167.9 | 2.55× faster |
| result type | 1,024 elements | 185.0 | 72.4 | 2.56× faster |
| minimum | 3 elements | 381.0 | 148.9 | 2.56× faster |
| matmul | 1,024 elements | 851.2 | 332.5 | 2.56× faster |
| diagonal | 32 × 32 | 614.6 | 239.8 | 2.56× faster |
| logical xor | 1,024 elements | 1,602.7 | 625.1 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,320.5 | 515.0 | 2.56× faster |
| Output reuse: floor | 8 × 3, float64 | 395.4 | 154.2 | 2.56× faster |
| interp.unordered | 3 elements | 795.7 | 310.3 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 384.7 | 150.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,414.5 | 6,782.5 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.5 | 541.5 | 2.57× faster |
| Output reuse: rint | 8 × 3, float64 | 399.6 | 155.6 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,248.0 | 485.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,364.0 | 2,084.5 | 2.57× faster |
| interp | 3 elements | 790.7 | 307.1 | 2.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,497.5 | 581.5 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,290.5 | 500.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,998.5 | 9,694.0 | 2.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,381.0 | 535.5 | 2.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,930.5 | 3,460.0 | 2.58× faster |
| transpose | 1 × 3 | 387.6 | 150.1 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 21,963.5 | 8,503.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,494.0 | 2,125.0 | 2.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 687.4 | 265.7 | 2.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,043.5 | 1,943.5 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.5 | 2,070.5 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,722.5 | 4,895.0 | 2.60× faster |
| Output reuse: invert | 8 × 3, int64 | 383.8 | 147.5 | 2.60× faster |
| integer positive | 3 elements, int64 | 328.1 | 126.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,025.0 | 1,160.0 | 2.61× faster |
| frombuffer.offset | 3 elements | 489.1 | 187.5 | 2.61× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,351.5 | 518.0 | 2.61× faster |
| squeeze | 1 × 3 | 280.7 | 107.5 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,103.5 | 6,932.0 | 2.61× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,375.5 | 526.5 | 2.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,229.5 | 470.5 | 2.61× faster |
| around.decimals | 3 elements | 2,287.4 | 875.2 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 710.5 | 271.5 | 2.62× faster |
| round.decimals | 3 elements | 2,311.4 | 882.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,346.0 | 513.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.5 | 2,039.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,771.5 | 1,437.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,155.0 | 1,201.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,369.0 | 2,044.0 | 2.63× faster |
| flip | 3 elements | 410.4 | 156.2 | 2.63× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,414.0 | 538.0 | 2.63× faster |
| vstack | 1,024 elements | 2,485.8 | 945.6 | 2.63× faster |
| flip | 1,024 elements | 406.8 | 154.6 | 2.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,753.5 | 1,425.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,473.5 | 2,078.5 | 2.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,896.4 | 1,478.7 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,342.5 | 509.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,638.0 | 6,681.0 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,351.0 | 511.5 | 2.64× faster |
| count nonzero | 3 elements | 269.5 | 102.0 | 2.64× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.2 | 151.4 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,431.5 | 541.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,258.5 | 1,232.5 | 2.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,165.0 | 7,992.5 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.1 | 152.9 | 2.65× faster |
| log2 | 1,024 elements | 7,456.3 | 2,814.2 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 532.0 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 349.4 | 131.7 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,743.5 | 7,060.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,173.5 | 1,195.0 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,318.5 | 9,525.5 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,444.0 | 542.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,970.0 | 8,619.0 | 2.67× faster |
| Output reuse: abs | 8 × 3, float64 | 396.5 | 148.7 | 2.67× faster |
| Output reuse: positive | 8 × 3, float64 | 394.8 | 148.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,205.5 | 9,062.0 | 2.67× faster |
| divide | 3 elements | 360.0 | 134.7 | 2.67× faster |
| operator.right shift | 1,024 elements | 802.8 | 300.2 | 2.67× faster |
| arange | 3 elements | 354.2 | 132.3 | 2.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,029.0 | 7,103.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,275.5 | 1,222.0 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,462.5 | 545.5 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,994.5 | 1,489.5 | 2.68× faster |
| true divide | 3 elements | 360.0 | 134.2 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,933.0 | 8,919.5 | 2.68× faster |
| left shift | 1,024 elements | 683.0 | 254.2 | 2.69× faster |
| sqrt | 3 elements | 326.6 | 121.5 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,343.0 | 1,241.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.6 | 148.9 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,132.8 | 1,159.6 | 2.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,932.0 | 9,222.0 | 2.70× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,260.0 | 3,424.6 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,494.0 | 552.5 | 2.70× faster |
| positive | 3 elements | 334.5 | 123.6 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,469.6 | 542.9 | 2.71× faster |
| column stack | 3 elements | 1,617.6 | 596.7 | 2.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 405.1 | 149.4 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,373.5 | 506.5 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,824.0 | 1,409.5 | 2.71× faster |
| Output reuse: signbit | 8 × 3, float64 | 402.4 | 148.3 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,786.7 | 3,974.9 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,501.0 | 1,657.5 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,375.5 | 506.5 | 2.72× faster |
| sort | 3 elements, non-monotonic | 789.3 | 290.5 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.5 | 501.0 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,537.0 | 1,665.5 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,263.5 | 6,701.0 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,146.5 | 1,888.0 | 2.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,235.0 | 453.0 | 2.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 783.5 | 287.3 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,640.0 | 6,829.5 | 2.73× faster |
| integer true divide | 3 elements, int64 | 829.8 | 303.8 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,479.4 | 541.2 | 2.73× faster |
| argwhere | 1,024 elements | 5,121.4 | 1,870.8 | 2.74× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,036.2 | 378.5 | 2.74× faster |
| dot | 1,024 elements | 641.8 | 234.0 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,870.0 | 1,410.5 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,295.5 | 472.0 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,864.7 | 4,687.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,527.0 | 8,195.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,175.0 | 2,245.0 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,306.5 | 6,655.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 721.0 | 262.0 | 2.75× faster |
| Output reuse: hypot | 8 × 3, float64 | 829.2 | 300.9 | 2.76× faster |
| integer divide | 3 elements, int64 | 837.4 | 303.8 | 2.76× faster |
| integer operator.absolute | 3 elements, int64 | 350.4 | 126.7 | 2.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,061.5 | 744.6 | 2.77× faster |
| floor divide | 3 elements | 395.6 | 142.8 | 2.77× faster |
| negative | 3 elements | 343.9 | 124.1 | 2.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,492.0 | 538.4 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 740.0 | 267.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,442.0 | 519.5 | 2.78× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,882.0 | 5,360.5 | 2.78× faster |
| Output reuse: negative | 8 × 3, float64 | 415.4 | 149.6 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,208.0 | 1,515.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,871.5 | 1,393.5 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,195.0 | 430.0 | 2.78× faster |
| abs | 3 elements | 342.5 | 123.1 | 2.78× faster |
| arccos | 1,024 elements | 6,358.1 | 2,284.6 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,875.0 | 2,828.5 | 2.78× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,634.0 | 5,615.0 | 2.78× faster |
| integer operator.negative | 3 elements, int64 | 369.3 | 132.6 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 759.0 | 272.5 | 2.79× faster |
| Arguments: index range | 512 × 3, float64 | 26,765.5 | 9,607.2 | 2.79× faster |
| absolute | 3 elements | 342.7 | 123.0 | 2.79× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,415.5 | 508.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,359.0 | 2,282.0 | 2.79× faster |
| Output reuse: isinf | 8 × 3, float64 | 402.7 | 144.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,406.0 | 504.5 | 2.79× faster |
| logical not | 3 elements | 336.0 | 120.5 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 737.5 | 264.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,390.5 | 2,287.5 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.0 | 415.5 | 2.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,162.2 | 773.8 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,525.0 | 1,258.5 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.0 | 416.0 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,064.0 | 6,800.0 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,436.9 | 512.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,496.0 | 2,314.0 | 2.81× faster |
| array equal | 1,024 elements | 1,600.3 | 570.0 | 2.81× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,976.0 | 703.5 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 342.9 | 122.0 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 409.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,295.5 | 2,230.5 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,607.5 | 1,631.0 | 2.82× faster |
| Arguments: unique equal nan | 512 elements | 10,931.7 | 3,867.4 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,840.0 | 1,712.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 342.6 | 121.1 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.5 | 411.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,536.5 | 2.83× faster |
| ones | 1,024 elements | 1,081.0 | 381.6 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,483.0 | 2,287.5 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,410.0 | 1,555.5 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,437.5 | 507.0 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.5 | 405.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,188.5 | 419.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,436.0 | 8,257.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,732.0 | 1,666.5 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,964.4 | 1,395.7 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,475.5 | 1,223.0 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 756.5 | 266.0 | 2.84× faster |
| around.decimals | 1,024 elements | 3,648.5 | 1,282.8 | 2.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,569.0 | 1,606.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,252.0 | 1,494.5 | 2.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,906.5 | 6,283.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,367.5 | 1,530.0 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,402.0 | 491.0 | 2.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,038.0 | 6,307.5 | 2.86× faster |
| minimum | 1,024 elements | 752.7 | 263.2 | 2.86× faster |
| bitwise invert | 1,024 elements | 577.8 | 201.9 | 2.86× faster |
| fliplr | 1,024 elements | 349.5 | 122.1 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,775.5 | 2,715.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,374.5 | 1,527.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,406.0 | 490.5 | 2.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 719.5 | 251.0 | 2.87× faster |
| round.decimals | 1,024 elements | 3,653.7 | 1,271.4 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,177.5 | 409.0 | 2.88× faster |
| diag | 3 elements | 1,016.3 | 352.8 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,443.5 | 1,541.5 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,479.0 | 1,206.5 | 2.88× faster |
| diff | 1,024 elements | 2,465.5 | 854.2 | 2.89× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,595.7 | 3,321.7 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,425.5 | 1,531.5 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,211.3 | 418.9 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,405.5 | 1,177.0 | 2.89× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,120.2 | 1,077.9 | 2.89× faster |
| maximum | 1,024 elements | 743.1 | 256.6 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,538.0 | 1,566.0 | 2.90× faster |
| invert | 1,024 elements | 590.3 | 203.7 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.0 | 407.0 | 2.90× faster |
| mod | 3 elements | 392.5 | 135.3 | 2.90× faster |
| remainder | 3 elements | 392.3 | 135.2 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.5 | 404.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,425.0 | 1,179.5 | 2.90× faster |
| arange | 1,024 elements | 672.2 | 231.4 | 2.90× faster |
| integer operator.equal | 3 elements, int64 | 424.9 | 146.2 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 348.3 | 119.8 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,317.0 | 1,483.5 | 2.91× faster |
| integer operator.less equal | 3 elements, int64 | 422.4 | 145.1 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,263.5 | 1,121.0 | 2.91× faster |
| bitwise not | 1,024 elements | 575.8 | 197.7 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,566.5 | 1,910.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,472.5 | 1,535.0 | 2.91× faster |
| fliplr | 3 elements | 353.3 | 121.2 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,580.0 | 1,225.5 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 424.2 | 145.1 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,530.0 | 1,549.5 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.5 | 440.5 | 2.93× faster |
| integer operator.less | 3 elements, int64 | 425.7 | 145.5 | 2.93× faster |
| inner | 1,024 elements | 827.0 | 282.5 | 2.93× faster |
| in-place floor divide | 3 elements | 942.5 | 321.5 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,631.5 | 1,578.5 | 2.93× faster |
| distance | 1,024 elements | 2,240.2 | 762.3 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,405.5 | 5,235.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,336.5 | 1,133.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,620.0 | 1,568.0 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 426.8 | 144.8 | 2.95× faster |
| integer operator.not equal | 3 elements, int64 | 427.3 | 144.6 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,739.5 | 7,692.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,151.0 | 7,827.5 | 2.96× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 769.0 | 260.0 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,158.0 | 729.5 | 2.96× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,823.5 | 5,008.5 | 2.96× faster |
| diag | 32 elements | 1,311.9 | 442.9 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.5 | 393.5 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,996.5 | 1,008.5 | 2.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.0 | 386.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,372.0 | 1,134.0 | 2.97× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 739.5 | 248.5 | 2.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.5 | 1,548.0 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,916.5 | 1,315.5 | 2.98× faster |
| ix  | 1,024 elements | 1,855.8 | 622.8 | 2.98× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,585.5 | 1,203.0 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,782.0 | 1,602.5 | 2.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,864.3 | 624.6 | 2.98× faster |
| logical not | 1,024 elements | 1,063.6 | 356.3 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,323.5 | 443.0 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,547.0 | 1,184.5 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,817.0 | 1,274.0 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,952.5 | 650.5 | 3.00× faster |
| ptp | 1,024 elements | 2,357.5 | 785.0 | 3.00× faster |
| random.rand | 3 elements | 532.4 | 177.2 | 3.00× faster |
| array equiv | 3 elements | 1,502.1 | 499.8 | 3.01× faster |
| sign | 1,024 elements | 1,216.2 | 404.6 | 3.01× faster |
| 3D vector unary plus | pre-existing rows | 354.5 | 117.9 | 3.01× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,182.0 | 393.0 | 3.01× faster |
| array equiv | 1,024 elements | 2,004.1 | 665.9 | 3.01× faster |
| vstack | 3 elements | 1,836.3 | 610.0 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,765.5 | 1,250.5 | 3.01× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 117.5 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,434.0 | 476.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,497.0 | 496.5 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,145.0 | 379.5 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,581.0 | 1,518.0 | 3.02× faster |
| broadcast arrays | 3 elements | 1,070.0 | 354.5 | 3.02× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,443.0 | 1,799.5 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,354.0 | 447.5 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,742.0 | 1,236.5 | 3.03× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.5 | 386.0 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,319.5 | 1,425.5 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 697.5 | 230.0 | 3.03× faster |
| flatnonzero | 3 elements | 897.0 | 295.7 | 3.03× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 777.0 | 256.0 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,230.0 | 1,392.5 | 3.04× faster |
| nanmin | 1,024 elements, finite/NaN | 2,835.8 | 933.2 | 3.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,393.5 | 458.5 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.5 | 453.0 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.5 | 423.0 | 3.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,864.8 | 4,872.3 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,785.0 | 1,240.0 | 3.05× faster |
| broadcast arrays | 1,024 elements | 1,075.0 | 351.8 | 3.06× faster |
| Output reuse: sign | 512 × 3, float64 | 1,726.6 | 565.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,751.5 | 1,226.0 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,682.0 | 1,530.0 | 3.06× faster |
| where(condition): 2d | 512 × 2 | 5,537.1 | 1,808.2 | 3.06× faster |
| eye | 2 × 2 | 1,012.7 | 330.7 | 3.06× faster |
| fmin.different | 3 elements | 390.4 | 127.3 | 3.07× faster |
| argmin | 1,024 elements | 1,128.0 | 367.4 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,486.0 | 484.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,787.5 | 1,233.5 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,777.5 | 1,230.0 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,661.7 | 4,447.5 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.5 | 378.0 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,463.0 | 476.0 | 3.07× faster |
| expm1 | 1,024 elements | 7,463.2 | 2,426.4 | 3.08× faster |
| bool | scalar 1,024 | 258.4 | 84.0 | 3.08× faster |
| Arguments: searchsorted right | 512 elements | 944.2 | 306.9 | 3.08× faster |
| linspace: dtype=bool | 512 samples | 6,109.4 | 1,984.4 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,339.5 | 435.0 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 854.3 | 277.3 | 3.08× faster |
| ix  | 3 elements | 1,859.2 | 603.2 | 3.08× faster |
| integer positive | 1,024 elements, int64 | 570.1 | 184.9 | 3.08× faster |
| integer operator.invert | 1,024 elements, int64 | 579.4 | 187.9 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,972.5 | 1,288.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,341.5 | 434.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,502.5 | 486.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,219.0 | 1,042.0 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,592.3 | 839.1 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,586.0 | 6,983.5 | 3.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,265.6 | 409.2 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.5 | 425.0 | 3.10× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.0 | 117.7 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,192.0 | 706.4 | 3.10× faster |
| bool | scalar 3 | 258.2 | 82.9 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,173.0 | 376.5 | 3.12× faster |
| Output reuse: radians | 512 × 3, float64 | 2,419.5 | 776.5 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,330.0 | 1,068.0 | 3.12× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,349.0 | 432.5 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,452.0 | 465.5 | 3.12× faster |
| vecdot | 1,024 elements | 837.9 | 268.5 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,895.0 | 1,247.5 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,465.0 | 1,430.0 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,296.5 | 415.0 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,341.0 | 429.0 | 3.13× faster |
| Array method: prod | 1,024 elements | 1,708.3 | 545.7 | 3.13× faster |
| operator.matmul | 1,024 elements | 924.0 | 295.0 | 3.13× faster |
| random.randint | 1,024 elements | 11,930.9 | 3,804.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,033.5 | 967.0 | 3.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,396.0 | 445.0 | 3.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,402.0 | 1,720.5 | 3.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.0 | 1,724.0 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.5 | 434.5 | 3.14× faster |
| squared length | 1,024 elements | 720.1 | 229.1 | 3.14× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,194.0 | 379.5 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,852.3 | 587.5 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,301.5 | 412.5 | 3.16× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,793.7 | 568.2 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,105.0 | 1,617.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,908.5 | 1,238.0 | 3.16× faster |
| 3D vector negation | pre-existing rows | 363.8 | 115.2 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,339.0 | 423.0 | 3.17× faster |
| nanmax | 1,024 elements, finite/NaN | 2,820.5 | 890.2 | 3.17× faster |
| Array method: prod | 3 elements | 646.7 | 203.8 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,402.0 | 441.5 | 3.18× faster |
| stack | 1,024 elements | 2,721.8 | 856.9 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 675.4 | 212.6 | 3.18× faster |
| isneginf | 1,024 elements | 1,760.9 | 553.7 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 1,426.4 | 448.4 | 3.18× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.9 | 210.9 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 438.5 | 3.18× faster |
| bitwise xor | 1,024 elements | 937.5 | 294.4 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,201.0 | 377.0 | 3.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,513.4 | 2,985.9 | 3.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,602.6 | 816.8 | 3.19× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,074.3 | 337.0 | 3.19× faster |
| 2D vector negation | pre-existing rows | 363.0 | 113.5 | 3.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,844.9 | 889.4 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.5 | 1,193.0 | 3.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,879.9 | 587.5 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,090.5 | 1,278.0 | 3.20× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,599.0 | 6,747.0 | 3.20× faster |
| bitwise and | 1,024 elements | 944.1 | 294.9 | 3.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 677.7 | 211.5 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,455.0 | 454.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.5 | 438.0 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,066.5 | 1,580.0 | 3.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,008.1 | 937.3 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,663.5 | 1,141.0 | 3.21× faster |
| Array protocol: contains | 1,024 int64 elements | 1,765.4 | 548.9 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,386.5 | 431.0 | 3.22× faster |
| in-place power | 3 elements | 451.0 | 140.0 | 3.22× faster |
| integer operator.positive | 1,024 elements, int64 | 595.6 | 184.7 | 3.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,845.7 | 882.3 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,136.5 | 1,281.5 | 3.23× faster |
| array equal | 3 elements | 1,248.3 | 386.6 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.0 | 428.5 | 3.23× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,090.5 | 337.6 | 3.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,332.7 | 721.7 | 3.23× faster |
| add | 1,024 elements | 840.4 | 260.0 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,858.0 | 1,193.0 | 3.23× faster |
| ones like | 1,024 elements | 1,349.4 | 416.8 | 3.24× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 688.7 | 212.7 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,000.8 | 308.7 | 3.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,436.5 | 1,058.5 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 423.5 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,393.0 | 428.5 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 5,540.2 | 1,703.9 | 3.25× faster |
| deg2rad | 1,024 elements | 1,750.3 | 537.7 | 3.26× faster |
| radians | 1,024 elements | 1,758.2 | 538.3 | 3.27× faster |
| Output reuse: stack | 8 × 3, float64 | 2,195.8 | 672.1 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,067.5 | 1,244.5 | 3.27× faster |
| rad2deg | 1,024 elements | 1,755.2 | 536.2 | 3.27× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,099.1 | 335.7 | 3.27× faster |
| trace | 32 × 32 | 1,007.5 | 307.2 | 3.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,093.5 | 1,248.0 | 3.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,996.0 | 1,217.0 | 3.28× faster |
| degrees | 1,024 elements | 1,754.8 | 533.6 | 3.29× faster |
| linspace: dtype=int64 | 512 samples | 6,929.3 | 2,106.9 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,177.0 | 3,702.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,098.5 | 1,244.5 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,115.5 | 1,249.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,455.5 | 3,476.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,854.5 | 1,169.0 | 3.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,518.5 | 460.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,804.0 | 1,152.5 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 707.4 | 213.8 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,918.0 | 1,486.0 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,906.5 | 576.0 | 3.31× faster |
| take | 3 elements | 852.4 | 257.5 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,136.0 | 1,550.0 | 3.31× faster |
| log10 | 1,024 elements | 9,368.3 | 2,825.0 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.5 | 424.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,508.0 | 3,469.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,017.0 | 1,210.0 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,531.0 | 461.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,468.0 | 442.0 | 3.32× faster |
| bitwise or | 1,024 elements | 947.5 | 285.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,149.0 | 3,347.5 | 3.33× faster |
| cumsum | 1,024 elements | 3,894.7 | 1,169.0 | 3.33× faster |
| operator.left shift | 1,024 elements | 706.8 | 212.0 | 3.33× faster |
| eye | 32 × 32 | 1,418.6 | 425.2 | 3.34× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,253.0 | 375.5 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 2,103.1 | 628.1 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,497.0 | 3,730.5 | 3.35× faster |
| Arguments: take clip | 8 × 3, float64 | 995.4 | 296.7 | 3.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,466.5 | 437.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,415.0 | 1,315.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,968.5 | 3,562.0 | 3.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,184.2 | 946.3 | 3.36× faster |
| diff | 3 elements | 1,760.2 | 523.0 | 3.37× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,473.0 | 437.4 | 3.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,820.5 | 1,428.5 | 3.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,640.0 | 1,078.6 | 3.37× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,461.5 | 433.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,447.0 | 3,390.5 | 3.38× faster |
| in-place left shift | 1,024 elements | 1,166.0 | 345.0 | 3.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,503.0 | 444.4 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,295.5 | 3,338.0 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,701.8 | 1,093.5 | 3.39× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,561.8 | 7,844.4 | 3.39× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,565.1 | 3,410.0 | 3.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,895.5 | 1,443.0 | 3.39× faster |
| Array method: any | 3 elements | 1,097.0 | 323.3 | 3.39× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,433.1 | 716.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,649.5 | 4,014.6 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,457.0 | 428.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,370.0 | 3,634.5 | 3.40× faster |
| moveaxis | 16 × 64 | 2,137.2 | 627.8 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 414.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,549.0 | 1,334.5 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 897.9 | 263.4 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,843.5 | 1,418.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,074.0 | 3,241.5 | 3.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,016.5 | 1,174.5 | 3.42× faster |
| moveaxis | 1 × 3 | 2,144.7 | 626.7 | 3.42× faster |
| Array method: min | 3 elements | 546.6 | 159.7 | 3.42× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,366.5 | 399.0 | 3.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,877.5 | 1,422.0 | 3.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,344.1 | 2,137.6 | 3.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 647.3 | 188.4 | 3.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,493.0 | 434.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.5 | 1,317.5 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 900.1 | 260.9 | 3.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,491.5 | 5,358.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,008.5 | 1,160.0 | 3.46× faster |
| trace | 1 × 3 | 985.4 | 285.1 | 3.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 399.5 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,252.5 | 1,808.0 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,844.5 | 1,398.5 | 3.46× faster |
| take | 1,024 elements | 2,263.8 | 652.9 | 3.47× faster |
| Array method: sum | 1,024 elements | 778.2 | 223.9 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,469.0 | 421.5 | 3.49× faster |
| rollaxis | 1 × 3 | 611.9 | 175.5 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,472.5 | 422.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,487.5 | 425.5 | 3.50× faster |
| rollaxis | 16 × 64 | 614.2 | 175.1 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,590.5 | 5,580.0 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,998.0 | 5,980.0 | 3.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,465.5 | 985.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,244.5 | 3,757.0 | 3.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,440.9 | 408.7 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,508.5 | 1,278.5 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,824.0 | 1,367.0 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,878.0 | 5,625.5 | 3.53× faster |
| cross | 1,024 × 3 | 22,704.8 | 6,415.3 | 3.54× faster |
| linalg.norm | 1,024 elements | 1,215.7 | 343.3 | 3.54× faster |
| Array method: max | 3 elements | 569.0 | 160.6 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,476.0 | 6,045.5 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,841.5 | 3,051.5 | 3.55× faster |
| sin | 1,024 elements | 6,824.1 | 1,920.1 | 3.55× faster |
| isposinf | 1,024 elements | 2,189.3 | 615.3 | 3.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,459.5 | 409.5 | 3.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 662.7 | 185.7 | 3.57× faster |
| intp | scalar 1,024 | 291.0 | 81.5 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,158.0 | 3,679.5 | 3.58× faster |
| intp | scalar 3 | 291.0 | 81.3 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,129.0 | 3,663.5 | 3.58× faster |
| int64 | scalar 3 | 291.0 | 81.2 | 3.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,703.5 | 1,033.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,242.0 | 1,741.0 | 3.59× faster |
| sin out | 512 elements | 4,028.8 | 1,123.4 | 3.59× faster |
| Output reuse: greater | 8 × 3, float64 | 649.5 | 180.9 | 3.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,654.5 | 1,296.0 | 3.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,208.5 | 1,728.0 | 3.59× faster |
| logical or | 1,024 elements | 1,615.6 | 449.5 | 3.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,001.5 | 3.59× faster |
| hstack | 1,024 elements | 1,935.9 | 536.9 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,406.5 | 3,717.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,734.0 | 3,253.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,707.5 | 472.5 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,761.0 | 2,977.5 | 3.61× faster |
| stack | 3 elements | 1,838.2 | 508.6 | 3.61× faster |
| linspace: retstep=True | 512 samples | 5,177.4 | 1,432.5 | 3.61× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,441.9 | 398.8 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,224.5 | 338.5 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 831.8 | 229.4 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,069.5 | 6,078.5 | 3.63× faster |
| Output reuse: minimum | 8 × 3, float64 | 675.9 | 186.1 | 3.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,423.5 | 391.2 | 3.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,514.0 | 1,240.5 | 3.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,671.5 | 2,930.4 | 3.64× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 588.1 | 161.4 | 3.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,637.0 | 1,272.5 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,180.6 | 872.8 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,640.5 | 3,192.5 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,752.0 | 1,303.0 | 3.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,272.0 | 1,719.5 | 3.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,922.5 | 1,349.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,434.0 | 3,134.5 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,268.3 | 2,813.7 | 3.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,514.5 | 415.0 | 3.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,749.0 | 7,593.0 | 3.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,572.3 | 430.1 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,770.0 | 2,946.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,670.5 | 1,274.5 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,508.0 | 3,130.5 | 3.68× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,403.5 | 380.5 | 3.69× faster |
| linspace: endpoint=False | 512 samples | 4,634.1 | 1,256.0 | 3.69× faster |
| in-place power | 1,024 elements | 885.5 | 240.0 | 3.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,185.2 | 591.7 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,661.5 | 1,531.5 | 3.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,468.5 | 397.0 | 3.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,428.6 | 386.2 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 28,733.5 | 7,763.1 | 3.70× faster |
| ravel multi index | 3 elements | 996.6 | 269.1 | 3.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,685.0 | 1,534.0 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,723.4 | 1,003.2 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,221.5 | 329.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,857.0 | 2,920.0 | 3.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,590.5 | 1,234.5 | 3.72× faster |
| Output reuse: positive | 512 × 3, float64 | 1,016.6 | 273.2 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,691.5 | 1,529.5 | 3.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,705.5 | 1,533.0 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,198.1 | 321.9 | 3.72× faster |
| Arguments: searchsorted right | 8 elements | 923.8 | 247.8 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,621.0 | 1,239.5 | 3.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,995.0 | 1,338.5 | 3.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,783.5 | 5,299.5 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,689.0 | 1,256.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,884.5 | 1,306.5 | 3.74× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,937.9 | 518.0 | 3.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,794.5 | 5,822.5 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,679.0 | 1,246.5 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,705.0 | 2,851.5 | 3.75× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,213.4 | 323.1 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,817.0 | 2,880.0 | 3.76× faster |
| cos | 1,024 elements | 7,590.0 | 2,016.1 | 3.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,648.5 | 1,234.0 | 3.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,046.5 | 277.0 | 3.78× faster |
| Output reuse: sin | 512 × 3, float64 | 10,280.4 | 2,720.6 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,719.0 | 1,248.5 | 3.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 646.9 | 171.1 | 3.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,158.0 | 1,364.0 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,708.7 | 980.6 | 3.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,131.0 | 5,056.0 | 3.78× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,518.5 | 401.0 | 3.79× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,597.8 | 421.9 | 3.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,689.5 | 1,237.0 | 3.79× faster |
| around | 1,024 elements | 1,388.0 | 365.8 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 854.7 | 225.2 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,980.0 | 1,574.0 | 3.80× faster |
| fromiter | 1,024 elements | 19,667.5 | 5,175.5 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,197.5 | 1,366.0 | 3.80× faster |
| Output reuse: less | 8 × 3, float64 | 647.7 | 169.9 | 3.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,041.5 | 273.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 866.9 | 226.9 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,767.5 | 1,239.5 | 3.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,548.0 | 1,181.5 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,095.0 | 1,323.5 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,284.0 | 1,631.5 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 851.9 | 220.6 | 3.86× faster |
| 2D vector addition | indexed row, tuple as left operand | 852.7 | 220.7 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,658.0 | 1,205.0 | 3.87× faster |
| Output reuse: equal | 8 × 3, float64 | 654.1 | 168.7 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,477.0 | 3,213.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,422.0 | 3,196.5 | 3.89× faster |
| Output reuse: greater equal | 8 × 3, float64 | 649.7 | 167.1 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,960.5 | 1,018.5 | 3.89× faster |
| int64 | scalar 1,024 | 311.2 | 80.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,478.0 | 1,665.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,717.5 | 1,212.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 854.3 | 219.4 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 649.5 | 166.8 | 3.89× faster |
| meshgrid | two 32-element vectors | 11,478.4 | 2,936.2 | 3.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,491.1 | 636.7 | 3.91× faster |
| round | 1,024 elements | 1,272.0 | 325.0 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,255.5 | 320.0 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 862.0 | 219.5 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 856.7 | 217.8 | 3.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,580.0 | 1,418.5 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,275.5 | 3,119.5 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 871.2 | 221.1 | 3.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,984.5 | 503.5 | 3.94× faster |
| full like | 3 elements | 842.1 | 213.4 | 3.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,235.0 | 1,831.5 | 3.95× faster |
| outer | 1,024 elements | 12,182.3 | 3,082.4 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 846.6 | 214.2 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,356.5 | 3,117.5 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 888.2 | 223.9 | 3.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 888.7 | 223.9 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,056.0 | 1,021.0 | 3.97× faster |
| Output reuse: tan | 512 × 3, float64 | 11,177.6 | 2,804.7 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 845.0 | 211.8 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,277.5 | 1,072.0 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 870.4 | 217.6 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,601.0 | 1,400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,648.5 | 1,411.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,041.5 | 1,009.0 | 4.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,915.3 | 477.7 | 4.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,067.5 | 1,760.0 | 4.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,689.5 | 1,415.0 | 4.02× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,224.5 | 1,297.5 | 4.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,227.5 | 1,048.5 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,267.5 | 1,058.0 | 4.03× faster |
| clip | 1,024 elements | 2,357.5 | 583.2 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,168.7 | 288.3 | 4.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,023.9 | 992.5 | 4.05× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,528.0 | 623.0 | 4.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,167.1 | 287.4 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,501.0 | 615.5 | 4.06× faster |
| identity | 2 × 2 | 1,437.5 | 353.7 | 4.06× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,336.5 | 1,312.7 | 4.07× faster |
| tan | 1,024 elements | 8,125.3 | 1,998.7 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,452.5 | 602.0 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,567.5 | 4,797.5 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,337.5 | 573.0 | 4.08× faster |
| expand dims | 3 elements | 1,317.3 | 322.7 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,497.5 | 366.5 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,167.6 | 285.7 | 4.09× faster |
| unique: return index | 512 elements | 14,465.8 | 3,538.1 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.7 | 214.5 | 4.09× faster |
| full | 3 elements | 699.4 | 170.9 | 4.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,263.0 | 5,195.5 | 4.09× faster |
| broadcast shapes | 1,024 elements | 1,135.4 | 277.4 | 4.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,864.4 | 699.5 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 901.5 | 219.9 | 4.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,118.5 | 5,144.5 | 4.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,451.0 | 597.0 | 4.11× faster |
| Array protocol: iter | 3 int64 elements | 569.2 | 138.6 | 4.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,369.5 | 576.5 | 4.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,908.5 | 3,139.6 | 4.11× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,280.0 | 797.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,137.0 | 1,248.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,039.0 | 5,340.0 | 4.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,491.5 | 1,572.5 | 4.13× faster |
| broadcast shapes | 3 elements | 1,144.0 | 276.8 | 4.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,742.8 | 2,112.8 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,417.0 | 584.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,160.5 | 5,345.5 | 4.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,421.0 | 4,921.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,164.5 | 1,244.5 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,445.0 | 347.5 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,451.5 | 348.5 | 4.16× faster |
| amin | 1,024 elements | 1,456.2 | 349.4 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,286.0 | 1,027.5 | 4.17× faster |
| linalg.det | 32 × 32 | 9,603.5 | 2,297.1 | 4.18× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,359.5 | 564.0 | 4.18× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,503.5 | 597.5 | 4.19× faster |
| determinant | 32 × 32 | 9,613.4 | 2,289.9 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,758.0 | 5,180.0 | 4.20× faster |
| expand dims | 1,024 elements | 1,357.2 | 323.1 | 4.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,144.0 | 5,026.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,459.0 | 584.5 | 4.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,171.0 | 1,228.5 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,233.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,269.0 | 1,249.5 | 4.22× faster |
| amax | 1,024 elements | 1,460.0 | 346.2 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.0 | 352.5 | 4.22× faster |
| bincount | 1,024 elements | 1,292.3 | 305.9 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,366.5 | 322.5 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,786.0 | 893.5 | 4.24× faster |
| 3D vector addition | existing row, tuple as left operand | 728.6 | 171.8 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,213.0 | 992.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,496.0 | 586.5 | 4.26× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 667.2 | 156.7 | 4.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,984.5 | 5,160.5 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,371.5 | 1,255.5 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,853.5 | 900.5 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,412.0 | 329.5 | 4.29× faster |
| identity | 32 × 32 | 1,925.5 | 448.9 | 4.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 749.0 | 174.5 | 4.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,038.0 | 1,404.5 | 4.30× faster |
| Output reuse: take | 512 × 3, float64 | 3,574.7 | 831.4 | 4.30× faster |
| Output reuse: sum | 512 × 3, float64 | 8,922.4 | 2,068.5 | 4.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,090.7 | 484.2 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,322.5 | 1,231.5 | 4.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,799.7 | 647.2 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,410.0 | 556.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,107.0 | 1,177.5 | 4.34× faster |
| Output reuse: std | 512 × 3, float64 | 29,025.4 | 6,690.6 | 4.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,797.9 | 644.8 | 4.34× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,492.6 | 2,184.5 | 4.35× faster |
| 2D vector addition | existing row, tuple as right operand | 668.0 | 153.7 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,244.0 | 1,206.5 | 4.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,760.0 | 1,555.0 | 4.35× faster |
| in-place bitwise or | 1,024 elements | 1,141.5 | 262.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,101.5 | 1,172.5 | 4.35× faster |
| right shift | 1,024 elements | 1,352.7 | 310.8 | 4.35× faster |
| in-place bitwise xor | 1,024 elements | 1,166.5 | 268.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,314.5 | 1,220.5 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,552.0 | 585.5 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,390.0 | 548.0 | 4.36× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,593.1 | 1,281.7 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,396.0 | 549.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,385.5 | 546.0 | 4.37× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,544.7 | 2,184.3 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,446.0 | 559.5 | 4.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,222.0 | 279.5 | 4.37× faster |
| Array method: any | 1,024 elements | 1,411.5 | 322.7 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,522.0 | 576.5 | 4.37× faster |
| broadcast to | 3 elements | 2,030.0 | 464.0 | 4.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,554.3 | 1,953.2 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,871.1 | 426.0 | 4.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,485.5 | 1,020.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,521.0 | 573.5 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,508.0 | 343.0 | 4.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,432.3 | 780.1 | 4.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,343.0 | 759.7 | 4.40× faster |
| interp | 1,024 elements | 7,291.6 | 1,655.0 | 4.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,503.5 | 341.0 | 4.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,778.0 | 1,309.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,357.0 | 1,213.0 | 4.42× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 741.4 | 167.6 | 4.42× faster |
| repeat | 3 elements | 847.4 | 191.5 | 4.43× faster |
| Output reuse: var | 512 × 3, float64 | 28,083.4 | 6,345.6 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,613.5 | 590.5 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,612.5 | 1,042.0 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,473.0 | 332.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,603.5 | 586.0 | 4.44× faster |
| broadcast to | 1,024 elements | 2,071.3 | 466.0 | 4.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,481.5 | 333.0 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,351.5 | 528.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,428.5 | 544.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,534.0 | 567.0 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 19,862.0 | 4,441.0 | 4.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,776.5 | 1,290.0 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,752.5 | 1,284.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,394.5 | 533.0 | 4.49× faster |
| 2D vector addition | existing row, tuple as left operand | 671.4 | 149.4 | 4.49× faster |
| in-place bitwise and | 1,024 elements | 1,187.0 | 264.0 | 4.50× faster |
| matmul | 3 elements | 733.4 | 163.1 | 4.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,890.5 | 864.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,387.5 | 530.5 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,111.0 | 4,467.5 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,161.5 | 258.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,480.5 | 328.5 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,508.5 | 555.5 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,387.0 | 528.5 | 4.52× faster |
| positive | 1,024 elements | 830.9 | 183.3 | 4.53× faster |
| integer power | 1,024 elements, int64 | 2,372.7 | 523.0 | 4.54× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 969.0 | 213.5 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,483.0 | 326.5 | 4.54× faster |
| vecdot | 3 elements | 712.7 | 156.8 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,176.0 | 4.55× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 670.6 | 147.4 | 4.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,227.0 | 929.0 | 4.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,904.0 | 418.2 | 4.55× faster |
| count nonzero | 1,024 elements | 783.3 | 172.0 | 4.55× faster |
| 3D vector addition | existing row, tuple as right operand | 703.1 | 154.3 | 4.56× faster |
| where | 3 elements | 790.2 | 173.4 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,433.5 | 534.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,234.5 | 1,148.0 | 4.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,917.5 | 859.0 | 4.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,424.5 | 970.0 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 892.0 | 195.5 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,790.5 | 1,049.0 | 4.57× faster |
| Output reuse: right shift | 8 × 3, int64 | 753.7 | 164.8 | 4.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,192.0 | 260.5 | 4.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,362.0 | 734.5 | 4.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,963.0 | 1,739.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,330.5 | 1,163.5 | 4.58× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 748.2 | 162.9 | 4.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,486.0 | 323.5 | 4.59× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,397.0 | 521.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,447.0 | 532.0 | 4.60× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,526.0 | 6,418.1 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,083.5 | 1,104.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,459.5 | 533.5 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as right operand | 663.4 | 143.9 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,501.5 | 542.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,445.0 | 530.0 | 4.61× faster |
| integer pow | 1,024 elements, int64 | 2,409.4 | 522.2 | 4.61× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,434.0 | 6,160.4 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,069.5 | 1,098.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,605.0 | 564.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,501.0 | 541.0 | 4.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.0 | 315.5 | 4.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 758.6 | 164.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,322.5 | 502.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,434.5 | 526.0 | 4.63× faster |
| Arguments: var correction | 512 × 3, float64 | 28,244.3 | 6,084.6 | 4.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,686.0 | 1,224.0 | 4.65× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,566.8 | 6,362.3 | 4.65× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,398.1 | 1,591.0 | 4.65× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,136.8 | 2,609.6 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,538.0 | 545.5 | 4.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,728.0 | 800.5 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,355.0 | 505.5 | 4.66× faster |
| Arguments: std correction | 512 × 3, float64 | 29,193.9 | 6,256.1 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,015.0 | 4,498.5 | 4.67× faster |
| Output reuse: left shift | 8 × 3, int64 | 747.0 | 159.8 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,007.0 | 1,071.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 547.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,585.0 | 552.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.5 | 512.5 | 4.68× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,842.1 | 819.2 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 691.5 | 147.4 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,122.0 | 4,499.5 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,192.5 | 254.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 689.8 | 146.9 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,416.0 | 1,366.0 | 4.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,584.5 | 550.0 | 4.70× faster |
| ravel multi index | 1,024 elements | 6,004.1 | 1,276.3 | 4.70× faster |
| integer operator.power | 1,024 elements, int64 | 2,453.3 | 521.2 | 4.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,857.9 | 2,093.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,412.0 | 512.0 | 4.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,358.0 | 288.0 | 4.72× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 705.3 | 149.5 | 4.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,559.5 | 4,569.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 1,672.5 | 4.72× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,558.1 | 6,043.9 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,382.0 | 504.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,378.5 | 4,520.5 | 4.73× faster |
| fabs | 1,024 elements | 1,768.3 | 373.9 | 4.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,013.0 | 214.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,228.0 | 1,104.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,462.5 | 520.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,134.0 | 5,514.5 | 4.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,780.1 | 586.0 | 4.74× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 701.7 | 147.9 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,573.0 | 542.0 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,535.0 | 533.5 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,279.5 | 5,526.5 | 4.76× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,537.0 | 533.5 | 4.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,748.5 | 4,570.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,511.5 | 1,157.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,626.0 | 551.5 | 4.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,513.0 | 4,515.5 | 4.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,860.0 | 809.5 | 4.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,925.5 | 822.5 | 4.77× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,469.0 | 307.5 | 4.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,664.5 | 976.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,338.5 | 489.0 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,417.0 | 505.0 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,571.0 | 536.5 | 4.79× faster |
| interp.unordered | 1,024 elements | 61,329.5 | 12,779.9 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.0 | 542.5 | 4.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,352.0 | 281.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,430.5 | 505.5 | 4.81× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,594.5 | 539.5 | 4.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 971.5 | 202.0 | 4.81× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,547.0 | 529.5 | 4.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,588.5 | 538.0 | 4.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,179.0 | 245.0 | 4.81× faster |
| 3D vector subtraction | existing row, tuple as right operand | 696.0 | 144.6 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,204.5 | 250.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,542.5 | 526.5 | 4.83× faster |
| Output reuse: stack | 512 × 3, float64 | 6,998.1 | 1,448.7 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,384.0 | 286.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,065.5 | 1,048.5 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,416.5 | 500.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,189.5 | 246.0 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,571.0 | 531.5 | 4.84× faster |
| prod | 1,024 elements | 2,369.1 | 489.7 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,431.0 | 502.0 | 4.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,644.5 | 545.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,197.5 | 247.0 | 4.85× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,877.0 | 1,210.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,535.5 | 522.0 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,282.0 | 263.5 | 4.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,468.3 | 712.6 | 4.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,236.5 | 254.0 | 4.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 715.9 | 146.9 | 4.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,027.0 | 1,236.0 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 680.8 | 139.6 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 724.1 | 148.4 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,449.5 | 1,116.0 | 4.88× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 930.5 | 190.0 | 4.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,743.5 | 968.5 | 4.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,190.5 | 243.0 | 4.90× faster |
| array | 1,024 elements | 30,034.5 | 6,120.7 | 4.91× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,132.5 | 1,045.1 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,127.0 | 1,042.5 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,204.5 | 1,058.0 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,176.0 | 238.5 | 4.93× faster |
| outer | 3 elements | 1,714.6 | 347.3 | 4.94× faster |
| Array protocol: repr | 1,024 int64 elements | 29,807.0 | 6,030.4 | 4.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,322.5 | 874.5 | 4.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,551.5 | 515.5 | 4.95× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.0 | 513.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,143.0 | 1,037.5 | 4.96× faster |
| Array method: mean | 1,024 elements | 2,147.9 | 432.0 | 4.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,121.1 | 1,029.3 | 4.98× faster |
| repeat | 1,024 elements | 2,915.6 | 585.8 | 4.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,609.0 | 925.5 | 4.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,683.0 | 1,141.0 | 4.98× faster |
| zeros like: dtype=bool | 8 elements | 1,022.6 | 205.3 | 4.98× faster |
| meshgrid | two 3-element vectors | 10,110.7 | 2,029.2 | 4.98× faster |
| nonzero | 1,024 elements | 2,926.9 | 587.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,480.0 | 495.5 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,594.0 | 518.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,591.5 | 517.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,496.5 | 1,097.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 708.7 | 141.2 | 5.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,157.5 | 5,402.5 | 5.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,204.0 | 239.5 | 5.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,674.0 | 1,720.0 | 5.04× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,475.5 | 490.0 | 5.05× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,078.5 | 213.0 | 5.06× faster |
| flatnonzero | 1,024 elements | 3,432.8 | 677.8 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,193.0 | 235.0 | 5.08× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,379.5 | 271.5 | 5.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,734.5 | 929.5 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,455.5 | 5,389.0 | 5.09× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,181.9 | 428.2 | 5.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,196.5 | 234.5 | 5.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,701.5 | 915.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,940.5 | 1,156.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,618.5 | 508.5 | 5.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,906.5 | 1,339.5 | 5.16× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,045.5 | 202.5 | 5.16× faster |
| integer operator.matmul | 3 elements, int64 | 726.0 | 140.3 | 5.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,644.7 | 510.2 | 5.18× faster |
| linspace | 1,024 elements | 5,203.2 | 1,000.7 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,299.0 | 441.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,503.5 | 478.5 | 5.23× faster |
| searchsorted | 3 elements | 874.6 | 167.0 | 5.24× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,198.0 | 228.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,438.5 | 464.0 | 5.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,733.0 | 1,660.0 | 5.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,033.0 | 956.5 | 5.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,597.5 | 872.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,792.0 | 908.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,937.5 | 934.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,865.5 | 1,109.5 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,544.5 | 481.0 | 5.29× faster |
| split | 1,024 elements | 6,634.7 | 1,252.3 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,553.0 | 481.5 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,411.5 | 454.0 | 5.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,882.0 | 918.5 | 5.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,292.0 | 243.0 | 5.32× faster |
| arctan2 | 1,024 elements | 16,649.1 | 3,130.8 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,617.5 | 491.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 1,099.0 | 205.8 | 5.34× faster |
| array split | 1,024 elements | 6,001.8 | 1,123.7 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,398.5 | 261.5 | 5.35× faster |
| in-place bitwise and | 3 elements | 894.0 | 167.0 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,634.0 | 491.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,326.0 | 433.5 | 5.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,219.5 | 7,679.5 | 5.37× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,398.5 | 260.5 | 5.37× faster |
| zeros like: dtype=float | 8 elements | 1,031.7 | 192.1 | 5.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,433.0 | 453.0 | 5.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,588.5 | 480.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,463.0 | 457.0 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,393.5 | 814.5 | 5.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,355.0 | 435.0 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,494.0 | 459.0 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,854.5 | 1,261.5 | 5.43× faster |
| sinh | 1,024 elements | 13,907.5 | 2,557.2 | 5.44× faster |
| Array method: sum | 3 elements | 559.7 | 102.9 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,820.0 | 1,252.5 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 1,033.3 | 189.7 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,557.5 | 469.5 | 5.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,440.5 | 447.0 | 5.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,867.0 | 890.5 | 5.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,243.5 | 227.5 | 5.47× faster |
| around | 3 elements | 963.1 | 176.2 | 5.47× faster |
| Arguments: interp period | 8 elements | 9,103.1 | 1,664.9 | 5.47× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,094.0 | 748.0 | 5.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,711.5 | 860.5 | 5.48× faster |
| split | 3 elements | 5,860.5 | 1,067.8 | 5.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,418.5 | 804.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,517.5 | 458.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,413.5 | 438.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,515.0 | 456.5 | 5.51× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,319.5 | 239.5 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,626.5 | 839.5 | 5.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,894.5 | 888.0 | 5.51× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,327.0 | 966.0 | 5.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,370.0 | 429.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,370.5 | 428.5 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,689.0 | 846.0 | 5.54× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,344.7 | 964.0 | 5.54× faster |
| in-place right shift | 3 elements | 865.0 | 156.0 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,440.5 | 440.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,611.0 | 470.5 | 5.55× faster |
| in-place bitwise or | 3 elements | 863.5 | 155.5 | 5.55× faster |
| Output reuse: mean | 512 × 3, float64 | 11,207.3 | 2,016.9 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,401.5 | 432.0 | 5.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,434.5 | 976.0 | 5.57× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,832.5 | 7,329.0 | 5.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,133.0 | 920.5 | 5.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,790.1 | 1,565.9 | 5.61× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,347.9 | 239.8 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,733.5 | 840.0 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,553.5 | 453.0 | 5.64× faster |
| argsort | 3 elements, non-monotonic | 1,160.4 | 204.7 | 5.67× faster |
| array split | 3 elements | 5,247.4 | 925.5 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,360.0 | 416.0 | 5.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,951.8 | 871.6 | 5.68× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,379.5 | 418.5 | 5.69× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,513.5 | 441.0 | 5.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.5 | 833.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,322.0 | 406.5 | 5.71× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,246.6 | 1,615.3 | 5.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,371.0 | 413.0 | 5.74× faster |
| in-place mod | 3 elements | 896.0 | 156.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,367.5 | 412.0 | 5.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,595.0 | 451.5 | 5.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,322.5 | 404.0 | 5.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,332.5 | 753.5 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,369.5 | 412.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,346.5 | 408.0 | 5.75× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,856.2 | 842.5 | 5.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,197.9 | 553.2 | 5.78× faster |
| Array method: all | 3 elements | 1,012.9 | 175.2 | 5.78× faster |
| zeros like: dtype=int | 512 elements | 1,290.4 | 222.3 | 5.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,294.0 | 911.0 | 5.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,403.0 | 413.5 | 5.81× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,406.2 | 413.6 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,370.5 | 235.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,582.0 | 442.0 | 5.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,372.0 | 405.5 | 5.85× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,049.3 | 3,597.7 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,247.0 | 383.0 | 5.87× faster |
| Output reuse: round | 8 × 3, float64 | 954.7 | 162.3 | 5.88× faster |
| zeros like: dtype=float | 512 elements | 1,291.4 | 219.5 | 5.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,975.0 | 674.5 | 5.89× faster |
| interp.periodic | 3 elements | 8,979.3 | 1,520.5 | 5.91× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,574.8 | 2,122.5 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,379.0 | 401.5 | 5.93× faster |
| argmax | 3 elements | 911.4 | 153.7 | 5.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,340.5 | 394.0 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,768.0 | 2,143.6 | 5.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,861.0 | 814.5 | 5.97× faster |
| isclose | 1,024 elements | 17,021.1 | 2,851.8 | 5.97× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,440.5 | 241.0 | 5.98× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 957.6 | 160.2 | 5.98× faster |
| operator.matmul | 3 elements | 772.7 | 129.1 | 5.99× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,875.3 | 480.3 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,377.0 | 1,062.5 | 6.00× faster |
| in-place bitwise xor | 3 elements | 854.0 | 142.0 | 6.01× faster |
| in-place left shift | 3 elements | 866.5 | 144.0 | 6.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,150.5 | 1,353.5 | 6.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,285.5 | 379.0 | 6.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,327.5 | 1,380.0 | 6.03× faster |
| hstack | 3 elements | 1,159.5 | 190.5 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,156.5 | 1,340.0 | 6.09× faster |
| argmin | 3 elements | 903.6 | 148.4 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,215.0 | 1,345.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,767.5 | 779.5 | 6.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,696.0 | 603.5 | 6.12× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,773.8 | 1,921.8 | 6.13× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,665.9 | 433.6 | 6.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,114.0 | 1,313.0 | 6.18× faster |
| Array method: mean | 3 elements | 1,897.1 | 305.4 | 6.21× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,206.4 | 355.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,590.5 | 575.0 | 6.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,711.4 | 433.6 | 6.25× faster |
| 2D vector cross product | pre-existing rows | 444.0 | 70.7 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,078.5 | 1,286.0 | 6.28× faster |
| inner | 3 elements | 730.9 | 116.2 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,102.0 | 1,287.5 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,311.0 | 1,316.5 | 6.31× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,700.8 | 268.0 | 6.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,512.2 | 2,891.4 | 6.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,494.5 | 1,011.5 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,993.0 | 1,087.5 | 6.43× faster |
| ptp | 3 elements | 1,972.8 | 305.0 | 6.47× faster |
| round | 3 elements | 874.1 | 134.9 | 6.48× faster |
| ones like | 3 elements | 1,064.2 | 163.6 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,322.0 | 356.0 | 6.52× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,420.9 | 10,336.4 | 6.52× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,065.5 | 923.3 | 6.57× faster |
| sum | 1,024 elements | 1,551.0 | 235.9 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,711.0 | 562.0 | 6.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,192.6 | 634.6 | 6.61× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,149.9 | 778.0 | 6.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,757.0 | 1,167.5 | 6.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,824.8 | 273.2 | 6.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,035.0 | 1,053.0 | 6.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,367.5 | 354.0 | 6.69× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,963.2 | 5,521.5 | 6.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,754.0 | 1,154.5 | 6.72× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,176.1 | 619.3 | 6.74× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,604.9 | 534.4 | 6.75× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,073.9 | 10,378.9 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,242.0 | 331.5 | 6.76× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,552.0 | 374.0 | 6.82× faster |
| Output reuse: amin | 512 × 3, float64 | 18,986.7 | 2,763.0 | 6.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,496.3 | 3,836.3 | 6.91× faster |
| mod | 1,024 elements | 8,122.2 | 1,170.1 | 6.94× faster |
| remainder | 1,024 elements | 8,127.0 | 1,170.1 | 6.95× faster |
| zeros like | 1,024 elements | 1,243.2 | 178.7 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,370.0 | 340.5 | 6.96× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,221.0 | 319.0 | 6.96× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,324.0 | 333.0 | 6.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,965.0 | 424.5 | 6.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,895.2 | 270.8 | 7.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,281.9 | 611.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,582.5 | 368.5 | 7.01× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,444.7 | 206.1 | 7.01× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,404.5 | 342.5 | 7.02× faster |
| tile | 1,024 elements | 2,912.4 | 412.0 | 7.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,703.0 | 2,490.5 | 7.11× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,625.5 | 8,630.2 | 7.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,216.5 | 310.0 | 7.15× faster |
| cumsum | 3 elements | 1,307.6 | 182.6 | 7.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,155.5 | 300.5 | 7.17× faster |
| nansum | 1,024 elements, finite/NaN | 7,192.7 | 1,001.2 | 7.18× faster |
| ones | 3 elements | 786.0 | 108.9 | 7.22× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,427.2 | 4,471.5 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,344.0 | 321.5 | 7.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,909.0 | 398.5 | 7.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,559.5 | 1,581.5 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,997.5 | 409.5 | 7.32× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,823.3 | 248.9 | 7.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,825.5 | 384.0 | 7.36× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,826.5 | 8,524.5 | 7.37× faster |
| allclose | 1,024 elements | 19,098.2 | 2,587.7 | 7.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,409.5 | 325.0 | 7.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,792.5 | 376.5 | 7.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.5 | 404.0 | 7.43× faster |
| Arguments: unique options | 512 elements | 31,991.9 | 4,306.1 | 7.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.5 | 410.0 | 7.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,385.0 | 320.5 | 7.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,219.5 | 298.0 | 7.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,094.0 | 1,086.5 | 7.45× faster |
| Output reuse: prod | 8 × 3, float64 | 1,810.3 | 242.8 | 7.46× faster |
| indices | 2 × 2 | 2,328.1 | 312.1 | 7.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,173.8 | 559.4 | 7.46× faster |
| random.uniform | 3 elements | 1,643.0 | 219.2 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,288.5 | 305.0 | 7.50× faster |
| Output reuse: take | 8 × 3, float64 | 1,557.9 | 206.8 | 7.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,692.3 | 622.4 | 7.54× faster |
| zeros like | 3 elements | 900.5 | 118.9 | 7.57× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,633.7 | 215.4 | 7.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,292.5 | 301.0 | 7.62× faster |
| var | 1,024 elements | 10,093.8 | 1,323.7 | 7.63× faster |
| diagflat | 32 elements | 4,077.4 | 534.2 | 7.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,166.5 | 283.5 | 7.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,534.5 | 331.0 | 7.66× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,660.6 | 216.8 | 7.66× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,375.4 | 1,613.0 | 7.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,076.3 | 270.6 | 7.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,947.0 | 383.0 | 7.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,441.5 | 314.5 | 7.76× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,324.0 | 299.0 | 7.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,896.3 | 242.7 | 7.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,627.5 | 1,998.0 | 7.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,037.0 | 387.5 | 7.84× faster |
| Output reuse: amax | 8 × 3, float64 | 2,090.4 | 266.7 | 7.84× faster |
| isneginf | 3 elements | 1,219.3 | 155.5 | 7.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,239.0 | 285.5 | 7.84× faster |
| clip | 3 elements | 1,769.3 | 225.5 | 7.85× faster |
| std | 1,024 elements | 10,709.7 | 1,364.7 | 7.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.0 | 310.0 | 7.85× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,747.0 | 2,768.0 | 7.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,439.0 | 310.0 | 7.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,399.7 | 177.4 | 7.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,590.5 | 326.5 | 7.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,839.0 | 357.0 | 7.95× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,473.5 | 310.5 | 7.97× faster |
| unique: return index | 8 elements | 4,660.0 | 584.2 | 7.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,263.5 | 283.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 362.5 | 8.00× faster |
| 2D vector dot product | pre-existing rows | 542.2 | 67.1 | 8.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,402.5 | 296.0 | 8.12× faster |
| 3D vector dot product | pre-existing rows | 543.8 | 66.9 | 8.13× faster |
| Output reuse: any | 8 × 3, float64 | 1,909.8 | 234.8 | 8.13× faster |
| dot | 3 elements | 542.9 | 66.7 | 8.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,167.0 | 389.0 | 8.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,271.5 | 1,870.0 | 8.17× faster |
| mean | 1,024 elements | 2,557.0 | 309.9 | 8.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,273.5 | 275.0 | 8.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,452.5 | 296.0 | 8.29× faster |
| operator.divmod | 1,024 elements | 10,057.9 | 1,213.8 | 8.29× faster |
| Output reuse: amax | 512 × 3, float64 | 18,965.0 | 2,283.6 | 8.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,461.0 | 296.0 | 8.31× faster |
| linspace: dtype=int64 | 8 samples | 5,526.8 | 663.9 | 8.32× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,835.4 | 580.2 | 8.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,303.5 | 2,428.7 | 8.36× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,608.8 | 192.4 | 8.36× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,719.7 | 563.6 | 8.37× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,242.1 | 148.2 | 8.38× faster |
| any | 3 elements | 1,765.9 | 209.8 | 8.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,471.5 | 293.5 | 8.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,265.0 | 268.0 | 8.45× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,624.7 | 191.0 | 8.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,960.0 | 347.5 | 8.52× faster |
| integer divmod | 1,024 elements, int64 | 10,088.5 | 1,184.1 | 8.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,456.0 | 3,450.0 | 8.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,914.5 | 340.5 | 8.56× faster |
| diagflat | 3 elements | 3,749.3 | 435.4 | 8.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,046.5 | 351.5 | 8.67× faster |
| prod | 3 elements | 1,304.5 | 149.7 | 8.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,267.0 | 258.5 | 8.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,987.0 | 340.5 | 8.77× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,360.5 | 266.5 | 8.86× faster |
| cumprod | 3 elements | 1,231.5 | 138.8 | 8.87× faster |
| linalg.det | 3 × 3 | 2,313.0 | 260.3 | 8.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,537.0 | 284.0 | 8.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,402.5 | 268.0 | 8.96× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,178.5 | 243.0 | 8.97× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,316.0 | 257.5 | 8.99× faster |
| linspace: dtype=bool | 8 samples | 5,045.3 | 560.6 | 9.00× faster |
| determinant | 3 × 3 | 2,346.9 | 260.3 | 9.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,012.2 | 2,870.9 | 9.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,127.5 | 234.5 | 9.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,507.0 | 276.0 | 9.08× faster |
| linspace: dtype=float64 | 8 samples | 4,651.3 | 510.4 | 9.11× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,446.9 | 597.4 | 9.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,656.0 | 2,247.7 | 9.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,820.0 | 524.1 | 9.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,030.5 | 2,174.9 | 9.21× faster |
| squared length | 3 elements | 593.1 | 64.0 | 9.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,264.5 | 3,043.5 | 9.29× faster |
| 3D vector squared length | pre-existing rows | 596.8 | 63.9 | 9.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,193.8 | 2,161.2 | 9.34× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,430.5 | 2,935.0 | 9.35× faster |
| 2D vector squared length | pre-existing rows | 594.4 | 63.4 | 9.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,818.7 | 192.8 | 9.43× faster |
| Output reuse: all | 512 × 3, float64 | 8,396.0 | 889.3 | 9.44× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,513.6 | 265.1 | 9.48× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,846.6 | 2,083.1 | 9.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,313.5 | 345.0 | 9.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,077.0 | 316.5 | 9.72× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,964.3 | 200.4 | 9.80× faster |
| Output reuse: prod | 512 × 3, float64 | 8,664.2 | 881.3 | 9.83× faster |
| linspace: endpoint=False | 8 samples | 3,869.3 | 392.0 | 9.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,343.5 | 237.0 | 9.89× faster |
| isposinf | 3 elements | 1,533.1 | 154.2 | 9.94× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,372.0 | 237.5 | 9.99× faster |
| any | 1,024 elements | 2,102.1 | 210.4 | 9.99× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,805.0 | 179.8 | 10.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,171.0 | 309.5 | 10.25× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,804.1 | 1,923.0 | 10.30× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,025.6 | 875.9 | 10.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,765.0 | 266.4 | 10.38× faster |
| linspace: retstep=True | 8 samples | 4,379.2 | 419.0 | 10.45× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,699.1 | 351.8 | 10.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,856.3 | 271.4 | 10.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,700.0 | 342.9 | 10.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,935.0 | 270.6 | 10.85× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,621.8 | 148.7 | 10.91× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,817.4 | 5,568.1 | 10.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,087.2 | 556.8 | 10.93× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,960.9 | 5,541.4 | 11.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,204.0 | 1,108.5 | 11.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,284.5 | 1,367.5 | 11.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,223.0 | 1,093.5 | 11.18× faster |
| sum | 3 elements | 1,270.1 | 113.6 | 11.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,034.0 | 1,073.0 | 11.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,859.4 | 5,513.3 | 11.22× faster |
| unravel index | 1,024 elements | 15,377.0 | 1,365.4 | 11.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,366.5 | 5,601.4 | 11.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,315.0 | 1,348.5 | 11.36× faster |
| amax | 3 elements | 1,244.1 | 108.7 | 11.45× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,642.8 | 5,559.9 | 11.45× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,717.5 | 1,513.4 | 11.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,653.0 | 395.0 | 11.78× faster |
| amin | 3 elements | 1,280.6 | 108.0 | 11.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,104.5 | 1,018.5 | 11.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,096.6 | 5,560.1 | 11.89× faster |
| all | 3 elements | 1,687.8 | 140.9 | 11.98× faster |
| mean | 3 elements | 2,196.0 | 183.3 | 11.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 66,206.3 | 5,523.5 | 11.99× faster |
| nansum | 3 elements, finite/NaN | 3,540.5 | 294.6 | 12.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,989.0 | 1,074.0 | 12.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,735.0 | 391.5 | 12.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,959.0 | 1,042.5 | 12.43× faster |
| tile | 3 elements | 2,394.7 | 190.4 | 12.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,527.5 | 359.0 | 12.61× faster |
| argwhere | 3 elements | 1,831.8 | 145.0 | 12.63× faster |
| roll | 1,024 elements | 6,138.6 | 485.7 | 12.64× faster |
| integer remainder | 1,024 elements, int64 | 8,477.8 | 669.4 | 12.66× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,389.0 | 2,237.5 | 12.69× faster |
| integer mod | 1,024 elements, int64 | 8,465.1 | 665.6 | 12.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,856.0 | 1,004.5 | 12.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,988.0 | 1,010.0 | 12.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,614.5 | 358.0 | 12.89× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,462.9 | 654.1 | 12.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,623.5 | 2,035.5 | 13.08× faster |
| 3D vector length (norm) | pre-existing rows | 1,058.4 | 80.8 | 13.10× faster |
| linalg.norm | 3 elements | 1,066.8 | 80.8 | 13.20× faster |
| integer floor divide | 1,024 elements, int64 | 8,353.1 | 626.4 | 13.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,007.5 | 5,511.2 | 13.43× faster |
| Output reuse: any | 512 × 3, float64 | 7,648.1 | 568.9 | 13.44× faster |
| 2D vector length (norm) | pre-existing rows | 1,075.2 | 79.8 | 13.47× faster |
| squared distance | 3 elements | 1,014.3 | 75.2 | 13.49× faster |
| Output reuse: mean | 8 × 3, float64 | 3,722.9 | 273.0 | 13.64× faster |
| operator.floordiv | 1,024 elements | 8,436.7 | 615.6 | 13.70× faster |
| random.seed | seed value | 1,374.9 | 100.2 | 13.72× faster |
| 3D vector distance | pre-existing rows | 1,580.7 | 114.4 | 13.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,940.6 | 1,153.4 | 13.82× faster |
| 3D vector squared distance | pre-existing rows | 1,021.5 | 73.7 | 13.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,527.0 | 324.5 | 13.95× faster |
| distance | 3 elements | 1,588.0 | 113.6 | 13.98× faster |
| 2D vector distance | pre-existing rows | 1,576.2 | 112.6 | 14.00× faster |
| 2D vector squared distance | pre-existing rows | 1,011.3 | 72.2 | 14.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,829.5 | 344.5 | 14.02× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,590.6 | 890.2 | 14.14× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,990.1 | 4,412.6 | 14.28× faster |
| unique: axis=0, return counts | 512 × 2 | 197,532.0 | 13,772.2 | 14.34× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,778.5 | 1,976.0 | 14.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,931.3 | 201.2 | 14.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,480.0 | 170.2 | 14.57× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,806.0 | 1,973.5 | 14.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,483.5 | 786.0 | 14.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,022.5 | 1,025.5 | 14.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,403.2 | 4,368.8 | 14.74× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 277,455.6 | 18,810.3 | 14.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,276.5 | 1,035.5 | 14.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,481.0 | 776.0 | 14.80× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,129.6 | 1,558.2 | 14.84× faster |
| roll | 3 elements | 5,679.3 | 380.9 | 14.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,767.0 | 785.5 | 14.98× faster |
| unique: axis=0, return index | 512 × 2 | 206,373.4 | 13,596.7 | 15.18× faster |
| normalize | 3 elements | 1,791.9 | 117.2 | 15.29× faster |
| Output reuse: var | 8 × 3, float64 | 9,428.8 | 616.2 | 15.30× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,097.7 | 4,431.3 | 15.37× faster |
| 3D vector normalization | pre-existing rows | 1,846.2 | 119.7 | 15.42× faster |
| 2D vector normalization | pre-existing rows | 1,822.5 | 115.9 | 15.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,661.0 | 735.0 | 15.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,212.5 | 769.5 | 15.87× faster |
| random.randint | 3 elements | 4,474.2 | 280.3 | 15.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,479.9 | 14,339.1 | 16.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,405.4 | 4,387.3 | 16.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,799.0 | 359.5 | 16.13× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,052.9 | 187.5 | 16.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,433.5 | 750.0 | 16.58× faster |
| unique | 1,024 elements | 9,990.0 | 599.5 | 16.66× faster |
| unique: return counts | 8 elements | 8,746.0 | 520.2 | 16.81× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,584.2 | 3,651.9 | 16.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.0 | 231.0 | 16.87× faster |
| Arguments: unique equal nan | 8 elements | 8,321.8 | 489.6 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,467.5 | 732.5 | 17.02× faster |
| Output reuse: std | 8 × 3, float64 | 10,056.0 | 586.5 | 17.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,325.0 | 718.5 | 17.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,929.5 | 341.0 | 17.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,971.0 | 228.0 | 17.42× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,765.2 | 3,545.6 | 17.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,627.2 | 265.6 | 17.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,746.0 | 325.0 | 17.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,083.9 | 3,613.5 | 17.73× faster |
| nanmin | 3 elements, finite/NaN | 2,387.5 | 132.9 | 17.96× faster |
| nanmax | 3 elements, finite/NaN | 2,385.8 | 132.7 | 17.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,131.0 | 3,547.3 | 18.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,638.0 | 306.5 | 18.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,225.5 | 228.0 | 18.53× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,403.5 | 772.4 | 18.65× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,094.5 | 3,045.4 | 19.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,906.8 | 505.2 | 19.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,276.5 | 1,220.0 | 19.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,584.0 | 531.0 | 19.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,009.0 | 1,203.0 | 20.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,127.5 | 532.0 | 20.92× faster |
| Arguments: var correction | 8 × 3, float64 | 9,792.0 | 463.5 | 21.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,665.0 | 495.0 | 21.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,339.5 | 479.0 | 21.59× faster |
| Array protocol: contains | 3 int64 elements | 1,455.2 | 67.2 | 21.65× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,856.5 | 453.2 | 21.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,057.9 | 820.2 | 22.02× faster |
| Arguments: unique options | 8 elements | 17,305.3 | 775.8 | 22.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,207.0 | 493.0 | 22.73× faster |
| Arguments: std correction | 8 × 3, float64 | 10,158.9 | 436.4 | 23.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,318.1 | 432.7 | 23.85× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,271.0 | 514.0 | 23.87× faster |
| isclose | 3 elements | 13,409.6 | 551.1 | 24.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,593.5 | 509.0 | 24.74× faster |
| unique | 3 elements | 6,858.0 | 275.5 | 24.89× faster |
| in-place mod | 1,024 elements | 9,042.5 | 346.0 | 26.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,036.0 | 534.0 | 26.28× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,151.0 | 2,148.8 | 27.06× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,394.5 | 523.5 | 27.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,443.9 | 2,050.4 | 28.50× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,564.5 | 2,000.0 | 29.78× faster |
| linspace | 3 elements | 7,915.8 | 248.2 | 31.89× faster |
| allclose | 3 elements | 15,449.3 | 351.9 | 43.90× faster |
| std | 3 elements | 9,155.3 | 202.7 | 45.17× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,522.0 | 885.9 | 48.00× faster |
| unique: axis=0, return index | 8 × 2 | 32,843.1 | 679.0 | 48.37× faster |
| var | 3 elements | 8,506.4 | 155.6 | 54.67× faster |
| unique: axis=0, return counts | 8 × 2 | 38,867.2 | 690.7 | 56.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,791.0 | 912.6 | 56.75× faster |
| 3D vector cross product | pre-existing rows | 14,587.9 | 125.0 | 116.70× faster |
| cross | 3 elements | 14,735.7 | 123.3 | 119.51× faster |
| Array protocol: repr | 3 int64 elements | 19,180.2 | 101.1 | 189.72× faster |
| coplanar | 4 points | 20,237.2 | 68.7 | 294.57× faster |
| coplanar | 1,024 points | 1,077,334.3 | 1,697.4 | 634.70× faster |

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
