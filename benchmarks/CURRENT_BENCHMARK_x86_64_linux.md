# nvarray full benchmark (x86_64, linux)

**2026-12-16 05:31 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.99× faster** · Average nvarray vs NumPy: **4.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.5 | 88.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 88.6 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 87.7 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.5 | 50.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 87.3 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.7 | 50.0 | 1.05× slower |
| Array method: tolist **NumPy wins** | 3 elements | 125.1 | 126.6 | 1.01× slower |
| Output reuse: power | 512 × 3, float64 | 25,083.3 | 24,999.5 | 1.00× faster |
| divmod | 1,024 elements | 10,155.9 | 10,006.1 | 1.01× faster |
| Array method: astype | 1,024 elements | 791.5 | 765.1 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,308.0 | 59,794.5 | 1.06× faster |
| add | 1,024 elements | 699.0 | 659.9 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,631.9 | 66,576.7 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,711.8 | 21,351.7 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 223.7 | 208.3 | 1.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,091.9 | 1,016.7 | 1.07× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.1 | 131.1 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,943.8 | 12,895.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,705.5 | 2,490.3 | 1.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,314.5 | 2,087.3 | 1.11× faster |
| floor divide | 1,024 elements | 9,950.7 | 8,899.5 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.1 | 121.5 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 884.5 | 781.5 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,047.9 | 15,931.7 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 141.4 | 124.3 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.4 | 123.1 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.7 | 120.7 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 866.5 | 759.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 287.5 | 250.6 | 1.15× faster |
| Array method: transpose | 3 elements | 241.8 | 210.5 | 1.15× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,292.4 | 1,123.4 | 1.15× faster |
| Array method: transpose | 1,024 elements | 241.4 | 208.4 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.7 | 177.6 | 1.16× faster |
| fmax | 1,024 elements | 747.7 | 637.5 | 1.17× faster |
| subtract | 1,024 elements | 647.9 | 552.3 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 784.3 | 668.5 | 1.17× faster |
| divide | 1,024 elements | 993.9 | 847.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.9 | 149.6 | 1.18× faster |
| fmin | 1,024 elements | 746.8 | 634.7 | 1.18× faster |
| fmin.different | 1,024 elements | 686.7 | 583.5 | 1.18× faster |
| trunc | 3 elements | 373.1 | 316.9 | 1.18× faster |
| isnan | 1,024 elements | 565.8 | 474.8 | 1.19× faster |
| square | 3 elements | 371.4 | 309.5 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.2 | 88.4 | 1.21× faster |
| integer maximum | 1,024 elements, int64 | 731.2 | 593.3 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,577.1 | 1,274.7 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,104.9 | 2,493.9 | 1.24× faster |
| integer minimum | 1,024 elements, int64 | 747.0 | 594.5 | 1.26× faster |
| Output reuse: invert | 512 × 3, int64 | 664.5 | 527.5 | 1.26× faster |
| logical not | 1,024 elements | 1,067.2 | 846.0 | 1.26× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.8 | 315.3 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,012.0 | 801.9 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,508.1 | 9,871.6 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.8 | 1,118.7 | 1.27× faster |
| floor divide | 3 elements | 406.1 | 319.3 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,148.6 | 50,889.1 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,310.8 | 1,023.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,393.3 | 45,372.5 | 1.29× faster |
| square | 1,024 elements | 629.2 | 487.8 | 1.29× faster |
| integer divide | 1,024 elements, int64 | 2,315.7 | 1,787.6 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,499.3 | 9,636.6 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,345.4 | 1,789.7 | 1.31× faster |
| sign | 1,024 elements | 1,172.1 | 894.0 | 1.31× faster |
| Array method: reshape | 3 elements | 206.9 | 157.6 | 1.31× faster |
| true divide | 1,024 elements | 948.5 | 715.9 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 385.1 | 289.9 | 1.33× faster |
| sqrt | 1,024 elements | 1,145.6 | 861.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 382.9 | 287.7 | 1.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,370.2 | 1,780.3 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.7 | 118.1 | 1.34× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 908.5 | 677.0 | 1.34× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 906.5 | 671.0 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 993.5 | 732.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,601.5 | 1,179.0 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.6 | 116.4 | 1.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,453.1 | 1,060.3 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,444.8 | 1,048.1 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,556.5 | 9,098.0 | 1.38× faster |
| isfinite | 1,024 elements | 599.6 | 434.4 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 784.4 | 566.7 | 1.38× faster |
| Array method: all | 1,024 elements | 1,286.6 | 922.2 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 949.0 | 680.0 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 631.7 | 452.4 | 1.40× faster |
| Array method: ravel | 3 elements | 138.6 | 99.1 | 1.40× faster |
| floor | 1,024 elements | 598.7 | 427.3 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.5 | 98.8 | 1.40× faster |
| Output reuse: floor | 512 × 3, float64 | 793.5 | 565.3 | 1.40× faster |
| ceil | 1,024 elements | 606.5 | 431.9 | 1.40× faster |
| hypot | 1,024 elements | 9,058.3 | 6,439.7 | 1.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 796.8 | 562.6 | 1.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,027.5 | 3,549.0 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,239.0 | 872.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,024.0 | 3,523.0 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 705.1 | 494.0 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 527.2 | 367.3 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 522.0 | 362.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,119.5 | 776.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,402.0 | 971.5 | 1.44× faster |
| Output reuse: power | 8 × 3, float64 | 994.9 | 688.4 | 1.45× faster |
| integer negative | 1,024 elements, int64 | 505.1 | 349.1 | 1.45× faster |
| multiply | 1,024 elements | 779.7 | 537.8 | 1.45× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,957.3 | 1,347.4 | 1.45× faster |
| frombuffer.writable | 3 elements | 246.0 | 168.8 | 1.46× faster |
| sqrt out | 512 elements | 775.5 | 527.7 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,333.5 | 901.5 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 250.2 | 169.0 | 1.48× faster |
| integer operator.add | 1,024 elements, int64 | 722.1 | 486.8 | 1.48× faster |
| float64 | scalar 1,024 | 133.9 | 90.2 | 1.48× faster |
| Output reuse: tan | 8 × 3, float64 | 544.0 | 365.7 | 1.49× faster |
| float64 | scalar 3 | 134.3 | 90.2 | 1.49× faster |
| iterable | 1,024 elements | 126.6 | 85.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 685.9 | 458.1 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,319.7 | 3,544.2 | 1.50× faster |
| zeros | 1,024 elements | 286.5 | 188.3 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 541.3 | 354.6 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,073.5 | 3,309.0 | 1.53× faster |
| iterable | 3 elements | 129.2 | 84.2 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 666.4 | 433.8 | 1.54× faster |
| normalize | 1,024 elements | 2,635.8 | 1,714.7 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,353.5 | 877.0 | 1.54× faster |
| less equal | 1,024 elements | 531.3 | 344.1 | 1.54× faster |
| in-place floor divide | 1,024 elements | 2,022.5 | 1,306.0 | 1.55× faster |
| nvarray | 3 elements | 169.9 | 109.6 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,041.0 | 670.5 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 683.6 | 438.4 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.9 | 300.6 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,545.0 | 3,546.5 | 1.56× faster |
| indices | 32 × 32 | 3,199.3 | 2,042.5 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,222.9 | 2,056.8 | 1.57× faster |
| zeros | 3 elements | 169.8 | 108.3 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,461.5 | 3,477.5 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 843.9 | 537.2 | 1.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 778.7 | 495.4 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 471.7 | 299.7 | 1.57× faster |
| empty | 3 elements | 167.8 | 106.3 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.6 | 245.3 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,842.0 | 1,162.5 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,471.0 | 928.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,271.0 | 3,322.5 | 1.59× faster |
| integer operator.subtract | 1,024 elements, int64 | 715.0 | 449.6 | 1.59× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,094.6 | 685.5 | 1.60× faster |
| bitwise xor | 1,024 elements | 628.6 | 393.1 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,248.0 | 779.0 | 1.60× faster |
| flip | 1,024 elements | 414.8 | 258.2 | 1.61× faster |
| isinf | 1,024 elements | 589.0 | 366.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 503.1 | 312.6 | 1.61× faster |
| random.rand | 1,024 elements | 6,189.0 | 3,816.6 | 1.62× faster |
| flip | 3 elements | 419.8 | 258.4 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 805.0 | 1.63× faster |
| log | 1,024 elements | 6,109.8 | 3,744.4 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,545.0 | 946.5 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 500.8 | 306.5 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.0 | 926.5 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,384.0 | 3,293.5 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,442.5 | 879.5 | 1.64× faster |
| where(condition): 1d | 8 elements | 371.3 | 224.4 | 1.65× faster |
| rint | 1,024 elements | 626.2 | 377.5 | 1.66× faster |
| repeat | 1,024 elements | 2,927.4 | 1,760.8 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,122.2 | 1,275.3 | 1.66× faster |
| integer operator.negative | 1,024 elements, int64 | 550.6 | 330.5 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 780.4 | 467.8 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,579.5 | 946.5 | 1.67× faster |
| Array method: copy | 3 elements | 241.6 | 144.6 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,902.5 | 2,933.5 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.0 | 882.0 | 1.67× faster |
| ndim | 1,024 elements | 179.5 | 107.2 | 1.67× faster |
| trunc | 1,024 elements | 628.2 | 375.0 | 1.68× faster |
| add | 3 elements | 370.4 | 221.1 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,442.5 | 1,452.6 | 1.68× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,201.8 | 714.7 | 1.68× faster |
| in-place power | 1,024 elements | 816.0 | 484.5 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,837.8 | 5,229.5 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,344.0 | 795.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,179.0 | 10,145.5 | 1.69× faster |
| not equal | 1,024 elements | 532.5 | 314.4 | 1.69× faster |
| ndim | 3 elements | 180.6 | 106.5 | 1.70× faster |
| less | 1,024 elements | 537.9 | 316.2 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,354.5 | 795.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 935.5 | 548.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,279.5 | 1,916.0 | 1.71× faster |
| multiply | 3 elements | 369.5 | 215.7 | 1.71× faster |
| array | 3 elements | 319.4 | 186.2 | 1.72× faster |
| exp | 1,024 elements | 5,996.8 | 3,489.0 | 1.72× faster |
| greater equal | 1,024 elements | 598.2 | 346.8 | 1.72× faster |
| Arguments: bincount weights | 8 elements | 504.3 | 292.3 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,986.0 | 2,882.5 | 1.73× faster |
| Output reuse: trunc | 512 × 3, float64 | 788.1 | 453.7 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 426.2 | 245.3 | 1.74× faster |
| abs | 1,024 elements | 589.5 | 339.2 | 1.74× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 439.5 | 252.3 | 1.74× faster |
| concatenate | 1,024 elements | 1,056.4 | 603.9 | 1.75× faster |
| empty like | 3 elements | 281.5 | 160.7 | 1.75× faster |
| empty | 1,024 elements | 216.7 | 123.1 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,622.5 | 4,897.9 | 1.76× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,222.0 | 692.5 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 447.4 | 253.2 | 1.77× faster |
| Array method: min | 1,024 elements | 711.1 | 402.3 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,371.0 | 775.0 | 1.77× faster |
| Output reuse: rint | 512 × 3, float64 | 778.6 | 440.1 | 1.77× faster |
| subtract | 3 elements | 368.1 | 207.9 | 1.77× faster |
| bincount | 3 elements | 350.9 | 198.0 | 1.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,754.2 | 2,116.1 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,924.0 | 9,518.5 | 1.78× faster |
| Output reuse: log2 | 8 × 3, float64 | 533.6 | 299.0 | 1.78× faster |
| var | 1,024 elements | 10,808.6 | 6,053.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,084.0 | 5,085.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,297.5 | 1,845.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,988.0 | 12,260.5 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,893.6 | 14,993.5 | 1.79× faster |
| signbit | 1,024 elements | 537.6 | 299.6 | 1.79× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 952.5 | 530.5 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 599.9 | 333.7 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 982.5 | 546.0 | 1.80× faster |
| fromiter | 3 elements | 525.2 | 291.7 | 1.80× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,042.0 | 578.6 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.5 | 785.0 | 1.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 381.8 | 211.4 | 1.81× faster |
| size | 1,024 elements | 218.2 | 120.8 | 1.81× faster |
| Output reuse: add | 512 × 3, float64 | 1,033.7 | 572.1 | 1.81× faster |
| size | 3 elements | 218.6 | 120.7 | 1.81× faster |
| Array method: flatten | 3 elements | 246.8 | 136.2 | 1.81× faster |
| fmax | 3 elements | 429.4 | 236.5 | 1.82× faster |
| Array method: max | 1,024 elements | 724.5 | 398.7 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,314.5 | 12,264.5 | 1.82× faster |
| fabs | 3 elements | 362.1 | 198.9 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 755.8 | 412.8 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,865.5 | 2,110.0 | 1.83× faster |
| greater | 1,024 elements | 591.0 | 322.5 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 509.1 | 277.7 | 1.83× faster |
| sinh | 3 elements | 396.1 | 215.9 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,708.0 | 11,827.0 | 1.84× faster |
| fmin | 3 elements | 431.2 | 234.9 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,143.5 | 4,979.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,452.5 | 790.0 | 1.84× faster |
| nvarray | 1,024 elements | 324.4 | 176.4 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,473.5 | 801.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,658.0 | 11,769.5 | 1.84× faster |
| arcsinh | 3 elements | 402.9 | 218.7 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,037.5 | 563.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,327.5 | 1,804.5 | 1.84× faster |
| integer multiply | 1,024 elements, int64 | 695.1 | 376.4 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 2,812.5 | 1,520.8 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,433.0 | 774.5 | 1.85× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,043.3 | 561.2 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,767.5 | 2,021.5 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,201.5 | 1,179.5 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,290.0 | 691.0 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,472.5 | 9,355.5 | 1.87× faster |
| take | 1,024 elements | 2,284.0 | 1,221.3 | 1.87× faster |
| equal | 1,024 elements | 651.4 | 348.1 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,310.5 | 700.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,758.5 | 1,473.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,288.0 | 11,361.0 | 1.87× faster |
| var | 3 elements | 8,960.0 | 4,777.2 | 1.88× faster |
| squeeze | 1 × 16 × 64 | 286.7 | 152.7 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 696.4 | 370.4 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,245.5 | 662.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,112.0 | 590.5 | 1.88× faster |
| searchsorted | 1,024 elements | 13,622.1 | 7,223.8 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,221.0 | 1,177.5 | 1.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 948.2 | 501.9 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 522.7 | 276.6 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,492.5 | 2,376.5 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,147.5 | 605.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,633.0 | 2,442.5 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,122.0 | 591.5 | 1.90× faster |
| logical xor | 3 elements | 370.3 | 194.8 | 1.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,614.9 | 13,474.4 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,186.5 | 623.5 | 1.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,763.1 | 13,529.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,121.5 | 588.0 | 1.91× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 709.0 | 371.5 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.7 | 295.1 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,436.5 | 1,797.0 | 1.91× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 701.0 | 366.0 | 1.92× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,094.0 | 570.5 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,147.5 | 11,025.5 | 1.92× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,558.0 | 811.5 | 1.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,119.0 | 582.5 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,254.5 | 1,173.0 | 1.92× faster |
| 3D vector addition | pre-existing rows | 399.1 | 207.0 | 1.93× faster |
| Output reuse: radians | 8 × 3, float64 | 397.4 | 205.8 | 1.93× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.5 | 580.5 | 1.93× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,128.5 | 584.0 | 1.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,145.0 | 592.5 | 1.93× faster |
| rint | 3 elements | 362.4 | 187.5 | 1.93× faster |
| 2D vector addition | pre-existing rows | 398.6 | 206.2 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.2 | 206.5 | 1.93× faster |
| logical or | 3 elements | 374.4 | 193.6 | 1.93× faster |
| sin out | 8 elements | 424.9 | 219.6 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.8 | 206.0 | 1.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 930.8 | 480.3 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,599.0 | 825.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,589.5 | 820.0 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.0 | 401.8 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,921.5 | 11,291.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,030.0 | 2,075.5 | 1.94× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,332.5 | 686.0 | 1.94× faster |
| column stack | 1,024 elements | 2,605.9 | 1,341.5 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,473.0 | 758.0 | 1.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,438.2 | 13,592.0 | 1.95× faster |
| integer less | 1,024 elements, int64 | 649.4 | 333.3 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,344.5 | 690.0 | 1.95× faster |
| integer add | 3 elements, int64 | 363.6 | 186.6 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,107.0 | 568.0 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,708.8 | 2,415.8 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,494.5 | 1,791.0 | 1.95× faster |
| log10 | 3 elements | 383.1 | 196.1 | 1.95× faster |
| Output reuse: divide | 8 × 3, float64 | 598.9 | 306.5 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,146.0 | 586.0 | 1.96× faster |
| fmin.different | 3 elements | 390.9 | 199.3 | 1.96× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,018.0 | 519.0 | 1.96× faster |
| integer less equal | 1,024 elements, int64 | 654.4 | 333.6 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,088.5 | 2,083.0 | 1.96× faster |
| Output reuse: greater | 512 × 3, float64 | 791.5 | 403.1 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 659.1 | 335.5 | 1.96× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,195.5 | 608.5 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,675.5 | 2,379.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,526.5 | 2,302.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,908.5 | 1,479.0 | 1.97× faster |
| absolute | 1,024 elements | 589.5 | 299.6 | 1.97× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.3 | 277.1 | 1.97× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 505.4 | 256.6 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,708.5 | 11,017.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,308.5 | 10,813.5 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,723.0 | 4,426.0 | 1.97× faster |
| log1p | 3 elements | 380.2 | 192.9 | 1.97× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.0 | 589.0 | 1.97× faster |
| empty like | 1,024 elements | 314.6 | 159.3 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 652.4 | 330.2 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,237.5 | 10,747.5 | 1.98× faster |
| Array method: copy | 1,024 elements | 402.4 | 203.6 | 1.98× faster |
| expm1 | 3 elements | 379.0 | 191.7 | 1.98× faster |
| Output reuse: greater equal | 512 × 3, float64 | 790.7 | 399.9 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 395.9 | 200.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 396.8 | 200.2 | 1.98× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,352.0 | 682.0 | 1.98× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,001.5 | 1,009.0 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 657.4 | 330.9 | 1.99× faster |
| where | 1,024 elements | 1,714.0 | 862.2 | 1.99× faster |
| arctan2 | 3 elements | 403.3 | 202.8 | 1.99× faster |
| random.uniform | 1,024 elements | 7,808.3 | 3,923.1 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,032.5 | 1,522.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.5 | 1,630.5 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,213.5 | 1,611.5 | 1.99× faster |
| deg2rad | 3 elements | 326.7 | 163.8 | 1.99× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,655.5 | 5,843.1 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,058.5 | 2,032.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,786.5 | 1,394.5 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,582.0 | 10,797.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,386.4 | 693.4 | 2.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,941.7 | 1,971.4 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 532.7 | 266.3 | 2.00× faster |
| radians | 3 elements | 327.3 | 163.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,244.5 | 1,620.5 | 2.00× faster |
| true divide | 3 elements | 357.5 | 178.4 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 697.5 | 348.0 | 2.00× faster |
| log | 3 elements | 377.1 | 187.6 | 2.01× faster |
| integer multiply | 3 elements, int64 | 364.3 | 180.9 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,025.5 | 4,480.0 | 2.01× faster |
| exp | 3 elements | 373.6 | 185.4 | 2.02× faster |
| arcsin | 3 elements | 374.4 | 185.7 | 2.02× faster |
| log2 | 3 elements | 380.7 | 188.7 | 2.02× faster |
| arctan | 3 elements | 375.1 | 185.8 | 2.02× faster |
| equal | 3 elements | 401.5 | 198.6 | 2.02× faster |
| operator.divmod | 3 elements | 962.3 | 475.8 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,257.0 | 1,605.5 | 2.03× faster |
| bitwise not | 1,024 elements | 542.6 | 267.3 | 2.03× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 582.5 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,195.0 | 1,573.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,662.5 | 10,145.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,959.0 | 1,452.0 | 2.04× faster |
| Output reuse: vecdot | 8 × 3, float64 | 865.5 | 424.3 | 2.04× faster |
| Output reuse: add | 8 × 3, float64 | 608.9 | 298.2 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,961.0 | 1,939.5 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,466.0 | 1,696.5 | 2.04× faster |
| integer mod | 3 elements, int64 | 385.0 | 188.4 | 2.04× faster |
| cumprod | 1,024 elements | 5,210.0 | 2,545.1 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 592.5 | 2.05× faster |
| integer remainder | 3 elements, int64 | 385.1 | 188.1 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,748.5 | 853.5 | 2.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,477.4 | 6,082.1 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,786.0 | 1,358.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,918.5 | 10,674.0 | 2.05× faster |
| interp.periodic | 1,024 elements | 37,856.7 | 18,427.3 | 2.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,331.3 | 1,133.4 | 2.06× faster |
| Array method: flatten | 1,024 elements | 419.5 | 203.7 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,895.5 | 3,346.0 | 2.06× faster |
| integer operator.greater | 1,024 elements, int64 | 676.5 | 327.4 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.5 | 590.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,513.0 | 2,181.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,253.5 | 1,570.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,975.0 | 1,435.0 | 2.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 608.1 | 293.1 | 2.07× faster |
| integer divmod | 3 elements, int64 | 941.1 | 453.4 | 2.08× faster |
| integer operator.less | 1,024 elements, int64 | 682.1 | 328.3 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,179.0 | 567.0 | 2.08× faster |
| signbit | 3 elements | 364.4 | 175.1 | 2.08× faster |
| Output reuse: multiply | 8 × 3, float64 | 606.4 | 291.3 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,704.5 | 3,700.5 | 2.08× faster |
| Output reuse: log10 | 8 × 3, float64 | 591.7 | 284.1 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 634.5 | 304.5 | 2.08× faster |
| invert | 1,024 elements | 555.2 | 266.3 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,116.0 | 1,494.5 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,741.5 | 3,711.0 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.0 | 583.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,976.0 | 1,425.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,571.5 | 1,710.5 | 2.09× faster |
| Array method: astype | 3 elements | 309.5 | 148.2 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,738.5 | 1,788.5 | 2.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 683.6 | 327.0 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 803.7 | 384.3 | 2.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 683.3 | 326.6 | 2.09× faster |
| bitwise invert | 1,024 elements | 561.0 | 268.1 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,378.3 | 657.8 | 2.10× faster |
| negative | 1,024 elements | 634.7 | 302.7 | 2.10× faster |
| integer subtract | 3 elements, int64 | 362.4 | 172.8 | 2.10× faster |
| degrees | 3 elements | 328.4 | 156.4 | 2.10× faster |
| copy | 3 elements | 429.2 | 204.4 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,173.0 | 557.5 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,318.5 | 10,123.0 | 2.11× faster |
| integer add | 1,024 elements, int64 | 693.7 | 329.3 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,336.5 | 8,698.5 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,245.0 | 590.0 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 658.5 | 312.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,533.5 | 2,143.5 | 2.11× faster |
| right shift | 3 elements | 363.2 | 171.7 | 2.12× faster |
| rad2deg | 3 elements | 327.5 | 154.6 | 2.12× faster |
| frombuffer | 3 elements | 249.6 | 117.8 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,275.0 | 1,545.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 580.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,787.5 | 842.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,302.0 | 1,554.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,159.0 | 1,487.0 | 2.12× faster |
| bitwise and | 1,024 elements | 626.9 | 294.5 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,248.5 | 8,565.0 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 576.4 | 270.5 | 2.13× faster |
| integer pow | 3 elements, int64 | 365.6 | 171.5 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.0 | 575.5 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,357.5 | 636.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,806.0 | 2,251.5 | 2.13× faster |
| frombuffer | 1,024 elements | 251.9 | 117.9 | 2.14× faster |
| integer power | 3 elements, int64 | 365.7 | 171.1 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,313.0 | 1,549.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,459.0 | 2,083.5 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,776.5 | 1,297.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,222.0 | 8,042.5 | 2.14× faster |
| left shift | 3 elements | 369.4 | 172.3 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 731.0 | 340.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,150.0 | 1,929.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.5 | 1,562.0 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,709.0 | 1,258.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,776.0 | 3,145.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 386.3 | 179.2 | 2.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,306.5 | 606.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,208.0 | 560.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,502.0 | 2,086.0 | 2.16× faster |
| isnan | 3 elements | 376.9 | 174.5 | 2.16× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,091.0 | 23,137.5 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,112.0 | 1,898.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,739.5 | 8,647.0 | 2.17× faster |
| isfinite | 3 elements | 380.1 | 175.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,741.0 | 2,180.5 | 2.17× faster |
| Arguments: interp period | 512 elements | 16,243.0 | 7,470.2 | 2.17× faster |
| power | 1,024 elements | 17,077.2 | 7,850.9 | 2.18× faster |
| pow | 1,024 elements | 17,088.2 | 7,850.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 742.0 | 340.5 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,450.0 | 664.8 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,623.0 | 2,118.5 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,202.0 | 1,924.5 | 2.18× faster |
| isinf | 3 elements | 378.4 | 173.3 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,380.0 | 2,454.0 | 2.19× faster |
| arcsinh | 1,024 elements | 16,985.1 | 7,747.2 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 635.0 | 289.5 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,222.0 | 557.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,752.0 | 1,710.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 873.0 | 397.5 | 2.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 408.5 | 186.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,649.0 | 1,657.0 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,832.0 | 3,101.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,201.5 | 545.0 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,192.0 | 540.5 | 2.21× faster |
| hypot | 3 elements | 382.3 | 173.3 | 2.21× faster |
| ceil | 3 elements | 339.6 | 153.9 | 2.21× faster |
| floor | 3 elements | 339.0 | 153.5 | 2.21× faster |
| bitwise xor | 3 elements | 364.2 | 164.9 | 2.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 792.1 | 358.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,564.0 | 8,400.5 | 2.21× faster |
| Output reuse: not equal | 512 × 3, float64 | 789.6 | 356.8 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,454.5 | 8,333.5 | 2.21× faster |
| Output reuse: less | 512 × 3, float64 | 791.9 | 357.4 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 568.4 | 256.2 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,226.0 | 552.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 822.0 | 370.0 | 2.22× faster |
| integer abs | 1,024 elements, int64 | 595.1 | 267.7 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,204.5 | 1,441.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,666.0 | 1,198.0 | 2.23× faster |
| Output reuse: equal | 512 × 3, float64 | 795.4 | 357.4 | 2.23× faster |
| integer not equal | 1,024 elements, int64 | 604.6 | 271.4 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,872.0 | 2,182.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 869.0 | 389.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,424.0 | 22,548.0 | 2.24× faster |
| integer absolute | 1,024 elements, int64 | 596.9 | 266.9 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 817.2 | 365.3 | 2.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,211.9 | 2,327.8 | 2.24× faster |
| bitwise and | 3 elements | 364.0 | 162.3 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,025.0 | 457.0 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,324.5 | 5,493.5 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,285.5 | 1,463.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,821.5 | 2,146.5 | 2.25× faster |
| bitwise or | 3 elements | 364.3 | 162.1 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,471.5 | 1,988.5 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,416.5 | 10,847.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,891.0 | 11,497.0 | 2.25× faster |
| argmax | 1,024 elements | 1,150.8 | 510.5 | 2.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,139.6 | 1,391.2 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 420.0 | 186.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,185.5 | 525.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,950.0 | 11,491.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,794.0 | 2,121.5 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 420.0 | 185.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,872.0 | 7,885.0 | 2.27× faster |
| tan | 3 elements | 342.0 | 150.6 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,835.5 | 1,688.5 | 2.27× faster |
| sqrt out | 8 elements | 370.0 | 162.8 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 416.0 | 183.0 | 2.27× faster |
| integer operator.equal | 1,024 elements, int64 | 608.6 | 267.4 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 407.1 | 178.8 | 2.28× faster |
| integer operator.multiply | 3 elements, int64 | 394.0 | 173.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,838.5 | 2,121.5 | 2.28× faster |
| cos | 3 elements | 343.0 | 150.3 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,365.5 | 1,912.0 | 2.28× faster |
| sin | 3 elements | 342.2 | 149.4 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,417.0 | 11,093.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,107.5 | 7,900.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,047.5 | 457.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,856.5 | 1,245.5 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,765.0 | 1,205.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 837.5 | 365.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 377.1 | 164.3 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.0 | 473.5 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,699.5 | 7,709.0 | 2.30× faster |
| unique: return counts | 512 elements | 12,300.9 | 5,357.1 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 566.0 | 2.30× faster |
| Arguments: take clip | 512 × 3, float64 | 2,568.4 | 1,116.8 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 395.7 | 172.0 | 2.30× faster |
| concatenate | 3 elements | 606.4 | 263.5 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,861.0 | 808.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,423.5 | 617.0 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 415.5 | 180.0 | 2.31× faster |
| operator.xor | 1,024 elements | 678.9 | 294.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,789.5 | 773.5 | 2.31× faster |
| transpose | 16 × 64 | 362.4 | 156.6 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 429.5 | 185.5 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,091.5 | 1,764.5 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 386.1 | 166.4 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,211.5 | 522.0 | 2.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,576.5 | 679.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,608.0 | 2,413.0 | 2.32× faster |
| logical and | 3 elements | 373.8 | 160.8 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 884.5 | 380.0 | 2.33× faster |
| Array protocol: pickle | 3 int64 elements | 4,172.9 | 1,792.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,026.0 | 440.5 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,974.5 | 1,705.5 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 398.0 | 170.7 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,721.5 | 1,165.5 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,234.5 | 528.5 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,222.5 | 523.0 | 2.34× faster |
| greater equal | 3 elements | 388.3 | 166.1 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 853.0 | 364.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,449.4 | 11,302.0 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,226.0 | 523.0 | 2.34× faster |
| arccos | 3 elements | 337.5 | 143.9 | 2.35× faster |
| all | 1,024 elements | 2,048.5 | 873.4 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 583.7 | 248.7 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 385.4 | 164.1 | 2.35× faster |
| diff | 1,024 elements | 2,303.7 | 980.4 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,056.5 | 7,683.5 | 2.35× faster |
| copysign | 3 elements | 397.0 | 168.8 | 2.35× faster |
| copy | 1,024 elements | 681.8 | 289.8 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,085.5 | 1,736.0 | 2.35× faster |
| bitwise or | 1,024 elements | 660.7 | 280.7 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,864.0 | 7,163.0 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,024.5 | 435.0 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,775.0 | 1,177.5 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,331.0 | 564.5 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,355.0 | 574.0 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,155.0 | 489.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,753.5 | 2,011.0 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,262.5 | 534.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.0 | 533.0 | 2.37× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 694.3 | 293.4 | 2.37× faster |
| integer operator.subtract | 3 elements, int64 | 392.4 | 165.7 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,867.0 | 1,210.5 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,215.8 | 933.8 | 2.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 995.0 | 419.0 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,035.5 | 435.5 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.5 | 436.5 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,874.5 | 1,628.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.5 | 2,034.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,162.0 | 8,047.0 | 2.38× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 683.9 | 287.2 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,907.5 | 10,452.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 842.0 | 353.0 | 2.39× faster |
| reshape | 1,024 elements | 664.6 | 278.6 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,189.0 | 498.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,988.0 | 832.5 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,441.0 | 603.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,046.0 | 3,365.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,005.5 | 420.5 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.0 | 541.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,371.0 | 8,091.0 | 2.39× faster |
| operator.floordiv | 3 elements | 413.3 | 172.6 | 2.39× faster |
| power | 3 elements | 411.4 | 171.8 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,851.0 | 1,189.5 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,242.0 | 517.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 728.5 | 303.5 | 2.40× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,088.8 | 869.7 | 2.40× faster |
| pow | 3 elements | 412.7 | 171.8 | 2.40× faster |
| operator.right shift | 3 elements | 392.6 | 163.4 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,774.0 | 1,569.5 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 906.7 | 376.8 | 2.41× faster |
| atleast 1d | 3 elements | 245.0 | 101.8 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 618.1 | 256.7 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 353.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,919.5 | 9,932.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,156.5 | 1,725.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 857.0 | 355.5 | 2.41× faster |
| atleast 1d | 1,024 elements | 245.7 | 101.9 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 928.5 | 385.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,021.0 | 837.5 | 2.41× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,334.5 | 553.0 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,893.5 | 2,027.5 | 2.41× faster |
| unravel index | 3 elements | 769.3 | 318.7 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,810.0 | 7,373.5 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.0 | 586.0 | 2.42× faster |
| logical not | 3 elements | 336.5 | 139.0 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 402.3 | 166.1 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,922.0 | 2,031.5 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,189.0 | 10,396.0 | 2.42× faster |
| atleast 2d | 3 elements | 467.4 | 192.9 | 2.42× faster |
| integer less equal | 3 elements, int64 | 367.0 | 151.4 | 2.42× faster |
| integer positive | 3 elements, int64 | 328.5 | 135.5 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,641.5 | 7,673.5 | 2.43× faster |
| squared distance | 1,024 elements | 1,612.8 | 663.7 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,787.5 | 9,374.0 | 2.43× faster |
| bitwise invert | 3 elements | 333.5 | 137.1 | 2.43× faster |
| integer operator.power | 3 elements, int64 | 386.3 | 158.8 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,860.0 | 1,586.5 | 2.43× faster |
| invert | 3 elements | 333.9 | 137.2 | 2.43× faster |
| integer not equal | 3 elements, int64 | 366.7 | 150.6 | 2.43× faster |
| bitwise not | 3 elements | 333.7 | 137.0 | 2.44× faster |
| integer equal | 3 elements, int64 | 367.1 | 150.7 | 2.44× faster |
| transpose | 1 × 3 | 364.5 | 149.6 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.0 | 528.5 | 2.44× faster |
| atleast 2d | 1,024 elements | 472.4 | 193.4 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,980.0 | 1,219.5 | 2.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,047.0 | 428.0 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 660.5 | 270.0 | 2.45× faster |
| integer negative | 3 elements, int64 | 334.5 | 136.7 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.5 | 421.5 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 381.7 | 155.5 | 2.45× faster |
| integer less | 3 elements, int64 | 369.5 | 150.5 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,304.5 | 531.0 | 2.46× faster |
| integer greater | 3 elements, int64 | 368.6 | 150.0 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 377.8 | 153.5 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,022.0 | 415.0 | 2.46× faster |
| integer greater equal | 3 elements, int64 | 368.3 | 149.5 | 2.46× faster |
| integer operator.not equal | 1,024 elements, int64 | 659.5 | 267.6 | 2.46× faster |
| less equal | 3 elements | 377.8 | 153.2 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 384.0 | 155.7 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,299.5 | 526.5 | 2.47× faster |
| logical and | 1,024 elements | 1,591.9 | 644.0 | 2.47× faster |
| operator.left shift | 3 elements | 397.9 | 160.9 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,646.5 | 7,540.0 | 2.47× faster |
| arcsin | 1,024 elements | 6,214.1 | 2,512.6 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,780.5 | 719.5 | 2.47× faster |
| not equal | 3 elements | 376.9 | 152.3 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.1 | 155.6 | 2.47× faster |
| greater | 3 elements | 417.3 | 168.5 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,044.0 | 421.5 | 2.48× faster |
| sign | 3 elements | 341.9 | 138.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,340.0 | 3,365.5 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,737.5 | 1,508.0 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,376.0 | 555.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,963.0 | 7,243.5 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,283.5 | 517.0 | 2.48× faster |
| isscalar | 3 elements | 671.9 | 270.4 | 2.48× faster |
| isscalar | 1,024 elements | 672.5 | 270.6 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,295.0 | 521.0 | 2.49× faster |
| vstack | 1,024 elements | 2,342.3 | 942.0 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,846.8 | 742.6 | 2.49× faster |
| positive | 3 elements | 335.0 | 134.6 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.0 | 476.5 | 2.49× faster |
| random.randint | 1,024 elements | 11,402.0 | 4,573.8 | 2.49× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,140.5 | 457.5 | 2.49× faster |
| log1p | 1,024 elements | 8,367.3 | 3,355.5 | 2.49× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.3 | 150.5 | 2.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,780.2 | 1,515.4 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,808.0 | 1,526.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,381.0 | 9,369.5 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,028.5 | 10,026.0 | 2.50× faster |
| integer minimum | 3 elements, int64 | 375.9 | 150.5 | 2.50× faster |
| result type | 3 elements | 183.6 | 73.5 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,420.7 | 968.9 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,148.0 | 1,260.0 | 2.50× faster |
| integer abs | 3 elements, int64 | 330.6 | 132.3 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 823.9 | 329.6 | 2.50× faster |
| result type | 1,024 elements | 183.6 | 73.4 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.5 | 466.5 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,992.0 | 6,788.5 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,888.5 | 9,941.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,172.5 | 1,666.0 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.6 | 157.1 | 2.51× faster |
| integer absolute | 3 elements, int64 | 331.5 | 132.3 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 510.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,558.5 | 9,800.0 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,922.0 | 6,750.5 | 2.51× faster |
| arctan | 1,024 elements | 6,296.2 | 2,511.3 | 2.51× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,325.5 | 2,123.0 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,131.5 | 451.0 | 2.51× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,450.0 | 577.6 | 2.51× faster |
| less | 3 elements | 379.7 | 151.1 | 2.51× faster |
| in-place right shift | 1,024 elements | 1,329.5 | 529.0 | 2.51× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,254.0 | 2,087.5 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,258.5 | 499.5 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,316.5 | 522.5 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,152.7 | 457.0 | 2.52× faster |
| nonzero | 3 elements | 536.0 | 212.5 | 2.52× faster |
| operator.xor | 3 elements | 395.1 | 156.6 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,026.5 | 406.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,062.5 | 1,212.5 | 2.53× faster |
| integer maximum | 3 elements, int64 | 375.6 | 148.6 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,038.0 | 410.5 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 377.1 | 149.1 | 2.53× faster |
| divide | 3 elements | 459.6 | 181.3 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 416.5 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.5 | 464.0 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,041.0 | 410.5 | 2.54× faster |
| diagonal | 32 × 32 | 616.1 | 242.9 | 2.54× faster |
| right shift | 1,024 elements | 734.3 | 289.5 | 2.54× faster |
| minimum | 3 elements | 381.1 | 150.2 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.8 | 155.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,297.0 | 2,085.5 | 2.54× faster |
| maximum | 3 elements | 380.9 | 149.9 | 2.54× faster |
| interp.unordered | 3 elements | 797.3 | 313.6 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,329.0 | 1,701.5 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,318.5 | 518.0 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,153.5 | 453.0 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,236.5 | 485.5 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.3 | 148.9 | 2.55× faster |
| copysign | 1,024 elements | 1,276.8 | 500.8 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 660.5 | 259.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,383.5 | 1,326.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,379.0 | 2,106.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,197.5 | 1,250.5 | 2.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,703.5 | 6,529.5 | 2.56× faster |
| log2 | 1,024 elements | 7,400.7 | 2,891.3 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,165.0 | 2,017.0 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.0 | 409.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,337.0 | 521.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,131.0 | 1,220.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,136.5 | 442.0 | 2.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,140.0 | 8,219.5 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,322.0 | 1,679.5 | 2.57× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,062.0 | 800.5 | 2.58× faster |
| Output reuse: isfinite | 8 × 3, float64 | 393.9 | 152.9 | 2.58× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 641.5 | 249.0 | 2.58× faster |
| logical xor | 1,024 elements | 1,588.5 | 615.9 | 2.58× faster |
| Output reuse: positive | 8 × 3, float64 | 386.1 | 149.6 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.0 | 458.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,143.5 | 442.0 | 2.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,905.1 | 3,440.7 | 2.59× faster |
| round.decimals | 3 elements | 2,344.3 | 905.1 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,285.0 | 1,268.0 | 2.59× faster |
| frombuffer.offset | 1,024 elements | 479.6 | 184.7 | 2.60× faster |
| shape | 3 elements | 221.3 | 85.2 | 2.60× faster |
| Output reuse: abs | 8 × 3, float64 | 387.6 | 149.2 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,007.0 | 6,927.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,399.0 | 1,691.0 | 2.60× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.3 | 150.8 | 2.60× faster |
| interp | 3 elements | 794.5 | 305.4 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 777.6 | 298.6 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.5 | 451.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,426.5 | 2,083.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,205.5 | 8,907.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 912.5 | 350.0 | 2.61× faster |
| Output reuse: negative | 8 × 3, float64 | 388.5 | 148.8 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,990.0 | 1,527.5 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,418.0 | 2,073.5 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,294.0 | 495.0 | 2.61× faster |
| matmul | 1,024 elements | 872.3 | 333.5 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,189.0 | 454.5 | 2.62× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,346.5 | 514.0 | 2.62× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,356.5 | 516.5 | 2.63× faster |
| mod | 3 elements | 389.2 | 148.1 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,188.0 | 452.0 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,040.5 | 6,480.0 | 2.63× faster |
| around.decimals | 3 elements | 2,377.0 | 903.6 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.5 | 443.0 | 2.63× faster |
| remainder | 3 elements | 390.1 | 148.1 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,025.0 | 389.0 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.5 | 462.5 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,298.5 | 9,590.5 | 2.64× faster |
| shape | 1,024 elements | 220.9 | 83.7 | 2.64× faster |
| reshape | 3 elements | 675.2 | 255.6 | 2.64× faster |
| arange | 3 elements | 354.3 | 134.1 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,370.0 | 518.5 | 2.64× faster |
| maximum | 1,024 elements | 695.5 | 262.7 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.3 | 150.8 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,562.0 | 8,892.5 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,233.5 | 465.5 | 2.65× faster |
| frombuffer.offset | 3 elements | 488.7 | 184.2 | 2.65× faster |
| sqrt | 3 elements | 328.0 | 123.6 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,805.0 | 1,432.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,234.0 | 463.5 | 2.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 690.0 | 259.0 | 2.66× faster |
| squeeze | 1 × 3 | 284.2 | 106.6 | 2.67× faster |
| diagonal | 1 × 3 | 646.2 | 242.2 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.0 | 407.5 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,828.0 | 7,023.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,899.5 | 708.4 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,807.3 | 4,027.9 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,247.0 | 464.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,864.5 | 8,493.0 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 393.5 | 146.0 | 2.70× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,241.8 | 3,427.3 | 2.70× faster |
| divmod | 3 elements | 1,055.8 | 391.5 | 2.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,955.5 | 9,249.0 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,268.5 | 470.0 | 2.70× faster |
| arccos | 1,024 elements | 6,328.0 | 2,343.6 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,554.0 | 1,683.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,278.0 | 1,211.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,884.5 | 1,435.0 | 2.71× faster |
| minimum | 1,024 elements | 716.0 | 263.9 | 2.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.5 | 147.6 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,350.0 | 497.5 | 2.71× faster |
| integer operator.less equal | 3 elements, int64 | 394.1 | 145.1 | 2.72× faster |
| integer operator.less | 3 elements, int64 | 393.7 | 144.9 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,107.0 | 7,031.5 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 394.1 | 145.0 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 353.5 | 130.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,376.0 | 2,344.5 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,063.0 | 1,125.0 | 2.72× faster |
| integer operator.positive | 3 elements, int64 | 350.7 | 128.8 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,373.5 | 1,600.5 | 2.73× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,034.8 | 744.4 | 2.73× faster |
| integer operator.greater equal | 3 elements, int64 | 395.3 | 144.5 | 2.74× faster |
| integer operator.negative | 3 elements, int64 | 357.1 | 130.4 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.5 | 444.5 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 1,414.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,341.5 | 2,314.5 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,140.9 | 416.4 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 394.4 | 143.9 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,911.5 | 4,709.5 | 2.74× faster |
| abs | 3 elements | 343.0 | 125.1 | 2.74× faster |
| absolute | 3 elements | 343.2 | 125.1 | 2.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,435.7 | 4,531.4 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,636.0 | 2,053.5 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,289.5 | 1,562.5 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,360.0 | 1,588.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,253.5 | 456.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,397.0 | 1,237.0 | 2.75× faster |
| in-place floor divide | 3 elements | 917.5 | 334.0 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 394.5 | 143.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,248.5 | 1,181.0 | 2.75× faster |
| 2D vector unary plus | pre-existing rows | 354.3 | 128.8 | 2.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,786.5 | 6,829.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,451.0 | 2,345.0 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 344.9 | 125.3 | 2.75× faster |
| 3D vector unary plus | pre-existing rows | 354.6 | 128.7 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,257.0 | 456.0 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.5 | 455.0 | 2.76× faster |
| dot | 1,024 elements | 641.3 | 232.5 | 2.76× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,852.6 | 4,659.6 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,275.5 | 1,549.0 | 2.76× faster |
| count nonzero | 3 elements | 271.8 | 98.4 | 2.76× faster |
| vstack | 3 elements | 1,762.9 | 638.1 | 2.76× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,443.0 | 522.0 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,353.5 | 489.5 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,185.4 | 1,151.4 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,398.0 | 505.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,480.5 | 1,255.5 | 2.77× faster |
| operator.right shift | 1,024 elements | 762.0 | 274.8 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,610.5 | 1,302.0 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 347.0 | 125.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,340.0 | 1,563.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,059.5 | 4,699.0 | 2.78× faster |
| negative | 3 elements | 344.1 | 123.8 | 2.78× faster |
| integer divide | 3 elements, int64 | 805.2 | 289.4 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,371.5 | 1,569.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,343.0 | 1,558.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,407.5 | 2,297.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,303.5 | 467.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 927.0 | 332.0 | 2.79× faster |
| linspace: dtype=float64 | 512 samples | 5,532.1 | 1,979.2 | 2.80× faster |
| integer true divide | 3 elements, int64 | 808.8 | 289.3 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,371.5 | 1,563.5 | 2.80× faster |
| linspace: dtype=bool | 512 samples | 6,153.0 | 2,197.6 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,370.0 | 2,274.5 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,772.5 | 1,347.0 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,096.5 | 6,815.0 | 2.80× faster |
| arange | 1,024 elements | 674.2 | 240.6 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.5 | 1,633.5 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,473.5 | 2,307.5 | 2.81× faster |
| sort | 3 elements, non-monotonic | 801.3 | 285.4 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,929.5 | 1,399.5 | 2.81× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,520.0 | 5,519.5 | 2.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,159.4 | 1,123.3 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,399.5 | 497.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,461.5 | 8,340.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,651.0 | 2,007.5 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,486.5 | 1,592.5 | 2.82× faster |
| linspace: dtype=int64 | 512 samples | 6,983.3 | 2,477.9 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,401.5 | 1,560.5 | 2.82× faster |
| integer operator.absolute | 3 elements, int64 | 351.0 | 124.4 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.0 | 1,620.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,565.5 | 1,263.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,293.5 | 1,520.5 | 2.82× faster |
| random.rand | 3 elements | 499.1 | 176.7 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,626.5 | 1,283.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,864.0 | 5,254.5 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,217.5 | 1,488.5 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,452.0 | 5,444.5 | 2.84× faster |
| integer positive | 1,024 elements, int64 | 578.1 | 203.6 | 2.84× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,903.0 | 1,374.5 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,535.9 | 3,355.7 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,708.5 | 1,304.0 | 2.84× faster |
| column stack | 3 elements | 1,644.6 | 577.2 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,641.0 | 1,277.5 | 2.85× faster |
| fliplr | 1,024 elements | 348.8 | 122.2 | 2.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,969.5 | 690.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,418.5 | 1,547.5 | 2.86× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,821.5 | 5,190.5 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,449.5 | 1,558.0 | 2.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,205.6 | 771.5 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,386.5 | 484.5 | 2.86× faster |
| vecdot | 1,024 elements | 774.2 | 270.2 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,649.5 | 1,273.5 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.0 | 444.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,540.0 | 1,925.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,849.5 | 1,684.0 | 2.88× faster |
| Output reuse: sign | 512 × 3, float64 | 1,732.5 | 601.5 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,179.5 | 2,836.5 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,353.0 | 469.0 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 678.0 | 235.0 | 2.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 581.3 | 201.3 | 2.89× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,211.9 | 3,188.6 | 2.89× faster |
| array equal | 1,024 elements | 1,657.1 | 573.1 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.5 | 442.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,914.5 | 1,352.5 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,770.2 | 610.7 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,354.0 | 467.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,997.5 | 2,757.5 | 2.90× faster |
| fliplr | 3 elements | 352.7 | 121.6 | 2.90× faster |
| left shift | 1,024 elements | 677.8 | 233.5 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,697.5 | 1,273.0 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,662.0 | 1,603.5 | 2.91× faster |
| squared length | 1,024 elements | 664.8 | 228.5 | 2.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,624.5 | 1,932.5 | 2.91× faster |
| diag | 3 elements | 1,028.0 | 352.8 | 2.91× faster |
| round.decimals | 1,024 elements | 3,685.5 | 1,264.7 | 2.91× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 758.0 | 260.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,686.5 | 1,262.5 | 2.92× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,124.9 | 727.1 | 2.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,520.5 | 1,203.0 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,637.5 | 1,926.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,071.5 | 1,732.0 | 2.93× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,939.0 | 661.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,415.0 | 483.0 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,055.8 | 360.2 | 2.93× faster |
| inner | 1,024 elements | 844.5 | 288.0 | 2.93× faster |
| array equiv | 3 elements | 1,483.4 | 505.8 | 2.93× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 624.5 | 212.9 | 2.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,027.0 | 1,372.5 | 2.93× faster |
| operator.matmul | 1,024 elements | 872.0 | 297.0 | 2.94× faster |
| integer operator.true divide | 3 elements, int64 | 830.0 | 282.4 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,774.0 | 6,046.5 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,341.5 | 455.5 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,037.0 | 6,121.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,669.0 | 1,582.5 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,203.5 | 1,085.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,949.0 | 1,336.0 | 2.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,486.0 | 839.8 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,505.0 | 1,521.0 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,503.5 | 1,520.0 | 2.96× faster |
| Output reuse: fmin | 8 × 3, float64 | 622.3 | 209.8 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,830.0 | 1,289.5 | 2.97× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,874.0 | 4,997.5 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,401.0 | 1,478.5 | 2.98× faster |
| broadcast arrays | 3 elements | 1,050.9 | 352.7 | 2.98× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,442.3 | 819.5 | 2.98× faster |
| Output reuse: fmax | 8 × 3, float64 | 619.3 | 207.3 | 2.99× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 624.6 | 209.0 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,054.1 | 352.7 | 2.99× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.0 | 1,800.0 | 2.99× faster |
| expm1 | 1,024 elements | 7,490.5 | 2,505.3 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 747.5 | 250.0 | 2.99× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,478.3 | 494.3 | 2.99× faster |
| isneginf | 1,024 elements | 1,736.2 | 579.5 | 3.00× faster |
| integer operator.positive | 1,024 elements, int64 | 590.9 | 196.9 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,383.5 | 461.0 | 3.00× faster |
| around.decimals | 1,024 elements | 3,764.7 | 1,253.9 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,186.9 | 726.2 | 3.01× faster |
| in-place power | 3 elements | 425.0 | 141.0 | 3.01× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,254.4 | 415.8 | 3.02× faster |
| argmin | 1,024 elements | 1,117.2 | 370.2 | 3.02× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.5 | 231.0 | 3.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,937.0 | 1,627.0 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,831.5 | 1,262.0 | 3.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,007.7 | 331.4 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,447.0 | 1,783.5 | 3.05× faster |
| bool | scalar 1,024 | 255.3 | 83.3 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,941.5 | 1,283.0 | 3.07× faster |
| Arguments: take clip | 8 × 3, float64 | 1,004.8 | 327.0 | 3.07× faster |
| bool | scalar 3 | 255.4 | 83.1 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,647.1 | 4,437.5 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,724.5 | 1,207.5 | 3.08× faster |
| 3D vector negation | pre-existing rows | 363.7 | 117.9 | 3.08× faster |
| Arguments: index range | 512 × 3, float64 | 26,904.6 | 8,712.3 | 3.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,602.5 | 6,347.5 | 3.09× faster |
| stack | 1,024 elements | 2,697.7 | 872.4 | 3.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,055.0 | 2,603.5 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,523.5 | 1,136.5 | 3.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,459.0 | 470.5 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,646.0 | 6,978.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,044.0 | 1,626.0 | 3.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,772.9 | 570.8 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,374.5 | 442.5 | 3.11× faster |
| Arguments: unique equal nan | 512 elements | 10,719.3 | 3,448.9 | 3.11× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,432.5 | 460.0 | 3.11× faster |
| diag | 32 elements | 1,392.0 | 446.8 | 3.12× faster |
| Array method: sum | 1,024 elements | 769.5 | 246.7 | 3.12× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,990.6 | 2,239.5 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,865.9 | 596.9 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,433.5 | 1,737.5 | 3.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,651.5 | 1,167.0 | 3.13× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,375.9 | 439.7 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,374.0 | 439.0 | 3.13× faster |
| operator.left shift | 1,024 elements | 710.2 | 226.9 | 3.13× faster |
| Array method: prod | 3 elements | 649.1 | 207.3 | 3.13× faster |
| eye | 2 × 2 | 1,056.8 | 337.1 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,998.0 | 1,275.0 | 3.14× faster |
| distance | 1,024 elements | 2,210.0 | 703.7 | 3.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,368.5 | 435.5 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,357.5 | 5,840.5 | 3.14× faster |
| Arguments: searchsorted right | 512 elements | 958.7 | 304.9 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,419.0 | 451.0 | 3.15× faster |
| linspace: retstep=True | 512 samples | 5,350.5 | 1,695.6 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.0 | 1,198.0 | 3.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,427.5 | 6,787.0 | 3.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 674.4 | 213.2 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,984.5 | 1,258.5 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 371.0 | 117.1 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,822.5 | 1,206.5 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 598.6 | 188.6 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,313.0 | 5,768.0 | 3.17× faster |
| flatnonzero | 3 elements | 943.1 | 296.6 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,948.5 | 1,241.5 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,915.5 | 1,231.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,393.5 | 438.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,620.0 | 1,451.5 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,021.0 | 1,574.5 | 3.19× faster |
| ix  | 1,024 elements | 1,942.1 | 607.8 | 3.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,474.5 | 461.2 | 3.20× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,932.3 | 916.8 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,972.5 | 1,240.5 | 3.20× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,056.4 | 329.5 | 3.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,474.6 | 459.8 | 3.21× faster |
| trace | 32 × 32 | 1,009.7 | 314.6 | 3.21× faster |
| 2D vector negation | pre-existing rows | 379.7 | 118.2 | 3.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,870.0 | 1,516.0 | 3.21× faster |
| Output reuse: round | 512 × 3, float64 | 1,435.9 | 446.9 | 3.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,500.0 | 5,754.5 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,752.0 | 1,476.0 | 3.22× faster |
| ix  | 3 elements | 1,898.0 | 589.0 | 3.22× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,039.5 | 6,521.5 | 3.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,399.0 | 1,363.5 | 3.23× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,339.0 | 414.0 | 3.23× faster |
| log10 | 1,024 elements | 9,364.4 | 2,893.5 | 3.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,183.4 | 980.3 | 3.25× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,373.5 | 422.8 | 3.25× faster |
| in-place left shift | 1,024 elements | 1,168.0 | 359.0 | 3.25× faster |
| ptp | 1,024 elements | 2,541.5 | 781.0 | 3.25× faster |
| moveaxis | 1 × 3 | 2,145.1 | 659.0 | 3.26× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,132.0 | 1,883.5 | 3.26× faster |
| cumsum | 1,024 elements | 3,837.3 | 1,178.0 | 3.26× faster |
| Array method: min | 3 elements | 518.9 | 159.1 | 3.26× faster |
| Array method: max | 3 elements | 521.7 | 159.8 | 3.26× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,110.9 | 339.7 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,406.5 | 430.0 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,838.5 | 867.5 | 3.27× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,430.5 | 437.0 | 3.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,102.5 | 1,862.5 | 3.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,390.6 | 423.2 | 3.29× faster |
| diff | 3 elements | 1,726.3 | 525.3 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,696.0 | 515.3 | 3.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,609.0 | 1,398.5 | 3.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,882.9 | 873.6 | 3.30× faster |
| full | 1,024 elements | 998.1 | 302.4 | 3.30× faster |
| moveaxis | 16 × 64 | 2,071.1 | 625.6 | 3.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,394.0 | 7,971.9 | 3.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,251.5 | 1,281.5 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,741.5 | 1,429.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,246.0 | 1,279.0 | 3.32× faster |
| full like | 1,024 elements | 1,146.0 | 345.0 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,071.5 | 321.5 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,001.5 | 1,198.5 | 3.34× faster |
| Output reuse: minimum | 8 × 3, float64 | 624.9 | 187.0 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,822.5 | 1,442.0 | 3.34× faster |
| Output reuse: stack | 8 × 3, float64 | 2,224.5 | 665.1 | 3.34× faster |
| nanmax | 1,024 elements, finite/NaN | 3,007.5 | 896.4 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,842.0 | 1,144.5 | 3.36× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,527.1 | 454.9 | 3.36× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,252.5 | 373.0 | 3.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,331.0 | 395.5 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,141.5 | 1,230.5 | 3.37× faster |
| Output reuse: maximum | 8 × 3, float64 | 623.9 | 185.3 | 3.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,809.0 | 536.7 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,123.5 | 332.5 | 3.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,499.9 | 443.8 | 3.38× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,112.3 | 329.1 | 3.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,587.5 | 1,356.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,331.5 | 3,645.0 | 3.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,949.5 | 575.4 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,843.5 | 1,134.0 | 3.39× faster |
| Arguments: index range | 8 × 3, float64 | 2,184.5 | 642.8 | 3.40× faster |
| trace | 1 × 3 | 1,002.9 | 294.8 | 3.40× faster |
| array equal | 3 elements | 1,296.4 | 380.8 | 3.40× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,559.4 | 3,394.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,277.5 | 3,309.0 | 3.41× faster |
| nanmin | 1,024 elements, finite/NaN | 2,910.6 | 852.6 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,063.5 | 5,583.5 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,592.5 | 1,343.5 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 899.0 | 262.9 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,624.7 | 3,984.1 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,071.5 | 312.5 | 3.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,822.0 | 1,405.5 | 3.43× faster |
| sin | 1,024 elements | 6,783.6 | 1,974.7 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,635.1 | 1,057.9 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 900.7 | 261.8 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,414.5 | 3,317.5 | 3.44× faster |
| isposinf | 1,024 elements | 2,203.8 | 639.9 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,504.0 | 1,307.5 | 3.44× faster |
| where(condition): 2d | 512 × 2 | 5,464.7 | 1,586.2 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,717.7 | 1,078.2 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,240.0 | 3,548.5 | 3.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,924.0 | 1,427.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,676.0 | 3,380.5 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,313.5 | 380.0 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,095.0 | 605.5 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,528.5 | 3,618.5 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,998.0 | 1,441.0 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,158.5 | 334.0 | 3.47× faster |
| take | 3 elements | 871.1 | 251.1 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,372.0 | 3,276.0 | 3.47× faster |
| rollaxis | 16 × 64 | 616.9 | 177.1 | 3.48× faster |
| eye | 32 × 32 | 1,488.4 | 426.6 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,247.0 | 356.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,493.5 | 3,553.5 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,625.0 | 3,301.5 | 3.52× faster |
| rollaxis | 1 × 3 | 612.2 | 173.7 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,632.5 | 5,569.0 | 3.53× faster |
| logical or | 1,024 elements | 1,589.6 | 450.7 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 10,455.1 | 2,964.2 | 3.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,641.1 | 1,031.8 | 3.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,862.4 | 527.5 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,253.2 | 921.0 | 3.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,533.5 | 1,282.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,361.5 | 3,207.0 | 3.54× faster |
| sin out | 512 elements | 4,006.5 | 1,128.3 | 3.55× faster |
| hstack | 1,024 elements | 1,944.6 | 547.3 | 3.55× faster |
| Output reuse: not equal | 8 × 3, float64 | 606.8 | 170.6 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,610.0 | 1,295.0 | 3.56× faster |
| cross | 1,024 × 3 | 22,941.0 | 6,433.0 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.0 | 1,282.0 | 3.57× faster |
| ravel multi index | 3 elements | 934.5 | 261.9 | 3.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.5 | 1,269.5 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.0 | 1,275.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,542.0 | 1,270.5 | 3.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,555.6 | 714.1 | 3.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,568.0 | 6,026.0 | 3.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,384.4 | 386.7 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,982.5 | 5,579.5 | 3.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,398.6 | 2,622.9 | 3.58× faster |
| stack | 3 elements | 1,846.6 | 514.9 | 3.59× faster |
| Output reuse: equal | 8 × 3, float64 | 606.9 | 169.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,171.0 | 326.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,395.5 | 1,779.0 | 3.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,683.5 | 1,579.0 | 3.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 603.6 | 167.6 | 3.60× faster |
| linspace: endpoint=False | 512 samples | 4,566.8 | 1,264.7 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,692.5 | 1,299.5 | 3.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.0 | 1,565.5 | 3.61× faster |
| Output reuse: greater | 8 × 3, float64 | 606.3 | 167.7 | 3.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,601.0 | 1,272.5 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,155.0 | 596.0 | 3.62× faster |
| fromiter | 1,024 elements | 19,917.4 | 5,499.8 | 3.62× faster |
| intp | scalar 1,024 | 291.2 | 80.4 | 3.62× faster |
| Output reuse: greater equal | 8 × 3, float64 | 606.0 | 167.2 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 795.9 | 219.4 | 3.63× faster |
| Output reuse: less | 8 × 3, float64 | 606.6 | 167.1 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,786.0 | 7,650.5 | 3.63× faster |
| Output reuse: cos | 512 × 3, float64 | 10,665.9 | 2,936.6 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,046.0 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,024.5 | 6,048.5 | 3.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,683.5 | 1,282.5 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,673.5 | 1,549.5 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,934.0 | 1,347.5 | 3.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,613.0 | 1,806.0 | 3.66× faster |
| Array method: any | 3 elements | 1,153.2 | 314.7 | 3.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,105.0 | 572.5 | 3.68× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,491.5 | 405.5 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,734.0 | 1,556.0 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,474.5 | 668.5 | 3.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,837.0 | 1,036.5 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,197.1 | 323.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,038.5 | 1,358.5 | 3.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,230.6 | 599.7 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,333.0 | 3,578.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,884.5 | 3,187.5 | 3.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,284.5 | 5,976.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,589.0 | 1,230.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,981.5 | 3,208.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,080.0 | 3,234.0 | 3.74× faster |
| Output reuse: positive | 512 × 3, float64 | 1,011.0 | 270.6 | 3.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,634.5 | 1,239.5 | 3.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.0 | 357.0 | 3.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,624.5 | 5,782.0 | 3.74× faster |
| cos | 1,024 elements | 7,556.8 | 2,019.8 | 3.74× faster |
| around | 1,024 elements | 1,377.6 | 367.9 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,205.5 | 321.9 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,095.0 | 2,956.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.5 | 1,225.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,889.5 | 2,897.5 | 3.76× faster |
| Array protocol: iter | 1,024 int64 elements | 29,371.5 | 7,813.1 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,475.0 | 1,190.0 | 3.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,860.5 | 5,279.5 | 3.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,769.3 | 1,001.8 | 3.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,939.8 | 515.5 | 3.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,706.0 | 1,516.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,189.0 | 3,499.0 | 3.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.5 | 277.5 | 3.78× faster |
| argwhere | 1,024 elements | 5,340.5 | 1,412.9 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,616.0 | 3,602.0 | 3.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,426.7 | 641.3 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,899.5 | 3,134.0 | 3.80× faster |
| Output reuse: sin | 512 × 3, float64 | 10,291.6 | 2,708.6 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,055.0 | 1,065.5 | 3.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,114.5 | 1,079.0 | 3.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,598.0 | 1,466.0 | 3.82× faster |
| int64 | scalar 3 | 311.2 | 81.4 | 3.82× faster |
| intp | scalar 3 | 310.5 | 81.2 | 3.82× faster |
| int64 | scalar 1,024 | 311.3 | 81.3 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,057.0 | 2,882.5 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,503.5 | 3,519.0 | 3.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,653.1 | 430.7 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,299.0 | 598.5 | 3.84× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.0 | 273.5 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 855.1 | 222.2 | 3.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,266.0 | 588.5 | 3.85× faster |
| linalg.norm | 1,024 elements | 1,184.5 | 307.6 | 3.85× faster |
| expand dims | 3 elements | 1,248.4 | 324.1 | 3.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,408.5 | 625.0 | 3.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,441.5 | 374.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,413.5 | 1,662.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 856.9 | 222.0 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 935.7 | 242.1 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 852.8 | 220.6 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,418.0 | 625.0 | 3.87× faster |
| expand dims | 1,024 elements | 1,256.2 | 324.5 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,527.5 | 1,425.5 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,613.5 | 1,447.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,005.0 | 1,287.5 | 3.89× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,431.0 | 368.0 | 3.89× faster |
| outer | 1,024 elements | 12,046.5 | 3,097.3 | 3.89× faster |
| 2D vector addition | indexed row, tuple as left operand | 864.0 | 222.1 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,834.5 | 2,785.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,171.0 | 2,868.5 | 3.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.0 | 619.5 | 3.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,341.5 | 5,963.0 | 3.91× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,059.0 | 270.5 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,546.5 | 1,672.0 | 3.92× faster |
| degrees | 1,024 elements | 1,743.4 | 445.2 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 858.6 | 219.0 | 3.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,175.0 | 554.5 | 3.92× faster |
| round | 1,024 elements | 1,281.2 | 326.6 | 3.92× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,654.4 | 420.7 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 851.1 | 216.4 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 837.2 | 212.8 | 3.93× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,224.5 | 819.5 | 3.93× faster |
| positive | 1,024 elements | 807.5 | 204.9 | 3.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 866.6 | 219.8 | 3.94× faster |
| tan | 1,024 elements | 8,065.0 | 2,043.2 | 3.95× faster |
| Output reuse: tan | 512 × 3, float64 | 11,118.6 | 2,815.9 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,684.0 | 1,434.5 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 886.3 | 223.6 | 3.96× faster |
| rad2deg | 1,024 elements | 1,741.6 | 439.2 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,567.5 | 1,403.5 | 3.97× faster |
| meshgrid | two 32-element vectors | 11,554.9 | 2,911.5 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.0 | 278.0 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.0 | 337.5 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,346.0 | 338.5 | 3.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,609.0 | 1,410.5 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,894.0 | 1,481.5 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,145.5 | 539.0 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.9 | 222.7 | 3.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,402.0 | 602.5 | 3.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,196.5 | 1,804.0 | 3.99× faster |
| radians | 1,024 elements | 1,729.0 | 433.2 | 3.99× faster |
| deg2rad | 1,024 elements | 1,740.3 | 434.7 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 898.4 | 224.3 | 4.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,402.5 | 349.5 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,120.5 | 528.0 | 4.02× faster |
| clip | 1,024 elements | 2,255.9 | 561.7 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,474.0 | 616.0 | 4.02× faster |
| 3D vector addition | indexed row, tuple as right operand | 889.6 | 221.5 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,117.5 | 1,272.0 | 4.02× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 349.5 | 4.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,156.4 | 287.0 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,044.0 | 1,251.5 | 4.03× faster |
| Output reuse: radians | 512 × 3, float64 | 2,431.2 | 602.1 | 4.04× faster |
| amin | 1,024 elements | 1,414.1 | 349.9 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 893.6 | 220.8 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,299.5 | 1,308.5 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,829.0 | 3,167.5 | 4.05× faster |
| amax | 1,024 elements | 1,402.9 | 346.3 | 4.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 266.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,024.5 | 1,238.5 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,993.0 | 2,709.5 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,645.0 | 3,114.5 | 4.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,142.0 | 1,020.0 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,474.5 | 609.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,093.0 | 1,253.0 | 4.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,026.9 | 990.1 | 4.07× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,963.8 | 482.5 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 874.7 | 214.8 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,311.5 | 567.5 | 4.07× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,376.0 | 337.5 | 4.08× faster |
| full like | 3 elements | 872.2 | 213.9 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.5 | 340.5 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 892.0 | 218.4 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.5 | 345.5 | 4.09× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 611.5 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,090.5 | 511.0 | 4.09× faster |
| Array protocol: iter | 3 int64 elements | 574.7 | 140.4 | 4.09× faster |
| ones | 1,024 elements | 1,083.4 | 264.6 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,158.9 | 282.6 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,146.0 | 522.5 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,394.5 | 583.0 | 4.11× faster |
| bincount | 1,024 elements | 1,342.5 | 326.8 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.5 | 354.0 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,956.0 | 3,152.5 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,816.5 | 3,118.5 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,163.0 | 526.0 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.5 | 265.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,027.0 | 1,221.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,490.0 | 605.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,484.5 | 603.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,665.0 | 889.5 | 4.12× faster |
| in-place bitwise and | 1,024 elements | 1,130.0 | 274.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,540.0 | 1,828.0 | 4.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 710.0 | 171.9 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,510.5 | 607.0 | 4.14× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,315.0 | 317.0 | 4.15× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,393.0 | 335.5 | 4.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,077.0 | 1,221.5 | 4.16× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,384.0 | 6,338.0 | 4.16× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,200.5 | 287.8 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,426.5 | 581.5 | 4.17× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 770.0 | 184.5 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,479.0 | 593.0 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,340.0 | 320.5 | 4.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,281.0 | 1,263.0 | 4.18× faster |
| broadcast shapes | 1,024 elements | 1,144.4 | 273.6 | 4.18× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,182.0 | 520.5 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,861.0 | 6,405.0 | 4.19× faster |
| broadcast shapes | 3 elements | 1,155.8 | 275.6 | 4.19× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 704.5 | 167.9 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,337.5 | 557.0 | 4.20× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 699.4 | 166.6 | 4.20× faster |
| identity | 2 × 2 | 1,483.5 | 352.9 | 4.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,859.3 | 442.2 | 4.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,843.0 | 438.1 | 4.21× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,345.5 | 319.5 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,392.0 | 566.5 | 4.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,892.0 | 684.8 | 4.22× faster |
| fabs | 1,024 elements | 1,759.7 | 416.4 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,440.5 | 1,282.5 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,392.5 | 563.5 | 4.25× faster |
| full | 3 elements | 720.5 | 169.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,409.5 | 566.5 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,359.0 | 554.0 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,183.0 | 512.5 | 4.26× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,390.2 | 2,199.7 | 4.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,174.0 | 1,212.0 | 4.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,215.0 | 518.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,375.5 | 556.0 | 4.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,355.0 | 550.5 | 4.28× faster |
| Output reuse: left shift | 8 × 3, int64 | 707.0 | 165.1 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,878.0 | 905.0 | 4.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,854.0 | 899.0 | 4.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,753.0 | 408.5 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,486.3 | 1,744.3 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,387.5 | 1,255.0 | 4.29× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 701.1 | 163.2 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,393.5 | 556.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,408.5 | 559.5 | 4.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.5 | 1,069.0 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,277.0 | 992.5 | 4.31× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,041.7 | 3,011.2 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,164.5 | 499.5 | 4.33× faster |
| identity | 32 × 32 | 1,932.4 | 445.8 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,336.5 | 537.5 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,266.5 | 521.0 | 4.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,763.5 | 1,550.0 | 4.36× faster |
| repeat | 3 elements | 856.0 | 196.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,464.0 | 563.5 | 4.37× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 872.0 | 199.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,346.0 | 1,219.5 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,494.5 | 569.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,416.5 | 1,235.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,562.0 | 1,035.5 | 4.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,747.9 | 396.6 | 4.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,435.4 | 552.1 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,523.0 | 1,251.5 | 4.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,796.9 | 633.4 | 4.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,765.8 | 626.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,673.0 | 1,057.0 | 4.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,542.2 | 1,251.8 | 4.43× faster |
| integer pow | 1,024 elements, int64 | 2,352.8 | 531.4 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,430.5 | 1,226.0 | 4.43× faster |
| Output reuse: std | 512 × 3, float64 | 29,627.5 | 6,668.0 | 4.44× faster |
| integer power | 1,024 elements, int64 | 2,352.1 | 528.8 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,445.0 | 1,221.5 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,441.0 | 547.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,617.5 | 1,259.0 | 4.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,341.0 | 300.5 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,198.5 | 492.0 | 4.47× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,465.5 | 551.5 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,486.0 | 556.0 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,121.5 | 250.0 | 4.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,445.5 | 545.0 | 4.49× faster |
| Array method: any | 1,024 elements | 1,453.1 | 323.0 | 4.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,453.5 | 767.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,104.5 | 245.0 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,767.0 | 1,279.0 | 4.51× faster |
| interp | 1,024 elements | 7,394.5 | 1,638.9 | 4.51× faster |
| 2D vector addition | existing row, tuple as left operand | 671.9 | 148.8 | 4.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 670.1 | 148.4 | 4.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,126.1 | 2,684.7 | 4.52× faster |
| linalg.det | 32 × 32 | 9,610.7 | 2,127.4 | 4.52× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,472.0 | 547.0 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,167.0 | 479.5 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,317.0 | 512.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,436.0 | 538.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,364.5 | 1,185.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,462.5 | 544.0 | 4.53× faster |
| ones like | 1,024 elements | 1,344.6 | 296.9 | 4.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,422.5 | 755.7 | 4.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,904.5 | 862.0 | 4.53× faster |
| where | 3 elements | 789.5 | 174.1 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,568.5 | 1,227.0 | 4.54× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,430.5 | 535.5 | 4.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,694.0 | 1,254.5 | 4.54× faster |
| determinant | 32 × 32 | 9,615.3 | 2,113.9 | 4.55× faster |
| 2D vector subtraction | existing row, tuple as left operand | 668.8 | 147.0 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,231.0 | 270.5 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,649.0 | 581.5 | 4.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,547.0 | 559.0 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,659.5 | 1,242.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,280.5 | 1,158.0 | 4.56× faster |
| integer operator.power | 1,024 elements, int64 | 2,377.6 | 520.5 | 4.57× faster |
| vecdot | 3 elements | 701.2 | 153.3 | 4.57× faster |
| 2D vector addition | existing row, tuple as right operand | 670.2 | 146.2 | 4.58× faster |
| broadcast to | 1,024 elements | 2,097.8 | 457.5 | 4.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 670.5 | 146.1 | 4.59× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,423.5 | 528.0 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,113.5 | 242.5 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,664.5 | 1,233.0 | 4.59× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,523.5 | 549.0 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,478.5 | 539.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,595.0 | 1,216.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,469.0 | 536.5 | 4.60× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.2 | 145.6 | 4.60× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 927.8 | 201.5 | 4.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,250.5 | 271.5 | 4.61× faster |
| broadcast to | 3 elements | 2,122.8 | 460.8 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,470.5 | 536.0 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,384.5 | 948.5 | 4.62× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,423.9 | 6,359.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,489.5 | 538.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,474.0 | 534.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,484.5 | 536.5 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,170.5 | 252.5 | 4.64× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,301.5 | 280.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,452.5 | 1,174.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,746.0 | 591.5 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,895.0 | 838.5 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as right operand | 663.0 | 142.6 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,431.5 | 1,168.0 | 4.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,565.5 | 551.5 | 4.65× faster |
| in-place bitwise or | 1,024 elements | 1,165.0 | 250.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,733.5 | 586.5 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,328.5 | 499.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,603.5 | 556.0 | 4.68× faster |
| Arguments: std correction | 512 × 3, float64 | 29,090.0 | 6,207.2 | 4.69× faster |
| 3D vector addition | existing row, tuple as left operand | 705.0 | 150.3 | 4.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,405.5 | 512.5 | 4.69× faster |
| matmul | 3 elements | 769.4 | 163.9 | 4.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,150.5 | 884.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,108.5 | 236.0 | 4.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,411.5 | 513.0 | 4.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,931.0 | 836.0 | 4.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,366.5 | 290.5 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,214.0 | 470.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,377.0 | 505.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,448.0 | 520.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,410.0 | 1,149.0 | 4.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 705.7 | 149.7 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 512.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,402.5 | 509.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,633.5 | 557.5 | 4.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 883.5 | 187.0 | 4.72× faster |
| Output reuse: stack | 512 × 3, float64 | 7,097.4 | 1,502.1 | 4.72× faster |
| 3D vector subtraction | existing row, tuple as left operand | 702.4 | 148.4 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,419.5 | 511.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,017.0 | 1,059.5 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,538.5 | 536.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,515.0 | 531.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,379.5 | 502.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,406.5 | 507.0 | 4.75× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,524.9 | 6,217.6 | 4.75× faster |
| in-place bitwise xor | 1,024 elements | 1,185.5 | 249.5 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,023.0 | 1,267.0 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 901.0 | 189.5 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,134.0 | 238.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,451.5 | 515.5 | 4.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,783.7 | 795.2 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,518.5 | 529.0 | 4.76× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,466.5 | 1,985.1 | 4.77× faster |
| 3D vector addition | existing row, tuple as right operand | 704.0 | 147.6 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 706.6 | 148.1 | 4.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,983.5 | 1,044.5 | 4.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,996.8 | 1,045.6 | 4.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,457.2 | 723.2 | 4.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 704.1 | 147.1 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,116.5 | 232.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,484.5 | 517.0 | 4.81× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,239.0 | 257.5 | 4.81× faster |
| unique: return index | 512 elements | 14,450.1 | 3,001.5 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,495.5 | 516.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,456.5 | 1,129.0 | 4.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 914.5 | 189.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,642.0 | 545.5 | 4.84× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,175.0 | 2,099.0 | 4.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 678.1 | 139.8 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,167.0 | 240.5 | 4.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,026.5 | 1,034.0 | 4.86× faster |
| count nonzero | 1,024 elements | 788.8 | 162.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,402.0 | 492.5 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 28,406.7 | 5,820.2 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,419.0 | 495.0 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,424.5 | 495.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,606.0 | 532.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,457.5 | 501.5 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,438.0 | 293.0 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,178.0 | 240.0 | 4.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,808.2 | 5,258.0 | 4.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,488.2 | 708.7 | 4.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 998.0 | 202.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,421.5 | 490.0 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,752.9 | 555.3 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,222.0 | 246.0 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,376.5 | 478.0 | 4.97× faster |
| interp.unordered | 1,024 elements | 61,709.4 | 12,391.2 | 4.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,626.3 | 1,728.2 | 4.99× faster |
| Output reuse: sum | 512 × 3, float64 | 9,033.0 | 1,805.9 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 722.4 | 144.4 | 5.00× faster |
| integer operator.matmul | 3 elements, int64 | 717.4 | 143.4 | 5.00× faster |
| array split | 1,024 elements | 5,854.5 | 1,169.6 | 5.01× faster |
| outer | 3 elements | 1,745.5 | 348.7 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 708.4 | 141.4 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,664.5 | 531.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 489.5 | 5.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,048.1 | 1,004.3 | 5.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,013.5 | 994.5 | 5.04× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,519.5 | 499.0 | 5.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,189.2 | 431.7 | 5.07× faster |
| Arguments: var correction | 512 × 3, float64 | 28,406.3 | 5,601.2 | 5.07× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,566.0 | 5,617.1 | 5.09× faster |
| prod | 1,024 elements | 2,343.1 | 460.7 | 5.09× faster |
| zeros like: dtype=bool | 8 elements | 1,040.5 | 203.6 | 5.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,405.5 | 470.5 | 5.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,564.3 | 5,584.4 | 5.12× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,342.0 | 1,233.5 | 5.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,468.5 | 1,257.5 | 5.14× faster |
| Array method: mean | 1,024 elements | 2,274.7 | 442.2 | 5.14× faster |
| nonzero | 1,024 elements | 2,968.4 | 577.0 | 5.14× faster |
| Array method: sum | 3 elements | 533.6 | 103.7 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,582.5 | 501.5 | 5.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,225.5 | 820.5 | 5.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,697.0 | 912.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,731.5 | 530.0 | 5.15× faster |
| searchsorted | 3 elements | 870.9 | 168.9 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,535.0 | 490.5 | 5.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,041.0 | 201.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,778.5 | 535.5 | 5.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,599.0 | 499.0 | 5.21× faster |
| flatnonzero | 1,024 elements | 3,452.3 | 662.8 | 5.21× faster |
| meshgrid | two 3-element vectors | 10,290.3 | 1,970.9 | 5.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,803.0 | 919.5 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,588.5 | 495.5 | 5.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,488.5 | 475.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,426.5 | 463.5 | 5.24× faster |
| array | 1,024 elements | 30,110.3 | 5,699.9 | 5.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,834.5 | 915.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,474.0 | 468.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,459.0 | 464.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,411.5 | 455.5 | 5.29× faster |
| split | 1,024 elements | 6,556.3 | 1,236.0 | 5.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,646.9 | 498.9 | 5.31× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,233.6 | 232.1 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,466.5 | 464.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,984.5 | 937.5 | 5.32× faster |
| Array protocol: repr | 1,024 int64 elements | 30,167.6 | 5,669.4 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,935.5 | 927.5 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,642.0 | 496.0 | 5.33× faster |
| sinh | 1,024 elements | 13,887.0 | 2,606.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,928.5 | 1,112.5 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,485.0 | 466.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,717.5 | 884.0 | 5.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,684.1 | 877.4 | 5.34× faster |
| arctan2 | 1,024 elements | 16,707.7 | 3,127.2 | 5.34× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,518.5 | 4,771.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,348.0 | 438.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,489.5 | 463.5 | 5.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,505.5 | 465.0 | 5.39× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,612.0 | 4,749.5 | 5.39× faster |
| around | 3 elements | 968.0 | 179.3 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,492.5 | 461.5 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,986.5 | 1,108.0 | 5.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,251.0 | 7,630.5 | 5.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,023.5 | 1,113.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,597.0 | 847.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,614.0 | 480.5 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.5 | 435.5 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 1,112.4 | 203.8 | 5.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,192.0 | 401.0 | 5.47× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,598.0 | 474.5 | 5.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,555.0 | 466.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,093.0 | 5.49× faster |
| split | 3 elements | 5,631.5 | 1,024.4 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 1,048.1 | 190.1 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,813.0 | 871.5 | 5.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 437.5 | 5.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,371.0 | 428.5 | 5.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,379.5 | 430.0 | 5.53× faster |
| Arguments: interp period | 8 elements | 9,093.1 | 1,643.1 | 5.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,485.7 | 987.9 | 5.55× faster |
| array split | 3 elements | 5,180.4 | 931.5 | 5.56× faster |
| zeros like: dtype=float | 8 elements | 1,046.8 | 188.0 | 5.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,933.5 | 885.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,432.5 | 436.0 | 5.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.5 | 859.5 | 5.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,453.5 | 439.0 | 5.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,092.5 | 727.5 | 5.63× faster |
| argsort | 3 elements, non-monotonic | 1,139.3 | 202.2 | 5.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,334.0 | 414.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,379.0 | 421.5 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,402.0 | 425.5 | 5.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,904.3 | 867.6 | 5.65× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,584.0 | 456.8 | 5.66× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,158.8 | 558.2 | 5.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,904.5 | 865.5 | 5.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,801.5 | 7,173.0 | 5.69× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,297.5 | 402.5 | 5.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,860.0 | 850.5 | 5.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,704.5 | 822.5 | 5.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,348.5 | 407.5 | 5.76× faster |
| in-place bitwise and | 3 elements | 864.5 | 150.0 | 5.76× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,433.5 | 422.0 | 5.77× faster |
| zeros like: dtype=int | 512 elements | 1,303.3 | 225.8 | 5.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,539.0 | 11,677.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,450.5 | 423.5 | 5.79× faster |
| Array method: all | 3 elements | 996.9 | 171.7 | 5.81× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,425.0 | 417.5 | 5.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,336.5 | 402.0 | 5.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,439.0 | 1,106.5 | 5.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,422.0 | 415.0 | 5.84× faster |
| Output reuse: round | 8 × 3, float64 | 944.0 | 161.5 | 5.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,042.9 | 3,938.4 | 5.85× faster |
| interp.periodic | 3 elements | 8,798.2 | 1,501.7 | 5.86× faster |
| zeros like: dtype=float | 512 elements | 1,305.9 | 222.1 | 5.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,067.0 | 3,580.7 | 5.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,482.4 | 11,589.9 | 5.91× faster |
| in-place bitwise xor | 3 elements | 851.5 | 144.0 | 5.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,325.5 | 391.5 | 5.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,516.5 | 421.5 | 5.97× faster |
| operator.matmul | 3 elements | 767.2 | 128.4 | 5.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,314.5 | 387.0 | 5.98× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,586.3 | 432.2 | 5.98× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,844.7 | 474.1 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,729.0 | 619.0 | 6.02× faster |
| in-place left shift | 3 elements | 867.5 | 144.0 | 6.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,416.5 | 1,391.7 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,781.5 | 789.0 | 6.06× faster |
| sum | 1,024 elements | 1,531.8 | 252.3 | 6.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,396.5 | 1,052.5 | 6.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,426.5 | 399.0 | 6.08× faster |
| inner | 3 elements | 739.0 | 121.5 | 6.08× faster |
| isclose | 1,024 elements | 17,027.4 | 2,797.4 | 6.09× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,399.5 | 394.0 | 6.09× faster |
| argmin | 3 elements | 911.2 | 149.6 | 6.09× faster |
| argmax | 3 elements | 917.4 | 150.4 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,172.5 | 355.5 | 6.11× faster |
| in-place bitwise or | 3 elements | 871.5 | 142.5 | 6.12× faster |
| hstack | 3 elements | 1,205.9 | 196.8 | 6.13× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,791.1 | 2,077.4 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,475.5 | 1,375.5 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,165.5 | 1,324.0 | 6.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,221.2 | 2,943.0 | 6.19× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,665.4 | 9,948.6 | 6.20× faster |
| ravel multi index | 1,024 elements | 6,111.9 | 985.9 | 6.20× faster |
| in-place mod | 3 elements | 868.5 | 140.0 | 6.20× faster |
| in-place right shift | 3 elements | 896.0 | 144.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,320.5 | 1,335.5 | 6.23× faster |
| Output reuse: mean | 512 × 3, float64 | 11,363.7 | 1,823.3 | 6.23× faster |
| 2D vector cross product | pre-existing rows | 447.0 | 71.5 | 6.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,418.0 | 3,256.5 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,753.5 | 1,396.0 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,622.0 | 574.5 | 6.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,559.5 | 1,355.5 | 6.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,058.4 | 800.7 | 6.32× faster |
| Output reuse: take | 512 × 3, float64 | 3,545.4 | 560.6 | 6.32× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,623.8 | 9,870.8 | 6.34× faster |
| Array method: mean | 3 elements | 1,922.2 | 301.7 | 6.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,753.0 | 589.0 | 6.37× faster |
| mod | 1,024 elements | 8,047.2 | 1,257.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,599.7 | 405.1 | 6.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,453.5 | 1,309.5 | 6.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,069.5 | 1,090.5 | 6.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,456.5 | 1,302.5 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,542.5 | 1,312.0 | 6.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,520.0 | 1,766.0 | 6.52× faster |
| ones like | 3 elements | 1,068.3 | 163.4 | 6.54× faster |
| round | 3 elements | 887.2 | 135.3 | 6.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,273.2 | 951.1 | 6.60× faster |
| tile | 1,024 elements | 2,761.5 | 417.9 | 6.61× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,823.3 | 5,564.2 | 6.62× faster |
| std | 1,024 elements | 11,145.4 | 1,683.7 | 6.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,173.0 | 328.0 | 6.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,483.9 | 523.4 | 6.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,214.5 | 630.5 | 6.68× faster |
| zeros like | 1,024 elements | 1,242.6 | 185.4 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,976.5 | 1,029.0 | 6.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,425.0 | 357.5 | 6.78× faster |
| cumsum | 3 elements | 1,291.1 | 188.9 | 6.83× faster |
| Output reuse: amin | 512 × 3, float64 | 18,792.9 | 2,725.7 | 6.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,890.0 | 273.9 | 6.90× faster |
| ones | 3 elements | 776.3 | 112.5 | 6.90× faster |
| ptp | 3 elements | 2,091.5 | 299.9 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,435.0 | 347.5 | 7.01× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,887.0 | 410.0 | 7.04× faster |
| isneginf | 3 elements | 1,228.8 | 174.0 | 7.06× faster |
| linspace | 1,024 elements | 5,359.9 | 758.6 | 7.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,132.9 | 1,283.5 | 7.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,871.2 | 262.7 | 7.12× faster |
| remainder | 1,024 elements | 8,384.4 | 1,171.7 | 7.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,441.8 | 201.1 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,767.2 | 246.4 | 7.17× faster |
| allclose | 1,024 elements | 18,674.3 | 2,602.7 | 7.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,346.8 | 603.6 | 7.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,579.0 | 358.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,442.5 | 338.0 | 7.23× faster |
| indices | 2 × 2 | 2,284.1 | 315.9 | 7.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,563.5 | 354.5 | 7.23× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,684.5 | 2,435.5 | 7.26× faster |
| random.uniform | 3 elements | 1,625.7 | 223.7 | 7.27× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,287.6 | 589.2 | 7.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,489.5 | 340.0 | 7.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,383.5 | 322.5 | 7.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,401.5 | 324.5 | 7.40× faster |
| clip | 3 elements | 1,674.5 | 226.1 | 7.41× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,568.0 | 345.5 | 7.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,595.8 | 213.7 | 7.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,913.0 | 388.0 | 7.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,427.0 | 323.0 | 7.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,817.7 | 241.9 | 7.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,799.1 | 237.2 | 7.58× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,257.0 | 560.5 | 7.60× faster |
| dot | 3 elements | 519.9 | 68.4 | 7.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,599.9 | 210.3 | 7.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,999.0 | 394.0 | 7.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,514.6 | 198.2 | 7.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.0 | 305.5 | 7.71× faster |
| Output reuse: amin | 8 × 3, float64 | 2,069.5 | 266.0 | 7.78× faster |
| zeros like | 3 elements | 938.8 | 120.6 | 7.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,419.0 | 310.5 | 7.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,721.0 | 2,785.5 | 7.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,520.0 | 323.0 | 7.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,689.9 | 4,053.3 | 7.82× faster |
| Output reuse: amax | 8 × 3, float64 | 2,057.4 | 262.9 | 7.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,322.5 | 291.5 | 7.97× faster |
| 3D vector dot product | pre-existing rows | 542.7 | 68.1 | 7.97× faster |
| nansum | 1,024 elements, finite/NaN | 7,068.1 | 884.3 | 7.99× faster |
| 2D vector dot product | pre-existing rows | 542.2 | 67.8 | 8.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,852.7 | 231.3 | 8.01× faster |
| mean | 1,024 elements | 2,599.4 | 323.7 | 8.03× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,275.5 | 282.5 | 8.05× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,382.0 | 295.0 | 8.07× faster |
| Arguments: unique options | 512 elements | 31,300.2 | 3,859.9 | 8.11× faster |
| operator.divmod | 1,024 elements | 10,183.5 | 1,252.5 | 8.13× faster |
| diagflat | 32 elements | 4,255.1 | 523.2 | 8.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,829.8 | 590.5 | 8.18× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,579.3 | 192.8 | 8.19× faster |
| Output reuse: amax | 512 × 3, float64 | 18,824.2 | 2,273.6 | 8.28× faster |
| unique: return index | 8 elements | 4,790.0 | 576.0 | 8.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,242.2 | 148.6 | 8.36× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,450.5 | 173.0 | 8.38× faster |
| integer divmod | 1,024 elements, int64 | 10,125.5 | 1,198.6 | 8.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,150.5 | 3,325.0 | 8.47× faster |
| any | 3 elements | 1,781.6 | 210.0 | 8.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,615.5 | 188.9 | 8.55× faster |
| linspace: dtype=int64 | 8 samples | 5,627.3 | 656.2 | 8.58× faster |
| diagflat | 3 elements | 3,697.8 | 429.5 | 8.61× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,758.9 | 552.2 | 8.62× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,895.5 | 566.4 | 8.64× faster |
| prod | 3 elements | 1,305.4 | 150.5 | 8.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,558.0 | 1,763.5 | 8.82× faster |
| cumprod | 3 elements | 1,245.3 | 141.0 | 8.83× faster |
| linalg.det | 3 × 3 | 2,354.7 | 265.7 | 8.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,762.3 | 986.6 | 8.88× faster |
| determinant | 3 × 3 | 2,372.9 | 265.5 | 8.94× faster |
| squared length | 3 elements | 588.7 | 64.9 | 9.07× faster |
| isposinf | 3 elements | 1,559.6 | 171.1 | 9.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,764.9 | 521.8 | 9.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,715.6 | 186.9 | 9.18× faster |
| linspace: dtype=float64 | 8 samples | 4,851.3 | 526.1 | 9.22× faster |
| 2D vector squared length | pre-existing rows | 594.4 | 64.4 | 9.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,958.0 | 1,618.0 | 9.24× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,562.5 | 601.0 | 9.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,699.0 | 3,311.0 | 9.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,782.9 | 2,234.4 | 9.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,365.5 | 1,650.5 | 9.31× faster |
| 3D vector squared length | pre-existing rows | 600.1 | 64.3 | 9.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,171.1 | 2,160.7 | 9.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,319.0 | 1,633.5 | 9.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,360.9 | 2,159.5 | 9.43× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,853.3 | 196.2 | 9.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,280.5 | 2,987.5 | 9.47× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,940.4 | 2,102.4 | 9.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,299.0 | 1,611.0 | 9.50× faster |
| linspace: dtype=bool | 8 samples | 5,290.5 | 551.5 | 9.59× faster |
| Output reuse: all | 512 × 3, float64 | 8,458.9 | 878.1 | 9.63× faster |
| Output reuse: prod | 512 × 3, float64 | 8,732.5 | 870.5 | 10.03× faster |
| any | 1,024 elements | 2,110.0 | 210.1 | 10.04× faster |
| linspace: endpoint=False | 8 samples | 3,947.5 | 391.3 | 10.09× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,919.9 | 1,942.0 | 10.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,296.5 | 1,477.0 | 10.36× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,564.8 | 150.6 | 10.39× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,678.3 | 351.3 | 10.47× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,047.6 | 191.5 | 10.69× faster |
| linspace: retstep=True | 8 samples | 4,564.0 | 419.2 | 10.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,928.2 | 267.1 | 10.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,920.6 | 266.4 | 10.96× faster |
| amin | 3 elements | 1,216.4 | 110.9 | 10.97× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,754.2 | 337.9 | 11.11× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,328.8 | 564.8 | 11.21× faster |
| sum | 3 elements | 1,241.4 | 110.3 | 11.25× faster |
| amax | 3 elements | 1,227.2 | 108.8 | 11.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,924.9 | 258.6 | 11.31× faster |
| unravel index | 1,024 elements | 15,580.1 | 1,366.7 | 11.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,420.5 | 1,079.5 | 11.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,410.5 | 1,069.5 | 11.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,150.5 | 1,029.0 | 11.81× faster |
| nansum | 3 elements, finite/NaN | 3,481.5 | 289.1 | 12.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,242.5 | 1,016.0 | 12.05× faster |
| roll | 1,024 elements | 6,232.3 | 506.0 | 12.32× faster |
| mean | 3 elements | 2,222.4 | 180.4 | 12.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,220.5 | 1,071.5 | 12.34× faster |
| integer remainder | 1,024 elements, int64 | 8,344.0 | 673.2 | 12.39× faster |
| integer mod | 1,024 elements, int64 | 8,344.9 | 672.7 | 12.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,332.5 | 1,066.0 | 12.51× faster |
| tile | 3 elements | 2,438.6 | 191.6 | 12.73× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,478.7 | 659.0 | 12.87× faster |
| linalg.norm | 3 elements | 1,034.1 | 79.4 | 13.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,566.1 | 4,723.6 | 13.03× faster |
| 3D vector length (norm) | pre-existing rows | 1,043.4 | 79.6 | 13.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,338.0 | 1,016.0 | 13.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,088.1 | 20,648.2 | 13.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,645.4 | 4,679.6 | 13.17× faster |
| integer floor divide | 1,024 elements, int64 | 8,312.9 | 629.7 | 13.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,638.5 | 4,666.6 | 13.21× faster |
| unique: axis=0, return counts | 512 × 2 | 195,583.4 | 14,756.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,399.5 | 1,010.5 | 13.26× faster |
| 2D vector length (norm) | pre-existing rows | 1,040.9 | 78.3 | 13.29× faster |
| 3D vector squared distance | pre-existing rows | 982.1 | 73.8 | 13.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,890.5 | 366.0 | 13.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,839.5 | 4,753.9 | 13.43× faster |
| squared distance | 3 elements | 992.1 | 73.8 | 13.44× faster |
| all | 3 elements | 1,645.7 | 122.3 | 13.46× faster |
| argwhere | 3 elements | 1,966.9 | 146.1 | 13.46× faster |
| operator.floordiv | 1,024 elements | 8,493.3 | 630.4 | 13.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,979.5 | 1,183.5 | 13.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,941.1 | 4,661.6 | 13.50× faster |
| distance | 3 elements | 1,529.1 | 112.9 | 13.54× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,919.1 | 4,717.6 | 13.55× faster |
| random.seed | seed value | 1,378.7 | 101.6 | 13.57× faster |
| Output reuse: any | 512 × 3, float64 | 7,627.7 | 562.0 | 13.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,955.1 | 4,707.4 | 13.59× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,028.5 | 4,689.5 | 13.65× faster |
| 2D vector squared distance | pre-existing rows | 986.0 | 72.1 | 13.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,047.2 | 4,651.1 | 13.77× faster |
| 3D vector distance | pre-existing rows | 1,561.5 | 113.0 | 13.82× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 30,612.0 | 2,206.5 | 13.87× faster |
| 2D vector distance | pre-existing rows | 1,551.2 | 111.4 | 13.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,430.0 | 2,326.0 | 13.94× faster |
| unique: axis=0, return index | 512 × 2 | 204,889.6 | 14,658.4 | 13.98× faster |
| normalize | 3 elements | 1,774.5 | 124.4 | 14.26× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,825.7 | 4,796.9 | 14.35× faster |
| Output reuse: mean | 8 × 3, float64 | 3,865.0 | 269.1 | 14.36× faster |
| random.randint | 3 elements | 4,007.9 | 277.6 | 14.44× faster |
| 2D vector normalization | pre-existing rows | 1,757.7 | 121.5 | 14.47× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,854.6 | 196.9 | 14.50× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,712.5 | 1,977.5 | 14.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,698.5 | 323.0 | 14.55× faster |
| 3D vector normalization | pre-existing rows | 1,800.5 | 123.3 | 14.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,448.1 | 166.4 | 14.71× faster |
| roll | 3 elements | 5,555.5 | 373.1 | 14.89× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,465.4 | 4,650.1 | 14.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,747.0 | 1,912.5 | 15.03× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,133.2 | 15,120.8 | 15.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,864.0 | 250.5 | 15.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,008.0 | 768.0 | 15.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,950.0 | 762.5 | 15.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,918.0 | 249.0 | 15.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,057.5 | 763.5 | 15.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,813.8 | 4,630.2 | 15.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,766.0 | 736.0 | 15.99× faster |
| linspace | 3 elements | 4,145.7 | 255.5 | 16.23× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,051.5 | 188.0 | 16.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,128.0 | 250.0 | 16.51× faster |
| Output reuse: var | 8 × 3, float64 | 9,580.0 | 575.1 | 16.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,900.0 | 772.5 | 16.70× faster |
| Output reuse: std | 8 × 3, float64 | 10,132.6 | 601.4 | 16.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,595.0 | 745.5 | 16.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,393.1 | 3,653.4 | 17.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,518.5 | 3,620.0 | 17.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,592.0 | 265.7 | 17.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,585.0 | 728.0 | 17.29× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,349.6 | 825.6 | 17.38× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,629.5 | 3,520.8 | 17.50× faster |
| unique: return counts | 8 elements | 8,814.3 | 499.1 | 17.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,609.5 | 709.0 | 17.78× faster |
| unique | 1,024 elements | 10,214.6 | 573.1 | 17.82× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,490.7 | 3,495.9 | 17.88× faster |
| nanmax | 3 elements, finite/NaN | 2,498.4 | 138.0 | 18.10× faster |
| Arguments: unique equal nan | 8 elements | 8,527.0 | 468.2 | 18.21× faster |
| nanmin | 3 elements, finite/NaN | 2,567.7 | 135.5 | 18.95× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,300.0 | 1,227.5 | 19.80× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,904.0 | 2,907.8 | 20.26× faster |
| Array protocol: contains | 3 int64 elements | 1,379.8 | 68.0 | 20.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,951.0 | 1,216.0 | 20.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,549.5 | 511.0 | 20.64× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,881.6 | 464.5 | 21.27× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,574.0 | 811.0 | 21.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,156.5 | 512.0 | 21.79× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,632.2 | 476.4 | 22.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,159.5 | 498.5 | 22.39× faster |
| Arguments: var correction | 8 × 3, float64 | 9,706.9 | 433.5 | 22.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,688.5 | 470.5 | 22.72× faster |
| Arguments: unique options | 8 elements | 17,686.1 | 771.9 | 22.91× faster |
| Arguments: std correction | 8 × 3, float64 | 10,213.0 | 431.4 | 23.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,731.1 | 411.0 | 23.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,394.1 | 424.8 | 24.47× faster |
| in-place mod | 1,024 elements | 9,044.5 | 360.0 | 25.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,780.0 | 508.0 | 25.16× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,962.0 | 495.0 | 26.19× faster |
| unique | 3 elements | 7,173.0 | 270.7 | 26.50× faster |
| isclose | 3 elements | 13,241.9 | 499.7 | 26.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,411.5 | 529.0 | 27.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,941.5 | 541.0 | 27.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,621.4 | 2,003.6 | 29.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,915.7 | 2,003.7 | 29.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,081.5 | 1,941.3 | 30.43× faster |
| std | 3 elements | 9,765.2 | 287.9 | 33.92× faster |
| allclose | 3 elements | 15,400.1 | 351.0 | 43.87× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,024.7 | 882.6 | 47.61× faster |
| unique: axis=0, return index | 8 × 2 | 32,026.7 | 665.9 | 48.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,776.6 | 916.5 | 55.40× faster |
| unique: axis=0, return counts | 8 × 2 | 38,354.9 | 687.0 | 55.83× faster |
| 3D vector cross product | pre-existing rows | 14,617.1 | 130.4 | 112.09× faster |
| cross | 3 elements | 14,736.1 | 128.4 | 114.77× faster |
| Array protocol: repr | 3 int64 elements | 19,445.2 | 105.6 | 184.14× faster |
| coplanar | 4 points | 19,808.6 | 67.9 | 291.73× faster |
| coplanar | 1,024 points | 1,083,995.0 | 2,327.4 | 465.75× faster |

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
