# nvarray full benchmark (x86_64, linux)

**2026-12-16 05:18 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.06× faster** · Average nvarray vs NumPy: **5.03× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 218.4 | 262.1 | 1.20× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.7 | 87.7 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.6 | 87.2 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.0 | 85.5 | 1.04× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,014.5 | 1,037.6 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 47.2 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 47.2 | 47.1 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,024.0 | 24,909.6 | 1.00× faster |
| divmod | 1,024 elements | 10,179.0 | 10,124.6 | 1.01× faster |
| asarray | 1,024 elements | 87.2 | 85.9 | 1.02× faster |
| Array method: astype | 1,024 elements | 787.2 | 769.8 | 1.02× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,048.7 | 1,018.1 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,165.3 | 60,694.4 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,794.6 | 3,586.4 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,668.1 | 21,361.4 | 1.06× faster |
| fmin.different | 1,024 elements | 719.8 | 670.4 | 1.07× faster |
| fmin | 1,024 elements | 772.3 | 716.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,495.8 | 65,279.1 | 1.08× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,227.7 | 1,128.8 | 1.09× faster |
| in-place mod | 1,024 elements | 9,078.0 | 8,346.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,719.7 | 2,485.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,886.0 | 12,657.4 | 1.10× faster |
| pow | 3 elements | 412.6 | 374.1 | 1.10× faster |
| power | 3 elements | 415.3 | 375.6 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,711.8 | 15,852.8 | 1.12× faster |
| Array method: tolist | 3 elements | 125.6 | 111.2 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.8 | 121.8 | 1.13× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,364.4 | 2,087.9 | 1.13× faster |
| sign | 1,024 elements | 1,189.7 | 1,045.8 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.8 | 125.5 | 1.14× faster |
| floor divide | 1,024 elements | 9,006.6 | 7,904.4 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 853.0 | 748.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 139.4 | 121.5 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 139.9 | 121.9 | 1.15× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.5 | 770.0 | 1.15× faster |
| integer minimum | 1,024 elements, int64 | 666.8 | 579.1 | 1.15× faster |
| Array method: transpose | 1,024 elements | 233.9 | 202.8 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 287.3 | 248.6 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 142.5 | 123.0 | 1.16× faster |
| add | 1,024 elements | 769.7 | 664.3 | 1.16× faster |
| Array method: reshape | 1,024 elements | 207.3 | 178.6 | 1.16× faster |
| multiply | 1,024 elements | 641.2 | 548.8 | 1.17× faster |
| integer maximum | 1,024 elements, int64 | 674.0 | 576.3 | 1.17× faster |
| Array method: transpose | 3 elements | 235.3 | 200.9 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.3 | 150.6 | 1.18× faster |
| trunc | 3 elements | 375.1 | 315.8 | 1.19× faster |
| Array method: tobytes | 3 elements | 109.8 | 92.3 | 1.19× faster |
| isnan | 1,024 elements | 569.6 | 476.5 | 1.20× faster |
| in-place power | 1,024 elements | 800.5 | 667.0 | 1.20× faster |
| square | 3 elements | 369.9 | 306.1 | 1.21× faster |
| around.decimals | 1,024 elements | 3,653.1 | 2,987.5 | 1.22× faster |
| fmax | 1,024 elements | 772.4 | 631.5 | 1.22× faster |
| Output reuse: invert | 512 × 3, int64 | 654.0 | 529.1 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,388.7 | 1,120.0 | 1.24× faster |
| round.decimals | 1,024 elements | 3,683.2 | 2,965.0 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.5 | 319.5 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,608.9 | 1,277.7 | 1.26× faster |
| logical not | 1,024 elements | 1,065.8 | 845.1 | 1.26× faster |
| floor divide | 3 elements | 395.3 | 311.9 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,490.9 | 9,845.6 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,161.3 | 2,485.0 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,075.2 | 51,613.7 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,235.1 | 45,389.9 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,354.6 | 1,046.7 | 1.29× faster |
| square | 1,024 elements | 629.4 | 483.7 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.5 | 689.5 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,563.0 | 9,616.0 | 1.31× faster |
| integer true divide | 1,024 elements, int64 | 2,337.5 | 1,787.1 | 1.31× faster |
| Array method: reshape | 3 elements | 207.1 | 158.2 | 1.31× faster |
| divide | 1,024 elements | 941.2 | 717.7 | 1.31× faster |
| true divide | 1,024 elements | 945.8 | 717.9 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 385.7 | 290.3 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.5 | 117.4 | 1.33× faster |
| Output reuse: trunc | 8 × 3, float64 | 389.7 | 288.9 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 766.8 | 567.8 | 1.35× faster |
| Array method: ravel | 3 elements | 138.8 | 102.7 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.1 | 117.8 | 1.36× faster |
| Array method: ravel | 1,024 elements | 139.5 | 102.6 | 1.36× faster |
| sqrt | 1,024 elements | 1,178.7 | 862.4 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 773.3 | 562.8 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,508.2 | 9,075.8 | 1.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,452.4 | 1,776.4 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 930.0 | 673.5 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,445.0 | 1,045.4 | 1.38× faster |
| hypot | 1,024 elements | 9,095.7 | 6,523.5 | 1.39× faster |
| Output reuse: isnan | 512 × 3, float64 | 631.7 | 449.7 | 1.40× faster |
| integer operator.add | 1,024 elements, int64 | 685.4 | 487.8 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,480.1 | 1,053.2 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 994.5 | 707.5 | 1.41× faster |
| Output reuse: cos | 8 × 3, float64 | 523.7 | 369.9 | 1.42× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.6 | 330.1 | 1.42× faster |
| isfinite | 1,024 elements | 616.9 | 434.3 | 1.42× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.1 | 328.0 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 239.6 | 168.3 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 525.9 | 369.4 | 1.42× faster |
| Output reuse: square | 512 × 3, float64 | 793.4 | 555.4 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 702.8 | 491.4 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,945.9 | 1,351.7 | 1.44× faster |
| float64 | scalar 3 | 132.0 | 91.6 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 962.0 | 667.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,828.5 | 1,255.0 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,662.5 | 1,137.5 | 1.46× faster |
| float64 | scalar 1,024 | 132.0 | 90.2 | 1.46× faster |
| floor | 1,024 elements | 620.1 | 423.5 | 1.46× faster |
| ceil | 1,024 elements | 620.1 | 423.1 | 1.47× faster |
| iterable | 1,024 elements | 124.5 | 84.1 | 1.48× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,105.5 | 746.0 | 1.48× faster |
| iterable | 3 elements | 124.7 | 83.7 | 1.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 830.0 | 556.4 | 1.49× faster |
| Output reuse: abs | 512 × 3, float64 | 790.7 | 529.8 | 1.49× faster |
| atleast 1d | 1,024 elements | 244.3 | 163.5 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,029.1 | 683.0 | 1.51× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,284.5 | 848.0 | 1.51× faster |
| atleast 1d | 3 elements | 245.4 | 162.0 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 548.1 | 361.7 | 1.52× faster |
| abs | 1,024 elements | 577.5 | 381.1 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 541.4 | 355.9 | 1.52× faster |
| sqrt out | 512 elements | 802.1 | 526.3 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,415.5 | 926.5 | 1.53× faster |
| frombuffer.writable | 3 elements | 255.5 | 167.1 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 663.6 | 433.6 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 1,044.2 | 681.3 | 1.53× faster |
| integer negative | 1,024 elements, int64 | 515.3 | 333.9 | 1.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,148.0 | 742.8 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,763.6 | 1,786.7 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,801.5 | 1,164.5 | 1.55× faster |
| less | 1,024 elements | 535.5 | 345.5 | 1.55× faster |
| greater equal | 1,024 elements | 537.9 | 346.4 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,333.7 | 3,429.7 | 1.56× faster |
| indices | 32 × 32 | 3,228.2 | 2,071.1 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 843.9 | 540.3 | 1.56× faster |
| absolute | 1,024 elements | 596.3 | 381.1 | 1.56× faster |
| nvarray | 3 elements | 170.2 | 108.7 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 681.9 | 434.6 | 1.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 783.3 | 498.6 | 1.57× faster |
| flip | 3 elements | 411.5 | 259.6 | 1.59× faster |
| flip | 1,024 elements | 410.4 | 258.7 | 1.59× faster |
| integer operator.subtract | 1,024 elements, int64 | 707.6 | 444.3 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 394.2 | 247.4 | 1.59× faster |
| greater | 1,024 elements | 551.5 | 345.1 | 1.60× faster |
| log | 1,024 elements | 6,058.4 | 3,788.4 | 1.60× faster |
| in-place floor divide | 1,024 elements | 2,018.0 | 1,260.5 | 1.60× faster |
| multiply | 3 elements | 369.6 | 230.5 | 1.60× faster |
| normalize | 1,024 elements | 2,795.3 | 1,732.7 | 1.61× faster |
| isinf | 1,024 elements | 590.4 | 365.8 | 1.61× faster |
| trunc | 1,024 elements | 633.1 | 390.6 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,352.9 | 2,065.4 | 1.62× faster |
| zeros | 3 elements | 173.2 | 106.6 | 1.62× faster |
| where(condition): 1d | 8 elements | 371.1 | 228.4 | 1.62× faster |
| empty | 3 elements | 168.1 | 103.4 | 1.63× faster |
| subtract | 1,024 elements | 765.2 | 469.0 | 1.63× faster |
| concatenate | 1,024 elements | 1,063.3 | 650.0 | 1.64× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,115.0 | 11,666.0 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,119.8 | 1,293.0 | 1.64× faster |
| repeat | 1,024 elements | 2,925.0 | 1,766.8 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 504.0 | 303.6 | 1.66× faster |
| subtract | 3 elements | 368.4 | 221.9 | 1.66× faster |
| Output reuse: trunc | 512 × 3, float64 | 786.6 | 472.5 | 1.66× faster |
| Output reuse: clip | 512 × 3, float64 | 2,420.5 | 1,445.9 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,795.8 | 5,251.2 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 933.5 | 557.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,769.5 | 2,845.0 | 1.68× faster |
| rint | 1,024 elements | 634.6 | 378.3 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 503.0 | 299.5 | 1.68× faster |
| Array method: max | 1,024 elements | 681.5 | 405.7 | 1.68× faster |
| var | 1,024 elements | 9,837.0 | 5,852.9 | 1.68× faster |
| integer operator.negative | 1,024 elements, int64 | 551.9 | 328.3 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,443.5 | 2,638.5 | 1.68× faster |
| exp | 1,024 elements | 6,021.0 | 3,573.1 | 1.69× faster |
| add | 3 elements | 370.5 | 218.9 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,194.0 | 10,115.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,568.5 | 922.0 | 1.70× faster |
| array | 3 elements | 319.4 | 187.5 | 1.70× faster |
| ndim | 1,024 elements | 179.6 | 105.4 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,428.0 | 835.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 424.3 | 247.9 | 1.71× faster |
| random.rand | 1,024 elements | 6,219.1 | 3,631.5 | 1.71× faster |
| ndim | 3 elements | 179.0 | 104.4 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,597.5 | 931.5 | 1.71× faster |
| Array method: min | 1,024 elements | 682.8 | 397.0 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 768.4 | 444.5 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,948.0 | 2,856.0 | 1.73× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,289.0 | 744.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,612.5 | 930.5 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 441.1 | 253.6 | 1.74× faster |
| not equal | 1,024 elements | 555.5 | 319.2 | 1.74× faster |
| var | 3 elements | 8,316.7 | 4,773.4 | 1.74× faster |
| bincount | 3 elements | 350.4 | 200.8 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,622.3 | 4,939.5 | 1.75× faster |
| equal | 1,024 elements | 554.1 | 317.2 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,094.5 | 2,911.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 811.0 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,908.0 | 9,611.0 | 1.76× faster |
| signbit | 1,024 elements | 536.9 | 304.4 | 1.76× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,098.0 | 621.5 | 1.77× faster |
| zeros | 1,024 elements | 329.4 | 186.2 | 1.77× faster |
| nvarray | 1,024 elements | 301.9 | 170.6 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 453.2 | 255.6 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,713.0 | 2,657.0 | 1.77× faster |
| empty like | 3 elements | 281.1 | 157.9 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,349.5 | 757.5 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 749.9 | 420.7 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,388.0 | 778.0 | 1.78× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,815.9 | 2,137.8 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,235.5 | 692.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,647.0 | 922.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,140.0 | 2,875.0 | 1.79× faster |
| atleast 2d | 1,024 elements | 464.9 | 259.9 | 1.79× faster |
| Arguments: bincount weights | 8 elements | 500.9 | 280.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,783.0 | 2,670.5 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,487.5 | 830.0 | 1.79× faster |
| Output reuse: signbit | 512 × 3, float64 | 600.2 | 334.7 | 1.79× faster |
| integer add | 1,024 elements, int64 | 673.8 | 374.2 | 1.80× faster |
| size | 3 elements | 218.2 | 121.1 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,852.9 | 1,582.9 | 1.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 931.9 | 517.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,648.0 | 2,023.0 | 1.80× faster |
| size | 1,024 elements | 217.8 | 120.6 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,058.0 | 2,246.0 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 673.0 | 372.4 | 1.81× faster |
| fmax | 3 elements | 428.3 | 236.4 | 1.81× faster |
| fmin | 3 elements | 428.8 | 236.4 | 1.81× faster |
| fabs | 3 elements | 358.7 | 197.7 | 1.81× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.1 | 219.9 | 1.81× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 938.0 | 516.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,391.5 | 12,283.5 | 1.82× faster |
| Array method: flatten | 3 elements | 247.7 | 135.8 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,978.5 | 4,911.0 | 1.83× faster |
| fromiter | 3 elements | 536.4 | 293.3 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,494.5 | 817.0 | 1.83× faster |
| atleast 2d | 3 elements | 465.8 | 253.9 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,564.5 | 12,291.0 | 1.84× faster |
| column stack | 1,024 elements | 2,638.5 | 1,431.3 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,897.5 | 2,111.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.7 | 205.1 | 1.85× faster |
| empty | 1,024 elements | 217.7 | 117.8 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,614.5 | 11,692.5 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.2 | 275.4 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,723.5 | 11,711.5 | 1.85× faster |
| less equal | 1,024 elements | 587.1 | 316.5 | 1.85× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,124.0 | 605.5 | 1.86× faster |
| arcsinh | 3 elements | 403.1 | 217.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,993.0 | 11,293.0 | 1.86× faster |
| Array method: copy | 3 elements | 242.4 | 130.1 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,121.5 | 4,891.5 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.5 | 762.0 | 1.87× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,050.4 | 562.7 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,816.5 | 2,044.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,360.0 | 1,795.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,335.5 | 2,849.5 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,741.5 | 1,463.5 | 1.87× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,067.9 | 569.9 | 1.87× faster |
| negative | 1,024 elements | 570.9 | 304.5 | 1.87× faster |
| sinh | 3 elements | 405.0 | 215.6 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,209.5 | 2,240.5 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.5 | 762.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 945.0 | 502.4 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 664.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,512.0 | 9,249.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 983.5 | 519.0 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.9 | 277.5 | 1.90× faster |
| invert | 1,024 elements | 565.7 | 298.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,495.5 | 2,897.5 | 1.90× faster |
| rint | 3 elements | 359.3 | 189.0 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,498.5 | 788.0 | 1.90× faster |
| Output reuse: log2 | 8 × 3, float64 | 536.9 | 282.0 | 1.90× faster |
| bitwise invert | 1,024 elements | 568.9 | 298.7 | 1.90× faster |
| where | 1,024 elements | 1,705.0 | 894.6 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,377.5 | 1,771.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 562.9 | 295.1 | 1.91× faster |
| Array method: all | 1,024 elements | 1,330.5 | 697.2 | 1.91× faster |
| radians | 3 elements | 328.7 | 171.9 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 285.2 | 149.1 | 1.91× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,328.0 | 693.5 | 1.91× faster |
| Arguments: fromiter count | 8 Python integers | 700.1 | 365.5 | 1.92× faster |
| deg2rad | 3 elements | 328.7 | 171.2 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,562.6 | 2,373.3 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,260.0 | 1,174.0 | 1.93× faster |
| bitwise not | 1,024 elements | 571.7 | 296.5 | 1.93× faster |
| sin out | 8 elements | 426.7 | 220.7 | 1.93× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,277.0 | 1,177.5 | 1.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,311.8 | 1,195.2 | 1.93× faster |
| logical xor | 3 elements | 370.5 | 191.4 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,087.5 | 10,884.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,409.0 | 11,044.5 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,568.0 | 2,354.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,487.5 | 11,070.5 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,248.5 | 1,157.0 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,490.5 | 766.0 | 1.95× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,654.0 | 849.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 1,488.0 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,622.5 | 5,961.3 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,306.5 | 11,439.0 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.5 | 748.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,805.0 | 4,512.0 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 204.1 | 1.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,097.4 | 13,359.4 | 1.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,337.9 | 13,469.8 | 1.96× faster |
| expm1 | 3 elements | 383.3 | 196.0 | 1.96× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.9 | 279.6 | 1.96× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 784.6 | 400.4 | 1.96× faster |
| 2D vector addition | pre-existing rows | 398.5 | 203.3 | 1.96× faster |
| fmin.different | 3 elements | 389.2 | 198.4 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,441.0 | 1,754.0 | 1.96× faster |
| exp | 3 elements | 373.3 | 190.2 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,471.0 | 10,938.5 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,521.5 | 2,302.0 | 1.96× faster |
| 3D vector addition | pre-existing rows | 399.2 | 203.1 | 1.97× faster |
| copy | 3 elements | 425.0 | 216.0 | 1.97× faster |
| log10 | 3 elements | 383.1 | 194.6 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,082.0 | 2,579.5 | 1.97× faster |
| log1p | 3 elements | 380.5 | 193.1 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,024.0 | 4,578.5 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,144.5 | 580.5 | 1.97× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,031.5 | 523.0 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,576.0 | 799.0 | 1.97× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,497.5 | 759.0 | 1.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,068.5 | 541.5 | 1.97× faster |
| integer less equal | 1,024 elements, int64 | 654.4 | 331.3 | 1.98× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,159.0 | 2,104.5 | 1.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,000.6 | 13,654.4 | 1.98× faster |
| arctan2 | 3 elements | 402.6 | 203.5 | 1.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,035.5 | 2,038.5 | 1.98× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 526.0 | 265.5 | 1.98× faster |
| integer less | 1,024 elements, int64 | 655.0 | 330.4 | 1.98× faster |
| degrees | 3 elements | 329.6 | 166.2 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 652.7 | 328.6 | 1.99× faster |
| integer add | 3 elements, int64 | 365.1 | 183.8 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,770.0 | 3,408.0 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,658.0 | 2,344.0 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,111.5 | 2,068.0 | 1.99× faster |
| Output reuse: radians | 8 × 3, float64 | 399.5 | 200.9 | 1.99× faster |
| rad2deg | 3 elements | 329.4 | 165.5 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,203.0 | 2,613.0 | 1.99× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,345.0 | 675.0 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,823.5 | 3,423.5 | 1.99× faster |
| empty like | 1,024 elements | 312.6 | 156.6 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,924.5 | 1,464.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,472.7 | 736.3 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 504.1 | 251.6 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 658.9 | 328.8 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,145.0 | 2,068.0 | 2.00× faster |
| Array method: copy | 1,024 elements | 398.2 | 198.6 | 2.01× faster |
| true divide | 3 elements | 357.6 | 178.3 | 2.01× faster |
| arcsin | 3 elements | 374.3 | 186.6 | 2.01× faster |
| integer operator.invert | 1,024 elements, int64 | 576.8 | 287.4 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 395.8 | 197.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,501.0 | 746.5 | 2.01× faster |
| log2 | 3 elements | 376.4 | 187.1 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,583.5 | 787.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,587.0 | 10,725.0 | 2.01× faster |
| arctan | 3 elements | 374.6 | 186.1 | 2.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 809.9 | 402.1 | 2.01× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,078.0 | 1,527.0 | 2.02× faster |
| log | 3 elements | 371.9 | 184.5 | 2.02× faster |
| logical or | 3 elements | 381.8 | 189.3 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,060.5 | 2,013.0 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 396.6 | 196.6 | 2.02× faster |
| divide | 3 elements | 357.5 | 177.1 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,405.0 | 695.5 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,287.0 | 1,625.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,887.0 | 10,810.5 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 761.1 | 375.7 | 2.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,989.6 | 1,969.1 | 2.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,009.8 | 13,305.1 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,886.0 | 3,391.0 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,068.5 | 2,003.0 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,242.0 | 611.0 | 2.03× faster |
| operator.divmod | 3 elements | 962.8 | 473.6 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 705.5 | 347.0 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,351.5 | 664.5 | 2.03× faster |
| integer multiply | 3 elements, int64 | 364.0 | 178.9 | 2.03× faster |
| signbit | 3 elements | 363.8 | 178.4 | 2.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,639.0 | 2,760.0 | 2.04× faster |
| Array method: flatten | 1,024 elements | 403.7 | 197.4 | 2.05× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.5 | 584.5 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 621.6 | 303.4 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.0 | 575.5 | 2.05× faster |
| Output reuse: greater | 512 × 3, float64 | 818.6 | 399.2 | 2.05× faster |
| Output reuse: concatenate | 8 × 3, float64 | 783.8 | 381.5 | 2.05× faster |
| cumprod | 1,024 elements | 5,204.2 | 2,531.2 | 2.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,049.5 | 1,482.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,408.0 | 2,628.0 | 2.06× faster |
| integer divmod | 3 elements, int64 | 933.5 | 453.1 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,726.5 | 838.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,654.5 | 2,256.5 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,048.0 | 992.5 | 2.06× faster |
| where(condition): 2d | 8 × 2 | 689.7 | 334.2 | 2.06× faster |
| integer mod | 3 elements, int64 | 388.4 | 187.9 | 2.07× faster |
| random.uniform | 1,024 elements | 7,743.7 | 3,744.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,083.0 | 1,490.0 | 2.07× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 712.0 | 344.0 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,373.8 | 663.4 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,449.0 | 1,664.5 | 2.07× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.7 | 285.9 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,218.5 | 1,552.0 | 2.07× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 713.5 | 344.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,442.0 | 5,997.4 | 2.07× faster |
| integer remainder | 3 elements, int64 | 389.1 | 187.3 | 2.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 614.8 | 295.7 | 2.08× faster |
| Output reuse: multiply | 8 × 3, float64 | 609.0 | 292.9 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,898.5 | 913.0 | 2.08× faster |
| integer operator.greater | 1,024 elements, int64 | 678.4 | 326.1 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,370.0 | 656.5 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,170.0 | 10,130.5 | 2.09× faster |
| right shift | 3 elements | 363.7 | 173.9 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 580.5 | 2.09× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,417.5 | 677.0 | 2.09× faster |
| interp.periodic | 1,024 elements | 38,641.0 | 18,427.3 | 2.10× faster |
| diff | 1,024 elements | 2,058.8 | 981.6 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,317.5 | 1,579.5 | 2.10× faster |
| Array method: astype | 3 elements | 309.2 | 147.1 | 2.10× faster |
| take | 1,024 elements | 2,249.7 | 1,069.5 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,457.5 | 10,194.5 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,381.0 | 656.0 | 2.11× faster |
| Arguments: interp period | 512 elements | 16,706.5 | 7,932.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,559.0 | 1,687.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,917.5 | 909.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 362.5 | 171.7 | 2.11× faster |
| frombuffer | 1,024 elements | 252.9 | 119.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,477.0 | 2,105.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,125.0 | 8,517.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,434.5 | 2,081.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,321.0 | 1,557.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,246.5 | 1,520.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 385.4 | 180.4 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 701.2 | 327.8 | 2.14× faster |
| Output reuse: add | 8 × 3, float64 | 651.3 | 304.4 | 2.14× faster |
| integer equal | 1,024 elements, int64 | 580.2 | 271.1 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.5 | 564.0 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 700.6 | 326.5 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,508.0 | 8,623.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,799.0 | 1,769.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,461.5 | 2,076.5 | 2.15× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.4 | 162.6 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,279.0 | 1,525.5 | 2.15× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 423.5 | 197.0 | 2.15× faster |
| frombuffer | 3 elements | 259.1 | 120.5 | 2.15× faster |
| squared distance | 1,024 elements | 1,541.3 | 716.7 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.5 | 548.5 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 700.9 | 325.3 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,327.0 | 1,544.0 | 2.15× faster |
| left shift | 3 elements | 369.2 | 171.3 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.0 | 551.5 | 2.16× faster |
| pow | 1,024 elements | 16,905.7 | 7,829.8 | 2.16× faster |
| power | 1,024 elements | 16,895.2 | 7,820.3 | 2.16× faster |
| isinf | 3 elements | 377.1 | 174.5 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 569.0 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,255.0 | 580.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,635.0 | 2,142.5 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,049.4 | 484.7 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.5 | 552.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,858.0 | 1,318.0 | 2.17× faster |
| bitwise xor | 1,024 elements | 680.4 | 313.5 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.5 | 558.5 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 556.5 | 2.17× faster |
| bitwise and | 1,024 elements | 684.3 | 314.6 | 2.18× faster |
| arcsinh | 1,024 elements | 16,998.9 | 7,813.9 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 543.0 | 2.18× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 425.0 | 195.0 | 2.18× faster |
| concatenate | 3 elements | 578.5 | 265.4 | 2.18× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 432.0 | 198.0 | 2.18× faster |
| bitwise or | 1,024 elements | 675.0 | 309.3 | 2.18× faster |
| isnan | 3 elements | 381.1 | 174.6 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,559.0 | 1,630.5 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,431.5 | 2,488.0 | 2.18× faster |
| log2 | 1,024 elements | 7,382.7 | 3,380.6 | 2.18× faster |
| hypot | 3 elements | 376.8 | 172.5 | 2.18× faster |
| integer operator.multiply | 1,024 elements, int64 | 802.1 | 367.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,095.5 | 1,413.0 | 2.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 430.5 | 196.5 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,348.0 | 1,528.0 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,043.5 | 3,652.5 | 2.20× faster |
| isfinite | 3 elements | 383.2 | 173.9 | 2.20× faster |
| floor | 3 elements | 338.8 | 153.7 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,283.5 | 1,486.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,806.0 | 2,175.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,839.5 | 2,190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,692.0 | 8,448.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.5 | 1,515.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,638.9 | 6,153.8 | 2.22× faster |
| Output reuse: not equal | 512 × 3, float64 | 792.7 | 357.2 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,234.0 | 22,624.0 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.0 | 592.5 | 2.22× faster |
| Arguments: take clip | 512 × 3, float64 | 2,439.5 | 1,097.9 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,740.0 | 2,133.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,914.5 | 1,760.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,849.5 | 8,474.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 656.5 | 295.0 | 2.23× faster |
| argmax | 1,024 elements | 1,135.7 | 510.1 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,468.5 | 22,665.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,041.5 | 8,071.5 | 2.24× faster |
| ceil | 3 elements | 338.9 | 151.4 | 2.24× faster |
| integer abs | 1,024 elements, int64 | 598.5 | 267.3 | 2.24× faster |
| bitwise or | 3 elements | 364.8 | 162.8 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,290.5 | 1,467.5 | 2.24× faster |
| bitwise and | 3 elements | 363.9 | 162.2 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 4,078.9 | 1,816.5 | 2.25× faster |
| integer absolute | 1,024 elements, int64 | 599.4 | 266.9 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,899.5 | 2,181.0 | 2.25× faster |
| copy | 1,024 elements | 633.0 | 281.6 | 2.25× faster |
| full | 1,024 elements | 956.4 | 425.1 | 2.25× faster |
| bitwise xor | 3 elements | 364.3 | 161.9 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,532.5 | 5,568.0 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 801.9 | 355.9 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 437.5 | 194.0 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,826.0 | 1,253.0 | 2.26× faster |
| reshape | 1,024 elements | 630.8 | 279.5 | 2.26× faster |
| divmod | 3 elements | 921.4 | 407.7 | 2.26× faster |
| Output reuse: less | 512 × 3, float64 | 807.0 | 356.7 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,786.5 | 1,231.0 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,344.5 | 593.5 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.0 | 575.0 | 2.27× faster |
| Output reuse: less equal | 512 × 3, float64 | 814.8 | 358.8 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 652.0 | 287.0 | 2.27× faster |
| integer pow | 3 elements, int64 | 365.4 | 160.7 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,734.0 | 1,202.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,314.0 | 1,456.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,671.0 | 7,757.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,793.0 | 1,663.5 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 409.6 | 179.4 | 2.28× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,056.4 | 462.5 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 399.9 | 174.8 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 622.1 | 271.8 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,267.0 | 7,978.5 | 2.29× faster |
| integer power | 3 elements, int64 | 368.7 | 160.9 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,981.0 | 7,405.0 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,290.0 | 562.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,019.5 | 11,322.5 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,360.5 | 592.0 | 2.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,154.5 | 2,241.4 | 2.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,034.5 | 7,406.5 | 2.30× faster |
| integer operator.multiply | 3 elements, int64 | 393.3 | 170.8 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,808.5 | 1,219.5 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,873.5 | 813.5 | 2.30× faster |
| cos | 3 elements | 342.1 | 148.4 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,463.0 | 8,008.0 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.0 | 557.5 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 439.5 | 190.5 | 2.31× faster |
| sqrt out | 8 elements | 371.1 | 160.8 | 2.31× faster |
| sin | 3 elements | 341.8 | 148.1 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,292.5 | 560.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,509.0 | 8,012.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,388.5 | 8,387.5 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.0 | 567.5 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,223.5 | 11,333.5 | 2.31× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,581.0 | 683.0 | 2.31× faster |
| integer operator.add | 3 elements, int64 | 395.7 | 170.9 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,271.0 | 548.5 | 2.32× faster |
| tan | 3 elements | 341.6 | 147.4 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,808.0 | 8,542.5 | 2.32× faster |
| integer operator.equal | 1,024 elements, int64 | 623.9 | 268.7 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,577.0 | 1,969.5 | 2.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,191.7 | 1,369.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,480.9 | 11,337.1 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,406.0 | 10,863.5 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,342.0 | 1,429.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,760.0 | 2,034.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 661.5 | 282.5 | 2.34× faster |
| transpose | 16 × 64 | 359.4 | 153.3 | 2.34× faster |
| copysign | 3 elements | 397.1 | 169.3 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,763.0 | 10,983.5 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 386.4 | 164.7 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,653.0 | 1,557.0 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,423.5 | 606.5 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,805.5 | 769.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,449.0 | 7,842.0 | 2.35× faster |
| arccos | 3 elements | 337.5 | 143.4 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,388.0 | 1,437.5 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 163.5 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,376.0 | 582.5 | 2.36× faster |
| logical and | 3 elements | 381.6 | 161.4 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,099.5 | 1,732.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,669.0 | 1,971.5 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 760.5 | 320.5 | 2.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,898.0 | 1,642.0 | 2.37× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 646.5 | 272.3 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,794.0 | 2,015.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,273.0 | 535.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,278.5 | 1,797.5 | 2.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,986.0 | 7,135.0 | 2.38× faster |
| nonzero | 3 elements | 504.0 | 211.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,247.5 | 523.0 | 2.39× faster |
| operator.floordiv | 3 elements | 412.7 | 172.9 | 2.39× faster |
| integer operator.subtract | 3 elements, int64 | 392.8 | 164.5 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.0 | 533.5 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,849.5 | 1,611.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,881.0 | 2,042.5 | 2.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,032.0 | 7,122.5 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,963.0 | 7,926.5 | 2.39× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,433.0 | 10,628.5 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,917.0 | 7,487.5 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,888.5 | 2,042.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,579.5 | 10,681.5 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.5 | 528.0 | 2.39× faster |
| logical not | 3 elements | 336.3 | 140.4 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,796.5 | 750.0 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 368.0 | 153.6 | 2.40× faster |
| transpose | 1 × 3 | 359.9 | 149.9 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 465.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 902.1 | 375.5 | 2.40× faster |
| arcsin | 1,024 elements | 6,174.5 | 2,570.1 | 2.40× faster |
| integer less equal | 3 elements, int64 | 367.0 | 152.7 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,932.5 | 1,219.5 | 2.40× faster |
| integer not equal | 3 elements, int64 | 366.6 | 152.4 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,269.6 | 942.8 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 375.3 | 155.9 | 2.41× faster |
| Output reuse: sign | 8 × 3, float64 | 403.6 | 167.5 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,362.0 | 1,394.5 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,558.0 | 10,599.0 | 2.41× faster |
| operator.xor | 1,024 elements | 685.4 | 284.2 | 2.41× faster |
| invert | 3 elements | 333.8 | 138.2 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,471.4 | 1,022.8 | 2.42× faster |
| log1p | 1,024 elements | 8,345.7 | 3,453.9 | 2.42× faster |
| integer equal | 3 elements, int64 | 367.2 | 151.8 | 2.42× faster |
| bitwise not | 3 elements | 333.8 | 137.9 | 2.42× faster |
| not equal | 3 elements | 377.9 | 155.7 | 2.43× faster |
| right shift | 1,024 elements | 762.8 | 314.2 | 2.43× faster |
| operator.right shift | 3 elements | 392.7 | 161.5 | 2.43× faster |
| integer less | 3 elements, int64 | 370.6 | 152.4 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,297.5 | 7,106.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,294.0 | 531.5 | 2.43× faster |
| around.decimals | 3 elements | 2,304.4 | 946.5 | 2.43× faster |
| integer greater | 3 elements, int64 | 370.4 | 152.1 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,923.0 | 3,252.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 932.0 | 382.5 | 2.44× faster |
| unravel index | 3 elements | 774.2 | 317.6 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.5 | 451.5 | 2.44× faster |
| maximum | 1,024 elements | 664.1 | 271.8 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 922.2 | 377.4 | 2.44× faster |
| less equal | 3 elements | 378.2 | 154.7 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,757.5 | 3,173.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,381.0 | 564.5 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.4 | 249.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 736.5 | 301.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,887.0 | 1,997.0 | 2.45× faster |
| greater equal | 3 elements | 378.4 | 154.6 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 926.5 | 378.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 740.5 | 302.5 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,111.5 | 7,806.0 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,769.0 | 3,172.0 | 2.45× faster |
| in-place right shift | 1,024 elements | 1,324.5 | 540.5 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,833.0 | 748.0 | 2.45× faster |
| bitwise invert | 3 elements | 333.8 | 136.2 | 2.45× faster |
| arctan | 1,024 elements | 6,213.1 | 2,533.0 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,071.0 | 1,251.0 | 2.45× faster |
| shape | 1,024 elements | 203.0 | 82.6 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,344.5 | 547.0 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 386.3 | 157.0 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.5 | 522.5 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,905.5 | 10,101.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,575.5 | 1,855.0 | 2.47× faster |
| vstack | 1,024 elements | 2,342.1 | 949.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 862.0 | 349.0 | 2.47× faster |
| logical and | 1,024 elements | 1,599.0 | 646.8 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 452.0 | 2.47× faster |
| round.decimals | 3 elements | 2,312.6 | 934.4 | 2.47× faster |
| integer minimum | 3 elements, int64 | 372.8 | 150.6 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,425.0 | 1,787.5 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,029.5 | 10,110.5 | 2.48× faster |
| shape | 3 elements | 203.3 | 82.1 | 2.48× faster |
| integer maximum | 3 elements, int64 | 371.8 | 150.1 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 847.5 | 342.0 | 2.48× faster |
| reshape | 3 elements | 641.7 | 258.8 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 855.0 | 344.0 | 2.49× faster |
| diagonal | 1 × 3 | 603.5 | 242.8 | 2.49× faster |
| less | 3 elements | 380.2 | 152.9 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,481.0 | 9,833.0 | 2.49× faster |
| integer positive | 3 elements, int64 | 328.7 | 132.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,930.0 | 7,192.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,397.0 | 9,379.5 | 2.49× faster |
| positive | 3 elements | 334.8 | 134.2 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,196.5 | 1,280.5 | 2.50× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 683.3 | 273.5 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,242.5 | 9,702.5 | 2.50× faster |
| isscalar | 1,024 elements | 685.8 | 274.4 | 2.50× faster |
| operator.left shift | 3 elements | 398.4 | 159.4 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,232.5 | 492.5 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 383.1 | 153.0 | 2.50× faster |
| equal | 3 elements | 380.6 | 152.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 518.0 | 2.51× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.5 | 513.0 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,694.0 | 1,473.0 | 2.51× faster |
| full like | 1,024 elements | 1,168.0 | 465.6 | 2.51× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,068.5 | 1,223.0 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,034.5 | 2,006.5 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,683.5 | 2,263.5 | 2.51× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.1 | 155.3 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,905.0 | 1,552.5 | 2.52× faster |
| integer operator.not equal | 1,024 elements, int64 | 670.0 | 266.3 | 2.52× faster |
| greater | 3 elements | 385.7 | 153.3 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,341.5 | 3,314.0 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,251.0 | 497.0 | 2.52× faster |
| unique: return counts | 512 elements | 12,095.1 | 4,803.5 | 2.52× faster |
| isscalar | 3 elements | 684.2 | 271.7 | 2.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,076.5 | 824.5 | 2.52× faster |
| Output reuse: sqrt | 8 × 3, float64 | 379.5 | 150.5 | 2.52× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.3 | 150.3 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,867.5 | 1,531.5 | 2.53× faster |
| interp.unordered | 3 elements | 789.0 | 312.3 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,676.0 | 9,366.0 | 2.53× faster |
| copysign | 1,024 elements | 1,249.7 | 494.3 | 2.53× faster |
| maximum | 3 elements | 381.2 | 150.7 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,427.0 | 564.0 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.7 | 155.6 | 2.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,101.2 | 829.9 | 2.53× faster |
| minimum | 3 elements | 381.6 | 150.7 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 910.5 | 359.5 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,420.5 | 1,743.5 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,233.5 | 486.5 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 838.0 | 330.5 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,689.5 | 2,243.5 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,083.0 | 1,215.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,173.5 | 1,250.5 | 2.54× faster |
| result type | 1,024 elements | 184.4 | 72.6 | 2.54× faster |
| sign | 3 elements | 341.9 | 134.6 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,681.0 | 2,235.5 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 386.1 | 151.9 | 2.54× faster |
| result type | 3 elements | 184.3 | 72.5 | 2.54× faster |
| integer abs | 3 elements, int64 | 330.9 | 130.1 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,901.6 | 3,497.8 | 2.54× faster |
| diagonal | 32 × 32 | 618.0 | 242.8 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,694.5 | 2,235.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 884.0 | 347.0 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.2 | 155.1 | 2.55× faster |
| minimum | 1,024 elements | 666.8 | 261.6 | 2.55× faster |
| integer absolute | 3 elements, int64 | 331.9 | 130.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 913.0 | 357.5 | 2.55× faster |
| Output reuse: invert | 8 × 3, int64 | 381.1 | 149.1 | 2.56× faster |
| integer negative | 3 elements, int64 | 348.7 | 136.4 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,093.0 | 1,992.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,322.0 | 516.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,877.0 | 1,122.0 | 2.56× faster |
| random.randint | 1,024 elements | 11,543.4 | 4,499.7 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.0 | 434.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,268.0 | 2,051.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,331.5 | 2,076.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,212.5 | 472.0 | 2.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,905.4 | 741.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,834.0 | 1,102.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,351.5 | 525.5 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,592.0 | 2.58× faster |
| integer operator.absolute | 1,024 elements, int64 | 654.9 | 254.1 | 2.58× faster |
| operator.right shift | 1,024 elements | 776.4 | 301.1 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,377.5 | 1,697.5 | 2.58× faster |
| operator.xor | 3 elements | 401.6 | 155.7 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 498.5 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,361.5 | 1,300.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,948.0 | 1,138.5 | 2.59× faster |
| Output reuse: positive | 8 × 3, float64 | 388.7 | 150.1 | 2.59× faster |
| arange | 1,024 elements | 683.5 | 263.9 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,151.0 | 1,216.0 | 2.59× faster |
| logical xor | 1,024 elements | 1,590.6 | 613.8 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,252.5 | 483.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,274.5 | 2,029.5 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,417.0 | 2,083.0 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,076.5 | 6,948.5 | 2.60× faster |
| Output reuse: negative | 8 × 3, float64 | 391.4 | 150.4 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,419.5 | 1,698.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,834.5 | 1,088.5 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 427.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 975.0 | 374.0 | 2.61× faster |
| interp | 3 elements | 793.3 | 304.3 | 2.61× faster |
| Output reuse: isnan | 8 × 3, float64 | 395.3 | 151.6 | 2.61× faster |
| Output reuse: abs | 8 × 3, float64 | 390.5 | 149.3 | 2.62× faster |
| arange | 3 elements | 354.9 | 135.6 | 2.62× faster |
| squeeze | 1 × 3 | 279.0 | 106.6 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,757.0 | 9,056.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 898.5 | 342.5 | 2.62× faster |
| in-place mod | 3 elements | 874.0 | 333.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,398.0 | 1,675.5 | 2.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,199.5 | 8,062.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 980.5 | 372.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,444.5 | 2,063.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,387.0 | 524.0 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,337.0 | 504.0 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,033.0 | 1,520.0 | 2.65× faster |
| remainder | 3 elements | 389.0 | 146.6 | 2.65× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,354.0 | 510.0 | 2.65× faster |
| integer operator.less equal | 3 elements, int64 | 394.5 | 148.5 | 2.66× faster |
| Output reuse: hypot | 8 × 3, float64 | 807.8 | 303.9 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,427.0 | 2,041.0 | 2.66× faster |
| mod | 3 elements | 389.9 | 146.6 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,121.5 | 9,069.5 | 2.66× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.5 | 149.8 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,404.0 | 2,030.5 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,637.0 | 7,002.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.5 | 406.5 | 2.66× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.5 | 148.0 | 2.67× faster |
| integer operator.not equal | 3 elements, int64 | 394.6 | 147.6 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,778.1 | 4,029.8 | 2.67× faster |
| Output reuse: isfinite | 8 × 3, float64 | 395.6 | 147.9 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,204.5 | 9,420.0 | 2.68× faster |
| integer operator.greater equal | 3 elements, int64 | 395.0 | 147.4 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,345.5 | 502.0 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 492.4 | 183.6 | 2.68× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,008.5 | 748.9 | 2.68× faster |
| integer operator.equal | 3 elements, int64 | 394.3 | 147.0 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,477.0 | 2,041.0 | 2.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,244.2 | 3,442.2 | 2.69× faster |
| sqrt | 3 elements | 327.8 | 121.9 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,006.0 | 1,861.0 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 671.5 | 249.5 | 2.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,417.5 | 526.0 | 2.69× faster |
| integer operator.less | 3 elements, int64 | 397.8 | 147.6 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,484.0 | 2,033.5 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 407.6 | 151.1 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,363.0 | 1,246.5 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,837.1 | 4,756.9 | 2.70× faster |
| integer operator.greater | 3 elements, int64 | 394.5 | 146.0 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,793.0 | 6,952.5 | 2.70× faster |
| where(condition): 2d | 512 × 2 | 5,467.5 | 2,022.1 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 407.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,929.0 | 1,822.0 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,322.0 | 488.5 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.5 | 402.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 409.5 | 2.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,393.5 | 513.5 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.5 | 400.0 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 403.0 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.5 | 411.5 | 2.72× faster |
| frombuffer.offset | 3 elements | 497.0 | 183.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,307.0 | 480.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,320.5 | 1,220.5 | 2.72× faster |
| sort | 3 elements, non-monotonic | 771.4 | 283.5 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,091.0 | 4,809.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,377.0 | 2,340.5 | 2.72× faster |
| dot | 1,024 elements | 634.9 | 233.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 404.5 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,015.5 | 4,766.0 | 2.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,064.0 | 389.6 | 2.73× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,078.6 | 394.9 | 2.73× faster |
| matmul | 1,024 elements | 896.6 | 327.4 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,304.0 | 476.0 | 2.74× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,475.5 | 537.8 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,521.5 | 8,565.0 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 403.5 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,912.5 | 1,422.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.0 | 400.0 | 2.75× faster |
| arccos | 1,024 elements | 6,328.4 | 2,298.9 | 2.75× faster |
| count nonzero | 3 elements | 268.2 | 97.4 | 2.75× faster |
| diag | 3 elements | 973.6 | 352.4 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,419.5 | 1,237.0 | 2.76× faster |
| integer operator.positive | 3 elements, int64 | 348.6 | 126.1 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,500.0 | 542.3 | 2.77× faster |
| negative | 3 elements | 344.2 | 124.4 | 2.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,497.8 | 541.2 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,344.0 | 485.5 | 2.77× faster |
| integer operator.invert | 3 elements, int64 | 353.8 | 127.8 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,275.5 | 2.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,444.5 | 4,491.9 | 2.77× faster |
| vecdot | 1,024 elements | 783.4 | 282.6 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,382.0 | 498.5 | 2.77× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,013.3 | 365.3 | 2.77× faster |
| integer positive | 1,024 elements, int64 | 571.6 | 206.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,489.0 | 1,257.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,396.0 | 2,304.0 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 451.5 | 2.78× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,630.5 | 5,625.0 | 2.78× faster |
| 2D vector unary plus | pre-existing rows | 354.8 | 127.6 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,010.5 | 2,880.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,285.5 | 2,259.0 | 2.78× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,529.1 | 548.7 | 2.79× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,535.4 | 3,417.1 | 2.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,017.0 | 5,380.0 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,437.5 | 514.5 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,337.5 | 478.5 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,287.5 | 460.5 | 2.80× faster |
| integer true divide | 3 elements, int64 | 806.8 | 288.5 | 2.80× faster |
| integer divide | 3 elements, int64 | 805.0 | 287.8 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,226.0 | 1,152.1 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,781.5 | 8,487.0 | 2.80× faster |
| fliplr | 3 elements | 345.3 | 123.2 | 2.80× faster |
| column stack | 3 elements | 1,603.1 | 571.9 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 343.0 | 122.1 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,327.5 | 472.5 | 2.81× faster |
| left shift | 1,024 elements | 686.1 | 244.2 | 2.81× faster |
| array equiv | 1,024 elements | 1,986.3 | 706.9 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 354.9 | 126.1 | 2.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,870.5 | 1,375.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,225.0 | 435.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,390.0 | 493.0 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,177.2 | 416.9 | 2.82× faster |
| fliplr | 1,024 elements | 345.9 | 122.3 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 351.2 | 124.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,748.0 | 1,321.0 | 2.84× faster |
| ones | 1,024 elements | 1,084.9 | 382.3 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,468.0 | 2,983.5 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.5 | 422.5 | 2.84× faster |
| Output reuse: sign | 512 × 3, float64 | 1,720.5 | 605.3 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.5 | 386.0 | 2.84× faster |
| absolute | 3 elements | 343.5 | 120.8 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.0 | 433.0 | 2.85× faster |
| argwhere | 1,024 elements | 5,367.5 | 1,886.2 | 2.85× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 674.5 | 237.0 | 2.85× faster |
| vstack | 3 elements | 1,790.8 | 629.1 | 2.85× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 689.0 | 242.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 384.0 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 343.3 | 120.4 | 2.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,172.2 | 761.7 | 2.85× faster |
| abs | 3 elements | 344.4 | 120.7 | 2.85× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,155.8 | 1,104.3 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 369.1 | 129.1 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,381.0 | 1,528.5 | 2.87× faster |
| Output reuse: clip | 8 × 3, float64 | 1,791.5 | 623.8 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,370.5 | 1,520.5 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,528.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,424.5 | 1,533.5 | 2.89× faster |
| expm1 | 1,024 elements | 7,463.6 | 2,582.6 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,206.0 | 1,453.0 | 2.89× faster |
| Arguments: index range | 512 × 3, float64 | 27,041.7 | 9,335.3 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,620.0 | 1,594.5 | 2.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,925.4 | 664.3 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.5 | 371.5 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,260.5 | 434.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,559.5 | 1,225.5 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,669.5 | 1,607.5 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,464.0 | 1,536.0 | 2.91× faster |
| operator.matmul | 1,024 elements | 857.2 | 294.4 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.0 | 451.5 | 2.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,304.0 | 6,280.0 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 375.5 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,132.0 | 1,074.0 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.5 | 422.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,190.0 | 407.5 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,464.0 | 1,528.5 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,245.5 | 1,449.5 | 2.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,301.5 | 6,242.5 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,542.5 | 2,231.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,534.0 | 2.93× faster |
| Array protocol: contains | 1,024 int64 elements | 1,672.2 | 570.0 | 2.93× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,644.0 | 5,331.5 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,998.5 | 1,361.5 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,587.0 | 1,561.5 | 2.94× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,294.8 | 3,163.2 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.5 | 407.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,938.0 | 5,073.5 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 373.0 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,414.0 | 479.5 | 2.95× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,037.5 | 690.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,387.5 | 2,164.5 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,706.5 | 1,255.0 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 421.5 | 2.96× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 627.0 | 212.0 | 2.96× faster |
| ptp | 1,024 elements | 2,329.7 | 787.6 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,063.6 | 359.5 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,744.5 | 1,265.5 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,740.5 | 1,263.5 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.0 | 1,546.0 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,168.6 | 732.5 | 2.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,183.2 | 736.7 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.5 | 418.0 | 2.97× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,626.5 | 1,222.5 | 2.97× faster |
| diag | 32 elements | 1,324.1 | 446.3 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,923.5 | 1,321.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.5 | 426.5 | 2.97× faster |
| broadcast arrays | 3 elements | 1,069.6 | 359.9 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 435.0 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,630.5 | 1,556.5 | 2.97× faster |
| isneginf | 1,024 elements | 1,716.4 | 576.9 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,858.5 | 1,296.0 | 2.98× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 725.0 | 243.5 | 2.98× faster |
| Array method: prod | 3 elements | 625.9 | 210.2 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.5 | 439.0 | 2.98× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,440.2 | 482.4 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.5 | 434.5 | 2.99× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,022.6 | 341.8 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.0 | 422.0 | 3.00× faster |
| flatnonzero | 3 elements | 893.0 | 297.9 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,356.0 | 452.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 684.0 | 228.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 1,520.5 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,125.0 | 1,041.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,441.0 | 480.0 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,523.2 | 840.1 | 3.00× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,423.9 | 807.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,842.0 | 1,279.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,554.0 | 1,515.5 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.5 | 410.0 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 436.0 | 3.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,001.4 | 4,977.2 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,279.0 | 1,418.5 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,023.0 | 1,664.5 | 3.02× faster |
| argmin | 1,024 elements | 1,128.6 | 373.2 | 3.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,872.2 | 618.8 | 3.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,004.9 | 332.0 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 404.0 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.0 | 1,245.0 | 3.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 984.0 | 324.5 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,611.0 | 1,520.5 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 682.5 | 225.0 | 3.03× faster |
| linspace: endpoint=False | 512 samples | 4,674.8 | 1,540.7 | 3.03× faster |
| random.rand | 3 elements | 532.2 | 175.0 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,777.5 | 1,241.5 | 3.04× faster |
| in-place floor divide | 3 elements | 919.0 | 301.5 | 3.05× faster |
| array equiv | 3 elements | 1,476.4 | 484.3 | 3.05× faster |
| eye | 2 × 2 | 1,012.9 | 331.9 | 3.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,872.5 | 5,846.0 | 3.06× faster |
| array equal | 1,024 elements | 1,708.6 | 558.1 | 3.06× faster |
| inner | 1,024 elements | 874.3 | 285.4 | 3.06× faster |
| bool | scalar 1,024 | 255.2 | 83.3 | 3.06× faster |
| integer operator.true divide | 3 elements, int64 | 853.6 | 278.4 | 3.07× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 714.5 | 233.0 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,996.5 | 5,868.0 | 3.07× faster |
| bool | scalar 3 | 256.1 | 83.5 | 3.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,419.0 | 462.5 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,608.5 | 1,502.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,825.5 | 1,245.5 | 3.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,286.2 | 418.2 | 3.08× faster |
| nanmin | 1,024 elements, finite/NaN | 2,737.4 | 889.3 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,638.5 | 4,430.1 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,035.5 | 1,310.5 | 3.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,688.0 | 7,039.5 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,347.0 | 436.0 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 431.0 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 5,534.0 | 1,789.6 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,384.0 | 447.5 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.0 | 1,225.0 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,695.5 | 7,008.5 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.5 | 424.5 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,001.5 | 1,615.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,448.0 | 1,435.0 | 3.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 623.4 | 200.3 | 3.11× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,881.2 | 925.3 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,412.0 | 6,872.0 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.0 | 413.5 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 653.0 | 209.4 | 3.12× faster |
| Arguments: take clip | 8 × 3, float64 | 1,029.4 | 330.1 | 3.12× faster |
| linspace: dtype=bool | 512 samples | 6,191.9 | 1,985.5 | 3.12× faster |
| array equal | 3 elements | 1,218.5 | 389.1 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,747.5 | 1,516.0 | 3.13× faster |
| squared length | 1,024 elements | 714.8 | 227.2 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,507.0 | 1,114.0 | 3.15× faster |
| Arguments: searchsorted right | 512 elements | 955.3 | 303.4 | 3.15× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 414.0 | 3.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 670.7 | 212.9 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,932.5 | 1,247.5 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,612.0 | 1,462.5 | 3.15× faster |
| Output reuse: round | 512 × 3, float64 | 1,419.9 | 450.0 | 3.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,954.0 | 1,252.5 | 3.16× faster |
| log10 | 1,024 elements | 9,326.9 | 2,952.3 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,495.0 | 1,421.0 | 3.16× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 361.7 | 114.3 | 3.16× faster |
| linspace: dtype=int64 | 512 samples | 7,210.1 | 2,278.0 | 3.17× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 749.0 | 236.5 | 3.17× faster |
| 2D vector negation | pre-existing rows | 363.2 | 114.5 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,402.5 | 442.0 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,701.0 | 1,166.0 | 3.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,324.5 | 417.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,467.5 | 462.0 | 3.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,264.0 | 6,989.5 | 3.19× faster |
| diff | 3 elements | 1,658.2 | 520.2 | 3.19× faster |
| Array method: sum | 1,024 elements | 738.0 | 231.5 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,354.0 | 424.0 | 3.19× faster |
| eye | 32 × 32 | 1,400.0 | 438.1 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,035.0 | 1,574.5 | 3.20× faster |
| operator.left shift | 1,024 elements | 715.0 | 223.1 | 3.20× faster |
| in-place power | 3 elements | 443.5 | 138.0 | 3.21× faster |
| hstack | 1,024 elements | 1,931.8 | 601.0 | 3.21× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,266.4 | 2,258.6 | 3.22× faster |
| integer operator.positive | 1,024 elements, int64 | 610.1 | 189.6 | 3.22× faster |
| Arguments: unique equal nan | 512 elements | 10,933.9 | 3,393.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,355.0 | 420.5 | 3.22× faster |
| Array method: max | 3 elements | 518.4 | 160.8 | 3.22× faster |
| 3D vector negation | pre-existing rows | 363.7 | 112.7 | 3.23× faster |
| stack | 1,024 elements | 2,614.9 | 810.1 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,499.5 | 464.5 | 3.23× faster |
| Array method: prod | 1,024 elements | 1,698.9 | 526.0 | 3.23× faster |
| trace | 32 × 32 | 994.0 | 307.7 | 3.23× faster |
| in-place left shift | 1,024 elements | 1,204.5 | 372.0 | 3.24× faster |
| Output reuse: fmax | 8 × 3, float64 | 658.8 | 203.2 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,379.0 | 425.0 | 3.24× faster |
| Output reuse: cos | 512 × 3, float64 | 10,668.8 | 3,280.3 | 3.25× faster |
| ix  | 1,024 elements | 1,982.9 | 608.2 | 3.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,830.2 | 561.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,965.0 | 1,520.0 | 3.27× faster |
| isposinf | 1,024 elements | 2,145.2 | 656.7 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,452.5 | 443.5 | 3.28× faster |
| take | 3 elements | 836.1 | 255.2 | 3.28× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,389.9 | 423.7 | 3.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,997.5 | 1,218.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,202.0 | 3.29× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,379.2 | 419.3 | 3.29× faster |
| moveaxis | 16 × 64 | 2,081.7 | 632.6 | 3.29× faster |
| moveaxis | 1 × 3 | 2,079.2 | 631.5 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,960.0 | 1,202.5 | 3.29× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,518.5 | 460.0 | 3.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,325.9 | 7,968.8 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,851.0 | 1,165.0 | 3.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.5 | 414.5 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,915.0 | 1,182.0 | 3.31× faster |
| ix  | 3 elements | 1,949.6 | 588.0 | 3.32× faster |
| all | 1,024 elements | 2,080.7 | 627.4 | 3.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 627.7 | 188.3 | 3.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,912.4 | 573.3 | 3.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,968.8 | 889.4 | 3.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,060.5 | 1,216.0 | 3.34× faster |
| cumsum | 1,024 elements | 3,912.8 | 1,170.8 | 3.34× faster |
| distance | 1,024 elements | 2,337.8 | 699.4 | 3.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,969.0 | 1,185.5 | 3.35× faster |
| ones like | 1,024 elements | 1,399.6 | 417.8 | 3.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 698.9 | 208.6 | 3.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 627.8 | 187.2 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,565.5 | 3,441.8 | 3.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,425.0 | 424.0 | 3.36× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 23,777.0 | 7,067.5 | 3.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.0 | 413.5 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 888.3 | 263.4 | 3.37× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,626.5 | 4,039.0 | 3.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,055.0 | 312.5 | 3.38× faster |
| Array method: min | 3 elements | 543.8 | 160.8 | 3.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,399.0 | 413.0 | 3.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,696.2 | 1,091.1 | 3.39× faster |
| trace | 1 × 3 | 975.5 | 287.4 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,810.5 | 1,120.5 | 3.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,993.5 | 880.0 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,506.5 | 5,436.5 | 3.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,139.0 | 1,803.0 | 3.40× faster |
| Output reuse: stack | 8 × 3, float64 | 2,242.3 | 655.3 | 3.42× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,488.5 | 435.0 | 3.42× faster |
| nanmax | 1,024 elements, finite/NaN | 2,777.5 | 811.4 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,013.0 | 1,172.0 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,864.0 | 1,419.0 | 3.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,235.7 | 941.2 | 3.44× faster |
| Array method: any | 3 elements | 1,105.5 | 320.8 | 3.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,147.0 | 1,778.0 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,874.0 | 1,407.0 | 3.46× faster |
| rollaxis | 16 × 64 | 618.4 | 178.4 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,165.0 | 1,778.0 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,438.5 | 414.5 | 3.47× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,291.5 | 372.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,369.0 | 963.5 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,882.8 | 1,109.3 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,523.5 | 1,862.5 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 2,210.5 | 630.6 | 3.51× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,399.5 | 399.0 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 827.6 | 235.5 | 3.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,665.0 | 1,042.0 | 3.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,630.5 | 1,315.0 | 3.52× faster |
| cross | 1,024 × 3 | 22,812.3 | 6,476.6 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,636.5 | 1,312.5 | 3.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,418.5 | 401.0 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,428.0 | 403.5 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,632.5 | 3,565.5 | 3.54× faster |
| intp | scalar 1,024 | 289.5 | 81.7 | 3.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,437.0 | 1,252.0 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 923.5 | 260.4 | 3.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,062.5 | 299.5 | 3.55× faster |
| int64 | scalar 1,024 | 289.7 | 81.6 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 823.4 | 231.9 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,160.0 | 5,677.0 | 3.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,732.5 | 7,802.5 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,584.0 | 6,072.0 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,209.5 | 5,403.0 | 3.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,017.0 | 5,625.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,621.5 | 1,298.0 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,407.5 | 6,011.5 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,685.5 | 1,315.5 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,539.5 | 1,274.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,359.5 | 381.5 | 3.56× faster |
| sin | 1,024 elements | 6,806.8 | 1,909.7 | 3.56× faster |
| intp | scalar 3 | 289.8 | 81.3 | 3.56× faster |
| sin out | 512 elements | 4,028.6 | 1,130.1 | 3.56× faster |
| rollaxis | 1 × 3 | 620.3 | 173.8 | 3.57× faster |
| logical or | 1,024 elements | 1,602.3 | 448.5 | 3.57× faster |
| int64 | scalar 3 | 290.0 | 81.1 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,185.0 | 331.0 | 3.58× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,293.0 | 361.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,675.5 | 3,255.5 | 3.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,567.3 | 715.7 | 3.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 677.9 | 188.4 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,006.0 | 1,388.5 | 3.61× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,711.1 | 2,691.6 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,209.6 | 889.2 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,565.5 | 987.5 | 3.61× faster |
| Output reuse: not equal | 8 × 3, float64 | 610.0 | 168.9 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,147.5 | 594.5 | 3.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,592.0 | 1,270.5 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,079.0 | 3,337.5 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,077.0 | 6,097.0 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,755.0 | 1,036.8 | 3.62× faster |
| Output reuse: less | 8 × 3, float64 | 605.6 | 167.2 | 3.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,384.1 | 381.7 | 3.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,389.6 | 382.8 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 330.5 | 3.63× faster |
| Arguments: fromiter count | 512 Python integers | 10,291.4 | 2,831.3 | 3.63× faster |
| ravel multi index | 3 elements | 961.2 | 264.4 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,781.5 | 3,512.0 | 3.64× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,383.0 | 379.5 | 3.64× faster |
| linspace: retstep=True | 512 samples | 5,230.8 | 1,433.7 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,677.5 | 1,554.5 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,655.0 | 1,274.0 | 3.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,653.5 | 1,272.5 | 3.66× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,325.5 | 909.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,607.5 | 3,446.0 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,603.5 | 1,531.0 | 3.66× faster |
| Output reuse: equal | 8 × 3, float64 | 621.5 | 169.5 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,192.8 | 325.3 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,833.5 | 3,221.0 | 3.67× faster |
| outer | 1,024 elements | 11,385.1 | 3,095.8 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,629.0 | 3,430.5 | 3.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,206.6 | 599.3 | 3.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,530.0 | 1,229.0 | 3.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,615.0 | 1,251.5 | 3.69× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,201.2 | 325.6 | 3.69× faster |
| Output reuse: sin | 512 × 3, float64 | 10,275.4 | 2,783.8 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 28,986.1 | 7,848.3 | 3.69× faster |
| Output reuse: greater equal | 8 × 3, float64 | 625.4 | 168.8 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,648.5 | 1,522.5 | 3.71× faster |
| cos | 1,024 elements | 7,586.4 | 2,039.2 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,685.0 | 1,528.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,620.5 | 1,241.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,839.5 | 3,176.5 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,401.7 | 643.1 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,643.5 | 1,242.5 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,144.5 | 1,375.0 | 3.74× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,928.1 | 514.6 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,796.5 | 5,280.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 802.7 | 214.0 | 3.75× faster |
| Output reuse: greater | 8 × 3, float64 | 633.8 | 168.9 | 3.75× faster |
| linalg.norm | 1,024 elements | 1,165.7 | 310.6 | 3.75× faster |
| Output reuse: positive | 512 × 3, float64 | 1,013.8 | 270.1 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,790.5 | 3,138.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,529.0 | 1,200.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,802.0 | 3,124.0 | 3.78× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,061.5 | 5,838.0 | 3.78× faster |
| expand dims | 3 elements | 1,238.7 | 327.3 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,705.0 | 1,242.5 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,861.9 | 1,017.4 | 3.80× faster |
| around | 1,024 elements | 1,381.5 | 363.6 | 3.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 826.7 | 217.3 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,709.0 | 3,075.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as left operand | 826.8 | 217.1 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,720.0 | 1,239.0 | 3.81× faster |
| expand dims | 1,024 elements | 1,245.1 | 326.8 | 3.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,232.5 | 585.0 | 3.82× faster |
| clip | 1,024 elements | 2,228.1 | 583.6 | 3.82× faster |
| Arguments: searchsorted right | 8 elements | 928.2 | 243.1 | 3.82× faster |
| stack | 3 elements | 1,855.5 | 485.7 | 3.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,089.5 | 546.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,329.0 | 2,962.5 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 823.1 | 214.9 | 3.83× faster |
| Output reuse: tan | 512 × 3, float64 | 11,087.3 | 2,891.0 | 3.84× faster |
| identity | 2 × 2 | 1,354.0 | 352.5 | 3.84× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,493.0 | 387.5 | 3.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,561.0 | 1,443.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,768.5 | 1,236.5 | 3.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,472.8 | 641.1 | 3.86× faster |
| fromiter | 1,024 elements | 20,007.6 | 5,181.7 | 3.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,792.5 | 1,500.0 | 3.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,930.5 | 1,535.0 | 3.86× faster |
| fabs | 1,024 elements | 1,762.0 | 455.9 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,768.0 | 1,492.0 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,081.5 | 3,124.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,563.5 | 3,504.5 | 3.87× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,198.0 | 309.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,167.0 | 2,880.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 813.7 | 209.6 | 3.88× faster |
| rad2deg | 1,024 elements | 1,731.7 | 445.6 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,743.0 | 3,020.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 640.5 | 164.4 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,623.0 | 1,186.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,659.5 | 1,450.5 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 847.1 | 216.8 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,708.0 | 3,506.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,328.5 | 1,871.0 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,571.5 | 656.5 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 850.6 | 217.0 | 3.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,254.5 | 575.0 | 3.92× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,861.5 | 474.5 | 3.92× faster |
| degrees | 1,024 elements | 1,758.4 | 448.0 | 3.92× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,672.1 | 425.6 | 3.93× faster |
| full like | 3 elements | 843.5 | 214.3 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,884.0 | 985.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,120.5 | 1,805.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,288.0 | 2,859.5 | 3.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,638.0 | 1,428.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,389.5 | 1,617.5 | 3.95× faster |
| positive | 1,024 elements | 807.3 | 204.2 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 855.5 | 216.3 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,194.0 | 2,829.0 | 3.96× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,907.5 | 986.5 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,311.5 | 330.5 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,217.5 | 558.5 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,119.5 | 3,043.5 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,003.0 | 1,251.5 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 858.0 | 214.3 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,639.0 | 1,658.0 | 4.00× faster |
| amax | 1,024 elements | 1,413.0 | 352.8 | 4.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,392.0 | 597.0 | 4.01× faster |
| broadcast shapes | 3 elements | 1,098.4 | 273.8 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 849.2 | 211.4 | 4.02× faster |
| round | 1,024 elements | 1,293.7 | 321.9 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 879.5 | 218.6 | 4.02× faster |
| deg2rad | 1,024 elements | 1,732.5 | 430.6 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 882.2 | 219.2 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,164.0 | 2,773.0 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,016.9 | 996.9 | 4.03× faster |
| radians | 1,024 elements | 1,737.0 | 431.0 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,908.0 | 969.5 | 4.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,997.5 | 1,238.5 | 4.04× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,497.9 | 370.8 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,776.0 | 3,405.5 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,621.0 | 3,361.0 | 4.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 707.0 | 174.4 | 4.05× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 616.5 | 4.06× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,735.9 | 428.0 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 885.8 | 218.4 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,047.0 | 1,243.5 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 883.6 | 217.7 | 4.06× faster |
| Output reuse: radians | 512 × 3, float64 | 2,425.1 | 596.6 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,662.5 | 3,112.0 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,309.0 | 321.0 | 4.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,359.5 | 578.5 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,179.6 | 289.1 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,173.0 | 1,022.0 | 4.08× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,213.5 | 297.1 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,168.5 | 1,019.5 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 347.0 | 4.09× faster |
| vecdot | 3 elements | 661.0 | 161.5 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,536.0 | 1,352.5 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,713.0 | 906.0 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.5 | 268.5 | 4.10× faster |
| broadcast shapes | 1,024 elements | 1,120.2 | 273.3 | 4.10× faster |
| tan | 1,024 elements | 8,089.5 | 1,971.2 | 4.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,074.5 | 1,234.0 | 4.11× faster |
| meshgrid | two 32-element vectors | 11,419.9 | 2,773.6 | 4.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,170.5 | 1,252.0 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,468.0 | 597.5 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,722.5 | 1,385.0 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,199.9 | 290.3 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,211.0 | 534.5 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,524.5 | 608.5 | 4.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,782.0 | 4,767.0 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,407.0 | 580.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,267.0 | 1,268.0 | 4.15× faster |
| bincount | 1,024 elements | 1,342.2 | 322.9 | 4.16× faster |
| full | 3 elements | 710.4 | 170.8 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,098.0 | 1,225.0 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,924.5 | 3,103.5 | 4.16× faster |
| identity | 32 × 32 | 1,862.9 | 447.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,259.0 | 1,021.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,468.5 | 591.5 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,739.0 | 1,612.5 | 4.18× faster |
| amin | 1,024 elements | 1,448.4 | 346.3 | 4.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,568.5 | 1,329.5 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,036.0 | 3,111.5 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,359.5 | 562.5 | 4.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,464.5 | 349.0 | 4.20× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 703.8 | 167.6 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,194.5 | 998.5 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,418.0 | 337.5 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,348.5 | 558.5 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,187.5 | 994.0 | 4.21× faster |
| Array protocol: iter | 3 int64 elements | 592.6 | 140.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,405.5 | 1,280.5 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 592.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,272.5 | 2,668.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,528.5 | 598.0 | 4.23× faster |
| in-place bitwise and | 1,024 elements | 1,184.0 | 280.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,177.0 | 3,114.5 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,411.5 | 569.5 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,453.0 | 343.0 | 4.24× faster |
| Output reuse: left shift | 8 × 3, int64 | 707.0 | 166.7 | 4.24× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 708.8 | 167.1 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,534.5 | 597.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,416.5 | 569.0 | 4.25× faster |
| in-place bitwise xor | 1,024 elements | 1,174.0 | 276.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.5 | 262.0 | 4.26× faster |
| Output reuse: take | 512 × 3, float64 | 3,555.1 | 831.1 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,775.5 | 880.5 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,238.0 | 521.5 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.0 | 256.5 | 4.29× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,148.6 | 3,058.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,477.5 | 576.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,409.0 | 560.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,392.0 | 555.5 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,207.5 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,257.5 | 522.0 | 4.32× faster |
| repeat | 3 elements | 853.0 | 197.0 | 4.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,198.0 | 969.5 | 4.33× faster |
| Output reuse: sum | 512 × 3, float64 | 8,897.7 | 2,053.9 | 4.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 764.0 | 176.0 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 261.5 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,250.5 | 518.0 | 4.34× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,571.4 | 2,201.0 | 4.35× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 731.5 | 168.2 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,253.0 | 518.0 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,183.0 | 501.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,514.5 | 576.5 | 4.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,743.0 | 399.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,390.0 | 547.5 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,417.5 | 324.5 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,261.0 | 517.5 | 4.37× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,013.9 | 688.9 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,535.5 | 579.0 | 4.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,460.0 | 332.5 | 4.39× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,410.5 | 548.5 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,406.0 | 547.0 | 4.40× faster |
| Output reuse: std | 512 × 3, float64 | 29,816.1 | 6,769.2 | 4.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,566.0 | 581.5 | 4.41× faster |
| Array method: any | 1,024 elements | 1,430.3 | 323.6 | 4.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.0 | 255.5 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,504.7 | 1,242.3 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,138.5 | 1,159.0 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,559.0 | 351.5 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,434.0 | 548.5 | 4.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,414.0 | 318.5 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,362.5 | 531.0 | 4.45× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,607.0 | 584.5 | 4.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,437.0 | 322.0 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,370.0 | 979.0 | 4.46× faster |
| broadcast to | 3 elements | 2,110.3 | 471.8 | 4.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,404.5 | 313.5 | 4.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,459.4 | 771.2 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,700.0 | 1,269.5 | 4.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,866.0 | 637.7 | 4.49× faster |
| linalg.det | 32 × 32 | 9,594.7 | 2,134.5 | 4.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,384.1 | 529.7 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,309.0 | 513.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,407.0 | 312.5 | 4.50× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,350.2 | 4,066.2 | 4.51× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,493.0 | 552.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 581.0 | 4.52× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,490.0 | 551.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,562.0 | 1,230.5 | 4.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,488.0 | 550.0 | 4.52× faster |
| array | 1,024 elements | 29,897.1 | 6,608.0 | 4.52× faster |
| interp | 1,024 elements | 7,395.4 | 1,632.3 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,748.0 | 1,266.5 | 4.54× faster |
| Output reuse: var | 512 × 3, float64 | 28,700.0 | 6,322.3 | 4.54× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,205.0 | 485.5 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,273.0 | 1,158.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,330.0 | 510.5 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,339.5 | 512.5 | 4.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 309.5 | 4.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,945.5 | 864.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,129.0 | 5,940.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,579.0 | 564.5 | 4.57× faster |
| determinant | 32 × 32 | 9,609.8 | 2,103.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,610.0 | 1,008.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,420.0 | 529.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,453.5 | 536.0 | 4.58× faster |
| broadcast to | 1,024 elements | 2,156.9 | 470.7 | 4.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.0 | 313.0 | 4.59× faster |
| where | 3 elements | 784.6 | 171.0 | 4.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,950.1 | 642.7 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,436.5 | 530.5 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,125.5 | 245.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,511.5 | 1,199.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,837.0 | 1,269.5 | 4.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,506.0 | 327.5 | 4.60× faster |
| unique: return index | 512 elements | 14,672.6 | 3,188.2 | 4.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,578.4 | 777.2 | 4.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,463.5 | 535.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,716.5 | 806.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,484.0 | 5,956.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,673.5 | 1,228.5 | 4.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,292.0 | 2,011.5 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,539.5 | 549.5 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,462.0 | 532.5 | 4.62× faster |
| integer operator.power | 1,024 elements, int64 | 2,373.7 | 513.4 | 4.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,239.0 | 484.0 | 4.63× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 672.2 | 145.3 | 4.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,905.6 | 411.9 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,297.5 | 1,145.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,521.0 | 544.0 | 4.63× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,787.8 | 6,427.3 | 4.63× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,324.5 | 501.5 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,211.0 | 477.0 | 4.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,386.9 | 730.2 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,452.0 | 528.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,568.0 | 553.5 | 4.64× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,287.5 | 277.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,448.5 | 1,173.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,502.0 | 538.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,227.5 | 478.5 | 4.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,806.0 | 817.5 | 4.66× faster |
| integer pow | 1,024 elements, int64 | 2,424.2 | 520.3 | 4.66× faster |
| integer power | 1,024 elements, int64 | 2,422.4 | 519.6 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,590.0 | 555.5 | 4.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,932.4 | 414.2 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,375.5 | 509.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,498.0 | 535.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,233.0 | 264.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,232.5 | 477.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,406.5 | 514.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,610.0 | 1,198.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,548.0 | 544.0 | 4.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 941.5 | 200.9 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,523.0 | 1,390.0 | 4.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,410.5 | 512.5 | 4.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,526.0 | 537.0 | 4.70× faster |
| Arguments: var correction | 512 × 3, float64 | 28,805.7 | 6,118.2 | 4.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,618.5 | 980.5 | 4.71× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,111.0 | 2,570.3 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,523.5 | 535.5 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,395.0 | 1,142.5 | 4.72× faster |
| in-place bitwise or | 1,024 elements | 1,181.0 | 250.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,095.5 | 5,522.0 | 4.73× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,038.9 | 6,144.3 | 4.73× faster |
| 2D vector addition | existing row, tuple as left operand | 691.0 | 146.2 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,780.0 | 1,010.5 | 4.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,397.0 | 929.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 691.3 | 145.9 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,424.5 | 300.5 | 4.74× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,053.0 | 6,337.3 | 4.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,405.5 | 507.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as right operand | 688.5 | 145.1 | 4.75× faster |
| Arguments: std correction | 512 × 3, float64 | 30,051.1 | 6,321.4 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,153.5 | 242.5 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,280.0 | 269.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,506.5 | 526.5 | 4.76× faster |
| meshgrid | two 3-element vectors | 10,122.4 | 2,124.7 | 4.76× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,041.1 | 6,095.1 | 4.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,298.5 | 902.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,506.5 | 525.5 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,069.0 | 1,271.5 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,339.0 | 490.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,501.5 | 523.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,575.5 | 1,166.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,545.5 | 532.5 | 4.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,203.0 | 5,469.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,372.0 | 495.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,153.0 | 240.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,414.5 | 503.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,633.0 | 548.5 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 689.8 | 143.6 | 4.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,508.0 | 522.0 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 690.3 | 143.5 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,155.0 | 240.0 | 4.81× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,412.5 | 501.0 | 4.82× faster |
| Output reuse: stack | 512 × 3, float64 | 7,052.6 | 1,463.4 | 4.82× faster |
| matmul | 3 elements | 768.4 | 159.3 | 4.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 704.6 | 145.6 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,530.0 | 1,141.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 1,112.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,434.0 | 501.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,616.0 | 1,154.0 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,152.5 | 236.5 | 4.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,465.2 | 5,225.5 | 4.87× faster |
| 2D vector subtraction | existing row, tuple as right operand | 683.6 | 140.2 | 4.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,015.5 | 1,233.0 | 4.88× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 966.0 | 198.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,213.0 | 1,068.5 | 4.88× faster |
| count nonzero | 1,024 elements | 779.9 | 159.8 | 4.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,591.5 | 530.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,614.5 | 535.0 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,140.0 | 233.0 | 4.89× faster |
| 3D vector addition | existing row, tuple as left operand | 723.0 | 147.7 | 4.90× faster |
| nonzero | 1,024 elements | 2,905.3 | 593.4 | 4.90× faster |
| 3D vector addition | existing row, tuple as right operand | 720.9 | 147.2 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,235.5 | 252.0 | 4.90× faster |
| interp.unordered | 1,024 elements | 61,353.6 | 12,511.2 | 4.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,887.3 | 791.5 | 4.91× faster |
| outer | 3 elements | 1,688.4 | 343.7 | 4.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,747.9 | 558.9 | 4.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,889.0 | 1,197.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,607.5 | 530.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,651.5 | 538.0 | 4.93× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,318.5 | 267.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 724.3 | 146.9 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,482.5 | 503.0 | 4.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,176.0 | 845.5 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,510.0 | 508.0 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,174.5 | 237.5 | 4.95× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,153.3 | 435.1 | 4.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,487.0 | 502.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,549.0 | 514.0 | 4.96× faster |
| array split | 1,024 elements | 5,608.3 | 1,129.8 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 684.7 | 137.7 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 721.8 | 145.1 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,670.0 | 536.5 | 4.98× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,610.0 | 1,127.0 | 4.98× faster |
| flatnonzero | 1,024 elements | 3,403.8 | 683.5 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 722.7 | 145.0 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,472.0 | 495.0 | 4.99× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,064.3 | 413.1 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 949.5 | 190.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,474.5 | 494.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,444.0 | 487.5 | 5.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,587.7 | 714.8 | 5.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,559.1 | 2,100.9 | 5.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,518.0 | 500.0 | 5.04× faster |
| Array method: sum | 3 elements | 515.7 | 102.4 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,315.5 | 1,055.0 | 5.04× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,402.5 | 476.5 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 935.5 | 185.5 | 5.04× faster |
| 3D vector subtraction | existing row, tuple as right operand | 717.4 | 141.9 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,156.0 | 228.5 | 5.06× faster |
| split | 1,024 elements | 6,199.9 | 1,223.2 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,354.0 | 1,055.0 | 5.07× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,997.5 | 984.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,572.0 | 1,097.5 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 707.7 | 139.2 | 5.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,115.9 | 1,005.9 | 5.09× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,581.5 | 507.0 | 5.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,926.0 | 1,163.0 | 5.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,662.5 | 912.5 | 5.11× faster |
| prod | 1,024 elements | 2,353.1 | 460.0 | 5.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,009.5 | 978.5 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,523.0 | 491.5 | 5.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,480.5 | 1,261.0 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,176.0 | 228.0 | 5.16× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,180.4 | 1,003.8 | 5.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,788.0 | 1,696.7 | 5.18× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 959.5 | 185.0 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,450.5 | 279.0 | 5.20× faster |
| array split | 3 elements | 4,860.4 | 931.6 | 5.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,258.1 | 240.6 | 5.23× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,646.5 | 888.5 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,447.5 | 467.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,606.0 | 497.0 | 5.24× faster |
| integer operator.matmul | 3 elements, int64 | 728.3 | 138.8 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,292.4 | 435.3 | 5.27× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,470.0 | 468.5 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,111.5 | 967.5 | 5.28× faster |
| sinh | 1,024 elements | 13,898.4 | 2,625.5 | 5.29× faster |
| arctan2 | 1,024 elements | 16,663.6 | 3,144.1 | 5.30× faster |
| split | 3 elements | 5,461.2 | 1,028.1 | 5.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,337.5 | 7,773.0 | 5.32× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,054.5 | 198.0 | 5.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,508.8 | 1,407.5 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 1,082.6 | 202.9 | 5.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,291.5 | 991.5 | 5.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,817.0 | 896.5 | 5.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,664.3 | 494.3 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,631.0 | 487.0 | 5.40× faster |
| searchsorted | 3 elements | 884.7 | 163.7 | 5.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,578.5 | 476.5 | 5.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,094.5 | 1,125.5 | 5.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,478.0 | 457.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,518.5 | 464.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,594.5 | 478.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,447.5 | 450.5 | 5.43× faster |
| Array protocol: repr | 1,024 int64 elements | 29,731.6 | 5,468.3 | 5.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.5 | 458.5 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,381.5 | 436.0 | 5.46× faster |
| linspace | 1,024 elements | 5,467.7 | 1,000.7 | 5.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,451.0 | 448.0 | 5.47× faster |
| zeros like: dtype=bool | 512 elements | 1,106.5 | 201.7 | 5.49× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,088.5 | 198.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,586.0 | 469.5 | 5.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,492.3 | 994.2 | 5.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,571.0 | 464.0 | 5.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,506.5 | 451.5 | 5.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,435.0 | 438.5 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,121.6 | 201.9 | 5.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,435.0 | 438.0 | 5.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,830.5 | 868.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,343.0 | 421.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,604.0 | 467.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,551.0 | 456.0 | 5.59× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,297.5 | 410.0 | 5.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,632.0 | 826.5 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,359.5 | 421.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,542.0 | 453.5 | 5.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,080.4 | 727.1 | 5.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,917.4 | 875.6 | 5.62× faster |
| Output reuse: mean | 512 × 3, float64 | 11,441.0 | 2,035.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,025.5 | 893.5 | 5.62× faster |
| around | 3 elements | 980.7 | 174.2 | 5.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,714.5 | 836.5 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,638.5 | 823.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,005.0 | 887.5 | 5.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,253.0 | 399.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,301.5 | 408.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,474.0 | 438.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,480.5 | 438.0 | 5.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,801.0 | 7,199.5 | 5.67× faster |
| Arguments: interp period | 8 elements | 9,302.6 | 1,640.5 | 5.67× faster |
| argmin | 3 elements | 879.0 | 154.7 | 5.68× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,760.2 | 836.8 | 5.69× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,452.1 | 11,856.0 | 5.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,165.1 | 556.2 | 5.69× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,430.5 | 427.0 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 1,096.6 | 192.3 | 5.70× faster |
| interp.periodic | 3 elements | 8,530.1 | 1,495.4 | 5.70× faster |
| zeros like: dtype=int | 512 elements | 1,291.6 | 226.0 | 5.72× faster |
| zeros like: dtype=float | 8 elements | 1,085.7 | 189.9 | 5.72× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,410.0 | 419.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,425.5 | 421.5 | 5.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,372.5 | 412.0 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,408.0 | 417.0 | 5.77× faster |
| Output reuse: round | 8 × 3, float64 | 934.4 | 161.6 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,292.5 | 395.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,284.0 | 394.0 | 5.80× faster |
| isclose | 1,024 elements | 16,440.7 | 2,819.9 | 5.83× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,358.2 | 11,719.6 | 5.83× faster |
| operator.matmul | 3 elements | 737.1 | 126.3 | 5.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,926.5 | 844.0 | 5.84× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,392.0 | 409.0 | 5.85× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,042.2 | 3,596.5 | 5.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,488.5 | 425.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,772.5 | 812.0 | 5.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,845.0 | 823.0 | 5.89× faster |
| Array method: all | 3 elements | 1,034.3 | 174.6 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,426.0 | 406.5 | 5.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,851.7 | 477.3 | 5.97× faster |
| in-place bitwise xor | 3 elements | 842.5 | 141.0 | 5.98× faster |
| zeros like: dtype=float | 512 elements | 1,315.5 | 219.6 | 5.99× faster |
| argmax | 3 elements | 892.5 | 148.4 | 6.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,514.0 | 417.5 | 6.02× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 398.5 | 6.02× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,392.5 | 396.0 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,155.9 | 356.8 | 6.04× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,358.5 | 390.0 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,052.0 | 832.5 | 6.07× faster |
| mod | 1,024 elements | 8,054.7 | 1,326.4 | 6.07× faster |
| in-place bitwise or | 3 elements | 861.0 | 141.0 | 6.11× faster |
| sum | 1,024 elements | 1,492.9 | 244.1 | 6.12× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,644.8 | 432.2 | 6.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,742.9 | 2,081.6 | 6.12× faster |
| inner | 3 elements | 729.1 | 119.1 | 6.12× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,638.2 | 1,410.6 | 6.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,268.0 | 1,022.5 | 6.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,516.0 | 1,062.0 | 6.14× faster |
| in-place left shift | 3 elements | 871.5 | 142.0 | 6.14× faster |
| in-place right shift | 3 elements | 872.5 | 142.0 | 6.14× faster |
| in-place bitwise and | 3 elements | 878.0 | 142.0 | 6.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,651.8 | 9,954.3 | 6.19× faster |
| hstack | 3 elements | 1,206.0 | 194.5 | 6.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,687.3 | 433.2 | 6.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,920.5 | 792.5 | 6.21× faster |
| 2D vector cross product | pre-existing rows | 446.6 | 71.3 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,474.0 | 1,349.5 | 6.28× faster |
| std | 1,024 elements | 10,612.4 | 1,677.6 | 6.33× faster |
| Array method: mean | 3 elements | 1,915.4 | 301.9 | 6.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,396.0 | 1,315.0 | 6.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,659.3 | 410.9 | 6.47× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,911.2 | 9,868.4 | 6.48× faster |
| ones like | 3 elements | 1,058.2 | 163.2 | 6.48× faster |
| ptp | 3 elements | 1,948.0 | 299.5 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,573.5 | 1,310.5 | 6.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,121.1 | 629.3 | 6.55× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,870.8 | 3,490.2 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,186.5 | 1,248.5 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,413.5 | 1,282.5 | 6.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,879.5 | 1,048.5 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,294.0 | 1,262.5 | 6.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,282.1 | 955.1 | 6.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,031.5 | 1,068.0 | 6.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,561.0 | 1,299.0 | 6.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,790.5 | 1,785.0 | 6.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,613.5 | 1,304.0 | 6.61× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,175.4 | 774.9 | 6.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,896.5 | 583.0 | 6.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,813.0 | 570.0 | 6.69× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,325.4 | 1,392.5 | 6.70× faster |
| tile | 1,024 elements | 2,922.9 | 435.3 | 6.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,502.0 | 369.0 | 6.78× faster |
| remainder | 1,024 elements | 8,407.4 | 1,235.4 | 6.81× faster |
| round | 3 elements | 902.5 | 132.5 | 6.81× faster |
| ravel multi index | 1,024 elements | 5,750.4 | 843.8 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,934.0 | 576.5 | 6.82× faster |
| zeros like | 1,024 elements | 1,250.5 | 182.1 | 6.87× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,876.1 | 271.1 | 6.92× faster |
| isneginf | 3 elements | 1,194.8 | 171.8 | 6.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,929.7 | 5,289.3 | 6.98× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,873.0 | 410.0 | 7.01× faster |
| Output reuse: sum | 8 × 3, float64 | 1,871.8 | 266.0 | 7.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,684.0 | 2,507.0 | 7.05× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,759.3 | 247.4 | 7.11× faster |
| indices | 2 × 2 | 2,257.1 | 314.8 | 7.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,911.0 | 406.0 | 7.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,375.4 | 605.8 | 7.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,433.5 | 336.0 | 7.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,316.0 | 319.5 | 7.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,538.5 | 350.0 | 7.25× faster |
| ones | 3 elements | 813.7 | 112.0 | 7.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,588.5 | 355.5 | 7.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,470.5 | 201.7 | 7.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,597.4 | 218.3 | 7.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,448.0 | 333.5 | 7.34× faster |
| cumsum | 3 elements | 1,368.7 | 186.0 | 7.36× faster |
| random.uniform | 3 elements | 1,604.3 | 217.7 | 7.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,394.0 | 324.5 | 7.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,318.2 | 584.2 | 7.39× faster |
| clip | 3 elements | 1,684.4 | 227.5 | 7.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,544.0 | 338.0 | 7.53× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,627.8 | 215.8 | 7.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,258.4 | 562.1 | 7.58× faster |
| Output reuse: prod | 8 × 3, float64 | 1,827.3 | 241.1 | 7.58× faster |
| Arguments: unique options | 512 elements | 31,279.7 | 4,112.7 | 7.61× faster |
| nansum | 1,024 elements, finite/NaN | 6,749.7 | 883.4 | 7.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,927.0 | 4,172.3 | 7.65× faster |
| dot | 3 elements | 540.5 | 70.4 | 7.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,591.8 | 466.6 | 7.70× faster |
| 3D vector dot product | pre-existing rows | 542.7 | 70.4 | 7.71× faster |
| 2D vector dot product | pre-existing rows | 544.5 | 70.6 | 7.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,550.2 | 200.1 | 7.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,437.0 | 312.5 | 7.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,797.5 | 2,793.5 | 7.80× faster |
| diagflat | 32 elements | 4,184.2 | 536.2 | 7.80× faster |
| Output reuse: all | 8 × 3, float64 | 1,896.1 | 241.1 | 7.86× faster |
| mean | 1,024 elements | 2,465.1 | 312.8 | 7.88× faster |
| Output reuse: amin | 8 × 3, float64 | 2,095.7 | 265.9 | 7.88× faster |
| Output reuse: amax | 8 × 3, float64 | 2,071.2 | 261.6 | 7.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,355.0 | 3,455.0 | 7.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,380.0 | 299.5 | 7.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,634.5 | 329.5 | 8.00× faster |
| zeros like | 3 elements | 951.5 | 119.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,433.5 | 303.5 | 8.02× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,446.5 | 303.5 | 8.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,275.5 | 281.0 | 8.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 4,741.0 | 584.5 | 8.11× faster |
| Output reuse: amin | 512 × 3, float64 | 18,930.7 | 2,332.9 | 8.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,884.8 | 232.1 | 8.12× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,417.3 | 174.1 | 8.14× faster |
| diagflat | 3 elements | 3,539.6 | 433.8 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,146.0 | 384.5 | 8.18× faster |
| prod | 3 elements | 1,238.4 | 151.1 | 8.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,501.5 | 304.0 | 8.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,602.0 | 194.0 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,623.5 | 1,887.0 | 8.28× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,245.3 | 150.2 | 8.29× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,630.9 | 1,040.9 | 8.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,861.5 | 585.0 | 8.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,196.8 | 2,425.6 | 8.33× faster |
| operator.divmod | 1,024 elements | 10,122.7 | 1,215.1 | 8.33× faster |
| any | 3 elements | 1,744.6 | 208.6 | 8.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,334.0 | 279.0 | 8.37× faster |
| integer divmod | 1,024 elements, int64 | 10,093.7 | 1,205.2 | 8.38× faster |
| unique: return index | 8 elements | 4,870.6 | 564.9 | 8.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,467.5 | 286.0 | 8.63× faster |
| isposinf | 3 elements | 1,506.8 | 172.8 | 8.72× faster |
| linspace: dtype=int64 | 8 samples | 5,735.1 | 650.4 | 8.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,394.0 | 1,740.0 | 8.85× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,048.1 | 561.3 | 8.99× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,917.4 | 544.1 | 9.04× faster |
| Output reuse: amax | 512 × 3, float64 | 18,918.9 | 2,088.8 | 9.06× faster |
| determinant | 3 × 3 | 2,395.6 | 264.2 | 9.07× faster |
| cumprod | 3 elements | 1,265.5 | 139.5 | 9.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 2,321.5 | 255.5 | 9.09× faster |
| 3D vector squared length | pre-existing rows | 583.9 | 63.9 | 9.14× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,143.0 | 3,076.5 | 9.15× faster |
| linalg.det | 3 × 3 | 2,416.1 | 263.9 | 9.16× faster |
| squared length | 3 elements | 585.1 | 63.9 | 9.16× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,649.4 | 179.9 | 9.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,870.2 | 203.1 | 9.21× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,722.1 | 186.9 | 9.21× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,620.5 | 606.0 | 9.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,982.5 | 2,256.3 | 9.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,875.8 | 522.8 | 9.33× faster |
| linspace: dtype=float64 | 8 samples | 4,885.0 | 519.0 | 9.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,211.5 | 2,143.3 | 9.43× faster |
| Output reuse: all | 512 × 3, float64 | 8,381.1 | 888.5 | 9.43× faster |
| 2D vector squared length | pre-existing rows | 598.2 | 63.4 | 9.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,345.8 | 2,156.2 | 9.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,942.8 | 2,069.8 | 9.64× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,858.0 | 3,088.5 | 9.67× faster |
| linspace: dtype=bool | 8 samples | 5,342.1 | 545.7 | 9.79× faster |
| Output reuse: prod | 512 × 3, float64 | 8,697.1 | 882.4 | 9.86× faster |
| allclose | 1,024 elements | 18,578.7 | 1,815.8 | 10.23× faster |
| linspace: endpoint=False | 8 samples | 3,968.6 | 384.7 | 10.32× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,914.5 | 1,906.2 | 10.45× faster |
| any | 1,024 elements | 2,175.1 | 207.7 | 10.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,593.9 | 151.0 | 10.56× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,733.1 | 346.6 | 10.77× faster |
| amin | 3 elements | 1,245.2 | 113.9 | 10.93× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,883.6 | 262.1 | 11.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,958.2 | 267.8 | 11.05× faster |
| linspace: retstep=True | 8 samples | 4,532.6 | 410.2 | 11.05× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,775.2 | 341.6 | 11.05× faster |
| sum | 3 elements | 1,246.3 | 112.6 | 11.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,955.2 | 266.9 | 11.07× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,374.3 | 567.2 | 11.24× faster |
| nansum | 3 elements, finite/NaN | 3,285.6 | 291.0 | 11.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,399.5 | 1,363.0 | 11.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,384.5 | 1,356.5 | 11.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,175.2 | 191.5 | 11.36× faster |
| amax | 3 elements | 1,228.4 | 107.7 | 11.41× faster |
| mean | 3 elements | 2,163.1 | 180.9 | 11.96× faster |
| roll | 1,024 elements | 6,364.6 | 530.2 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,636.5 | 1,047.0 | 12.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,665.0 | 1,038.0 | 12.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,241.0 | 2,393.0 | 12.22× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,916.5 | 2,171.5 | 12.40× faster |
| integer remainder | 1,024 elements, int64 | 8,453.2 | 678.4 | 12.46× faster |
| tile | 3 elements | 2,391.6 | 191.9 | 12.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,487.5 | 1,001.5 | 12.47× faster |
| 2D vector distance | pre-existing rows | 1,553.1 | 124.1 | 12.51× faster |
| integer mod | 1,024 elements, int64 | 8,452.0 | 671.0 | 12.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,533.5 | 993.5 | 12.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,422.8 | 4,733.6 | 12.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,394.2 | 652.6 | 12.86× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,574.2 | 4,691.7 | 12.91× faster |
| argwhere | 3 elements | 1,946.6 | 149.4 | 13.03× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,059.3 | 4,839.2 | 13.03× faster |
| distance | 3 elements | 1,543.8 | 118.3 | 13.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,541.0 | 1,037.5 | 13.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,386.6 | 4,695.8 | 13.07× faster |
| 3D vector length (norm) | pre-existing rows | 1,012.6 | 76.8 | 13.18× faster |
| linalg.norm | 3 elements | 1,026.3 | 77.5 | 13.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,277.4 | 4,772.5 | 13.26× faster |
| unique: axis=0, return counts | 512 × 2 | 195,369.7 | 14,687.1 | 13.30× faster |
| operator.floordiv | 1,024 elements | 8,307.3 | 623.6 | 13.32× faster |
| Output reuse: any | 512 × 3, float64 | 7,602.6 | 568.3 | 13.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,518.1 | 4,718.3 | 13.46× faster |
| 2D vector squared distance | pre-existing rows | 980.3 | 72.8 | 13.47× faster |
| integer floor divide | 1,024 elements, int64 | 8,339.3 | 619.2 | 13.47× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,045.8 | 4,748.0 | 13.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,016.0 | 4,734.9 | 13.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,846.5 | 1,022.5 | 13.54× faster |
| 2D vector length (norm) | pre-existing rows | 1,034.8 | 76.1 | 13.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,551.5 | 993.5 | 13.64× faster |
| 3D vector squared distance | pre-existing rows | 987.5 | 72.3 | 13.66× faster |
| random.seed | seed value | 1,373.0 | 100.5 | 13.66× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,083.5 | 4,682.9 | 13.68× faster |
| roll | 3 elements | 5,475.7 | 398.9 | 13.73× faster |
| 3D vector distance | pre-existing rows | 1,555.5 | 113.2 | 13.74× faster |
| squared distance | 3 elements | 1,002.6 | 72.8 | 13.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,159.7 | 1,172.8 | 13.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,520.5 | 974.5 | 13.87× faster |
| unique: axis=0, return index | 512 × 2 | 205,376.0 | 14,706.0 | 13.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,307.5 | 1,093.5 | 14.00× faster |
| all | 3 elements | 1,704.8 | 121.5 | 14.03× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,993.5 | 350.0 | 14.27× faster |
| Output reuse: mean | 8 × 3, float64 | 3,886.3 | 270.6 | 14.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,522.0 | 1,077.5 | 14.41× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,118.6 | 18,652.6 | 14.59× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,389.6 | 4,669.1 | 14.65× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,389.4 | 4,722.7 | 14.69× faster |
| unravel index | 1,024 elements | 15,388.1 | 1,046.8 | 14.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,902.2 | 196.9 | 14.74× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,978.5 | 1,964.0 | 14.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,943.0 | 1,961.5 | 14.76× faster |
| normalize | 3 elements | 1,789.8 | 120.6 | 14.84× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,497.4 | 167.0 | 14.95× faster |
| 3D vector normalization | pre-existing rows | 1,791.5 | 118.6 | 15.11× faster |
| 2D vector normalization | pre-existing rows | 1,808.1 | 119.6 | 15.12× faster |
| random.randint | 3 elements | 4,123.4 | 272.7 | 15.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,152.3 | 15,112.6 | 15.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.5 | 246.0 | 15.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,756.5 | 302.5 | 15.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,703.0 | 4,652.8 | 15.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,183.0 | 264.0 | 15.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,953.0 | 249.0 | 15.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,057.0 | 751.5 | 16.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,914.5 | 742.5 | 16.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,642.0 | 722.0 | 16.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,755.0 | 725.5 | 16.20× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,098.8 | 189.8 | 16.33× faster |
| linspace | 3 elements | 4,178.4 | 251.4 | 16.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,883.5 | 757.0 | 17.02× faster |
| nanmax | 3 elements, finite/NaN | 2,360.2 | 137.5 | 17.17× faster |
| Output reuse: std | 8 × 3, float64 | 10,615.8 | 615.3 | 17.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,457.1 | 3,546.7 | 17.33× faster |
| unique: return counts | 8 elements | 8,771.1 | 501.5 | 17.49× faster |
| unique | 1,024 elements | 10,226.9 | 583.8 | 17.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,753.8 | 3,524.7 | 17.52× faster |
| Arguments: unique equal nan | 8 elements | 8,577.6 | 489.3 | 17.53× faster |
| nanmin | 3 elements, finite/NaN | 2,383.1 | 135.1 | 17.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,539.4 | 3,486.7 | 17.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,511.0 | 820.3 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,901.0 | 726.0 | 17.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,698.2 | 3,466.7 | 17.80× faster |
| Output reuse: var | 8 × 3, float64 | 10,030.1 | 560.7 | 17.89× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,770.3 | 264.2 | 18.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,919.5 | 707.5 | 18.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,059.0 | 692.5 | 18.86× faster |
| Array protocol: contains | 3 int64 elements | 1,346.8 | 67.8 | 19.86× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,242.5 | 1,204.0 | 20.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,307.0 | 2,891.2 | 20.17× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,966.0 | 1,217.0 | 20.51× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,288.6 | 489.3 | 21.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,849.0 | 514.0 | 21.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,520.5 | 527.5 | 21.84× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,949.5 | 803.5 | 22.34× faster |
| Arguments: var correction | 8 × 3, float64 | 9,921.8 | 443.5 | 22.37× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,763.1 | 479.8 | 22.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,850.5 | 476.0 | 22.80× faster |
| Arguments: unique options | 8 elements | 17,679.5 | 765.1 | 23.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,437.0 | 494.0 | 23.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,964.5 | 422.2 | 23.60× faster |
| Arguments: std correction | 8 × 3, float64 | 10,474.7 | 440.0 | 23.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,607.5 | 519.5 | 24.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,731.8 | 434.2 | 24.72× faster |
| unique | 3 elements | 7,231.0 | 283.2 | 25.53× faster |
| isclose | 3 elements | 13,041.7 | 504.3 | 25.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,333.5 | 506.5 | 26.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,124.5 | 531.0 | 26.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,202.0 | 528.5 | 26.87× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,310.6 | 2,012.2 | 28.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,675.8 | 1,978.3 | 29.15× faster |
| std | 3 elements | 8,979.6 | 298.9 | 30.04× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,529.7 | 1,926.8 | 30.38× faster |
| allclose | 3 elements | 14,870.2 | 351.9 | 42.26× faster |
| unique: axis=0, return index | 8 × 2 | 32,142.4 | 744.7 | 43.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,774.4 | 931.0 | 44.87× faster |
| unique: axis=0, return counts | 8 × 2 | 38,492.0 | 765.1 | 50.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,029.5 | 977.3 | 52.21× faster |
| 3D vector cross product | pre-existing rows | 14,770.5 | 128.0 | 115.39× faster |
| cross | 3 elements | 14,913.3 | 127.1 | 117.34× faster |
| Array protocol: repr | 3 int64 elements | 19,260.1 | 104.8 | 183.78× faster |
| coplanar | 4 points | 19,637.8 | 68.1 | 288.37× faster |
| coplanar | 1,024 points | 1,079,126.0 | 1,694.6 | 636.80× faster |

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
