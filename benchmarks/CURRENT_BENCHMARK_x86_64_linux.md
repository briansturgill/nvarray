# nvarray full benchmark (x86_64, linux)

**2026-12-16 14:52 MST** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2007/2011**
Median nvarray vs NumPy: **3.23× faster** · Average nvarray vs NumPy: **5.15× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.2 | 88.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 88.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 86.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 86.5 | 1.04× slower |
| Array protocol: len | 3 int64 elements | 47.0 | 46.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,114.1 | 24,812.8 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,906.1 | 61,865.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,982.6 | 67,804.7 | 1.03× faster |
| Arguments: bincount weights | 512 elements | 1,050.6 | 1,010.7 | 1.04× faster |
| Array protocol: len | 1,024 int64 elements | 48.5 | 46.6 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,649.5 | 21,541.6 | 1.05× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 168.2 | 158.5 | 1.06× faster |
| Array method: reshape | 1,024 elements | 208.4 | 193.2 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,830.4 | 12,800.2 | 1.08× faster |
| divmod | 1,024 elements | 10,314.0 | 9,361.4 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 214.8 | 194.4 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.6 | 157.1 | 1.12× faster |
| Array method: tolist | 3 elements | 126.7 | 113.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 235.3 | 209.8 | 1.12× faster |
| Array method: transpose | 3 elements | 234.8 | 208.6 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 120.9 | 1.13× faster |
| integer negative | 1,024 elements, int64 | 575.9 | 509.0 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.2 | 120.2 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,730.3 | 2,383.8 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 284.3 | 246.4 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 140.2 | 120.4 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.9 | 119.2 | 1.18× faster |
| Array method: tobytes | 3 elements | 106.9 | 88.1 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,280.4 | 52,628.3 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.4 | 1,274.2 | 1.24× faster |
| Output reuse: ceil | 512 × 3, float64 | 756.8 | 608.8 | 1.24× faster |
| subtract | 1,024 elements | 672.3 | 533.1 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,397.3 | 46,299.7 | 1.26× faster |
| Output reuse: floor | 512 × 3, float64 | 762.8 | 603.6 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,173.0 | 2,474.9 | 1.28× faster |
| Array method: reshape | 3 elements | 226.8 | 176.2 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,402.3 | 9,600.9 | 1.29× faster |
| Array method: ravel | 3 elements | 139.7 | 106.3 | 1.31× faster |
| Array method: ravel | 1,024 elements | 139.8 | 106.3 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,475.2 | 9,470.3 | 1.32× faster |
| square | 3 elements | 376.1 | 283.5 | 1.33× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.7 | 290.6 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 390.2 | 291.7 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.3 | 118.4 | 1.35× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,637.0 | 1,199.5 | 1.36× faster |
| sqrt | 1,024 elements | 1,176.9 | 858.4 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.6 | 115.8 | 1.38× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 822.1 | 595.4 | 1.38× faster |
| isfinite | 1,024 elements | 613.5 | 441.1 | 1.39× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,255.0 | 895.0 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,472.5 | 1,050.0 | 1.40× faster |
| ceil | 1,024 elements | 602.0 | 428.3 | 1.41× faster |
| floor | 1,024 elements | 602.8 | 426.8 | 1.41× faster |
| integer subtract | 1,024 elements, int64 | 644.4 | 455.5 | 1.41× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,259.3 | 1,580.7 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.4 | 366.7 | 1.45× faster |
| negative | 1,024 elements | 564.8 | 389.8 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,406.5 | 965.5 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 532.8 | 363.5 | 1.47× faster |
| float64 | scalar 3 | 132.1 | 89.9 | 1.47× faster |
| float64 | scalar 1,024 | 132.1 | 89.9 | 1.47× faster |
| Output reuse: abs | 512 × 3, float64 | 779.9 | 529.3 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 733.0 | 496.9 | 1.48× faster |
| sqrt out | 512 elements | 779.2 | 524.6 | 1.49× faster |
| empty | 3 elements | 167.1 | 111.4 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,400.9 | 933.5 | 1.50× faster |
| integer divide | 1,024 elements, int64 | 2,363.4 | 1,574.4 | 1.50× faster |
| iterable | 3 elements | 127.1 | 84.6 | 1.50× faster |
| iterable | 1,024 elements | 127.8 | 84.7 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,380.3 | 1,575.7 | 1.51× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.7 | 257.8 | 1.51× faster |
| greater equal | 1,024 elements | 528.8 | 349.2 | 1.51× faster |
| log | 1,024 elements | 6,097.4 | 4,018.8 | 1.52× faster |
| normalize | 1,024 elements | 2,718.1 | 1,791.4 | 1.52× faster |
| Arguments: take clip | 512 × 3, float64 | 2,417.8 | 1,590.7 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 661.0 | 434.0 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 552.9 | 358.6 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 557.4 | 359.2 | 1.55× faster |
| Output reuse: log | 512 × 3, float64 | 8,824.8 | 5,686.1 | 1.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 857.3 | 550.6 | 1.56× faster |
| Output reuse: power | 8 × 3, float64 | 1,064.3 | 682.7 | 1.56× faster |
| zeros | 3 elements | 172.1 | 110.2 | 1.56× faster |
| Output reuse: isfinite | 512 × 3, float64 | 678.8 | 434.0 | 1.56× faster |
| divide | 1,024 elements | 971.4 | 620.4 | 1.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,429.0 | 1,549.9 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,347.0 | 2,134.7 | 1.57× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,186.0 | 10,954.5 | 1.57× faster |
| true divide | 1,024 elements | 974.8 | 620.7 | 1.57× faster |
| greater | 1,024 elements | 551.8 | 348.6 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,821.0 | 1,147.0 | 1.59× faster |
| Array method: min | 1,024 elements | 713.3 | 444.4 | 1.61× faster |
| add | 3 elements | 369.7 | 230.0 | 1.61× faster |
| abs | 1,024 elements | 622.5 | 384.9 | 1.62× faster |
| in-place floor divide | 1,024 elements | 2,061.5 | 1,271.5 | 1.62× faster |
| absolute | 1,024 elements | 626.9 | 385.5 | 1.63× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 891.5 | 548.0 | 1.63× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,156.8 | 1,319.3 | 1.63× faster |
| less | 1,024 elements | 569.1 | 347.3 | 1.64× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,435.8 | 38,002.9 | 1.64× faster |
| Output reuse: remainder | 8 × 3, float64 | 832.7 | 502.6 | 1.66× faster |
| zeros | 1,024 elements | 338.5 | 203.8 | 1.66× faster |
| Output reuse: trunc | 512 × 3, float64 | 753.9 | 451.8 | 1.67× faster |
| ndim | 1,024 elements | 179.0 | 107.0 | 1.67× faster |
| ndim | 3 elements | 179.6 | 107.2 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 524.3 | 312.1 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 793.9 | 469.6 | 1.69× faster |
| nvarray | 1,024 elements | 299.6 | 176.4 | 1.70× faster |
| Output reuse: add | 512 × 3, float64 | 1,004.0 | 590.8 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 439.5 | 257.3 | 1.71× faster |
| array | 3 elements | 347.9 | 202.8 | 1.72× faster |
| multiply | 3 elements | 369.5 | 215.2 | 1.72× faster |
| empty | 1,024 elements | 233.9 | 136.1 | 1.72× faster |
| not equal | 1,024 elements | 553.9 | 322.2 | 1.72× faster |
| less equal | 1,024 elements | 553.9 | 321.0 | 1.73× faster |
| exp | 1,024 elements | 6,013.2 | 3,483.3 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,681.0 | 2,132.0 | 1.73× faster |
| integer operator.negative | 1,024 elements, int64 | 554.6 | 321.1 | 1.73× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,249.7 | 718.2 | 1.74× faster |
| Array method: astype | 1,024 elements | 832.6 | 478.2 | 1.74× faster |
| Array method: max | 1,024 elements | 709.9 | 406.9 | 1.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,281.0 | 1,880.5 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,539.8 | 1,455.6 | 1.74× faster |
| random.rand | 1,024 elements | 6,208.2 | 3,555.7 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 528.0 | 302.3 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,625.0 | 928.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,816.0 | 5,030.5 | 1.75× faster |
| where(condition): 1d | 8 elements | 373.9 | 213.0 | 1.76× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,793.0 | 2,158.9 | 1.76× faster |
| equal | 1,024 elements | 567.5 | 323.0 | 1.76× faster |
| column stack | 1,024 elements | 2,563.8 | 1,456.4 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,666.2 | 4,898.4 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.5 | 817.0 | 1.77× faster |
| empty like | 3 elements | 279.5 | 157.5 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,960.5 | 9,535.0 | 1.78× faster |
| size | 3 elements | 217.5 | 122.2 | 1.78× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,020.9 | 573.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,808.5 | 4,938.5 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 602.9 | 337.6 | 1.79× faster |
| Array method: all | 1,024 elements | 1,250.1 | 699.8 | 1.79× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 883.5 | 494.5 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,886.6 | 1,615.0 | 1.79× faster |
| size | 1,024 elements | 218.7 | 121.9 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,472.0 | 819.0 | 1.80× faster |
| Output reuse: rint | 512 × 3, float64 | 771.8 | 429.3 | 1.80× faster |
| subtract | 3 elements | 371.8 | 206.2 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,397.8 | 767.5 | 1.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,253.5 | 685.2 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.0 | 774.0 | 1.83× faster |
| trunc | 1,024 elements | 689.3 | 376.5 | 1.83× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 941.9 | 513.0 | 1.84× faster |
| 3D vector addition | pre-existing rows | 399.0 | 217.2 | 1.84× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,080.4 | 587.8 | 1.84× faster |
| Output reuse: arctan | 8 × 3, float64 | 519.7 | 282.7 | 1.84× faster |
| concatenate | 1,024 elements | 1,039.9 | 565.5 | 1.84× faster |
| fabs | 3 elements | 362.1 | 196.9 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 237.3 | 129.0 | 1.84× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,058.8 | 574.3 | 1.84× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,223.0 | 1,203.5 | 1.85× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,272.5 | 688.5 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,695.5 | 915.0 | 1.85× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 969.5 | 522.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.7 | 236.1 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,477.0 | 9,392.5 | 1.86× faster |
| Arguments: fromiter count | 8 Python integers | 714.4 | 383.1 | 1.86× faster |
| frombuffer.writable | 3 elements | 239.4 | 128.3 | 1.87× faster |
| 2D vector addition | pre-existing rows | 402.2 | 215.5 | 1.87× faster |
| isinf | 1,024 elements | 600.8 | 321.6 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,734.0 | 928.0 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,282.5 | 1,217.0 | 1.88× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.5 | 282.8 | 1.88× faster |
| sinh | 3 elements | 396.1 | 211.1 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,734.0 | 922.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 443.9 | 235.9 | 1.88× faster |
| arcsinh | 3 elements | 404.2 | 214.7 | 1.88× faster |
| where(condition): 1d | 512 elements | 1,460.2 | 773.8 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,253.0 | 662.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,589.0 | 2,423.9 | 1.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,530.0 | 13,479.8 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.5 | 754.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,555.0 | 820.5 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 503.9 | 265.3 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,555.0 | 816.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,471.5 | 772.0 | 1.91× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,257.5 | 1,183.1 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 569.4 | 298.2 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 693.3 | 363.0 | 1.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,666.9 | 13,435.4 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,833.0 | 2,005.0 | 1.91× faster |
| fromiter | 3 elements | 563.6 | 294.6 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 284.6 | 148.0 | 1.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 642.5 | 334.0 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,971.3 | 13,486.7 | 1.93× faster |
| integer add | 3 elements, int64 | 363.8 | 188.9 | 1.93× faster |
| Array method: copy | 3 elements | 242.7 | 125.7 | 1.93× faster |
| Array method: flatten | 3 elements | 249.2 | 128.7 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.0 | 403.3 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.3 | 205.2 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,491.0 | 1,794.5 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,578.0 | 809.5 | 1.95× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,465.5 | 751.5 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,137.0 | 582.5 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,596.5 | 817.0 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 552.6 | 282.7 | 1.95× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 941.0 | 481.0 | 1.96× faster |
| signbit | 1,024 elements | 551.9 | 282.0 | 1.96× faster |
| sin out | 8 elements | 429.3 | 219.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,003.2 | 511.7 | 1.96× faster |
| searchsorted | 1,024 elements | 13,660.7 | 6,967.4 | 1.96× faster |
| integer greater | 1,024 elements, int64 | 667.1 | 340.1 | 1.96× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 537.9 | 274.1 | 1.96× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 991.0 | 504.0 | 1.97× faster |
| Output reuse: log2 | 8 × 3, float64 | 564.3 | 286.8 | 1.97× faster |
| integer multiply | 1,024 elements, int64 | 747.4 | 379.7 | 1.97× faster |
| where | 1,024 elements | 1,743.6 | 885.1 | 1.97× faster |
| deg2rad | 3 elements | 327.7 | 166.1 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,953.0 | 2,003.5 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 407.7 | 206.3 | 1.98× faster |
| fmax | 1,024 elements | 734.6 | 371.3 | 1.98× faster |
| operator.divmod | 3 elements | 1,029.1 | 519.8 | 1.98× faster |
| expm1 | 3 elements | 375.8 | 189.8 | 1.98× faster |
| log1p | 3 elements | 383.8 | 193.4 | 1.98× faster |
| log10 | 3 elements | 387.0 | 195.0 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,565.5 | 786.5 | 1.99× faster |
| integer maximum | 1,024 elements, int64 | 732.4 | 366.7 | 2.00× faster |
| empty like | 1,024 elements | 313.8 | 157.1 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 669.6 | 335.2 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,334.5 | 1,168.5 | 2.00× faster |
| floor | 3 elements | 338.3 | 169.3 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,146.0 | 573.5 | 2.00× faster |
| Output reuse: degrees | 8 × 3, float64 | 406.3 | 203.3 | 2.00× faster |
| integer less | 1,024 elements, int64 | 668.4 | 334.4 | 2.00× faster |
| log | 3 elements | 372.3 | 186.2 | 2.00× faster |
| interp.periodic | 1,024 elements | 38,388.1 | 19,171.4 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 395.9 | 197.7 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,138.5 | 2,066.0 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 672.8 | 335.6 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 767.5 | 382.3 | 2.01× faster |
| logical xor | 3 elements | 388.5 | 193.3 | 2.01× faster |
| Arguments: transpose axes | 512 × 3, float64 | 477.6 | 237.6 | 2.01× faster |
| arcsin | 3 elements | 373.9 | 185.7 | 2.01× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.4 | 237.1 | 2.01× faster |
| integer divmod | 3 elements, int64 | 974.2 | 483.8 | 2.01× faster |
| integer remainder | 3 elements, int64 | 384.1 | 190.5 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 799.5 | 396.0 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,541.5 | 763.0 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,566.0 | 775.0 | 2.02× faster |
| cumprod | 1,024 elements | 5,162.9 | 2,553.1 | 2.02× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,090.0 | 1,032.5 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,536.5 | 759.0 | 2.02× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,584.0 | 782.0 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,374.5 | 678.0 | 2.03× faster |
| arctan | 3 elements | 374.7 | 184.8 | 2.03× faster |
| log2 | 3 elements | 376.2 | 185.4 | 2.03× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,834.9 | 900.8 | 2.04× faster |
| integer mod | 3 elements, int64 | 391.4 | 192.0 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,426.0 | 699.5 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,415.6 | 694.3 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 384.4 | 188.3 | 2.04× faster |
| fmin | 1,024 elements | 760.5 | 372.5 | 2.04× faster |
| Arguments: tobytes order | 512 × 3, float64 | 958.2 | 467.4 | 2.05× faster |
| Output reuse: invert | 512 × 3, int64 | 649.8 | 316.8 | 2.05× faster |
| arctan2 | 3 elements | 421.4 | 205.4 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 863.0 | 420.5 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 793.0 | 386.0 | 2.05× faster |
| right shift | 3 elements | 362.9 | 176.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,745.0 | 1,818.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,499.0 | 727.5 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 836.0 | 405.7 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,222.0 | 1,563.0 | 2.06× faster |
| rint | 1,024 elements | 634.3 | 307.3 | 2.06× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,026.6 | 4,370.3 | 2.07× faster |
| Output reuse: radians | 8 × 3, float64 | 405.6 | 195.8 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.5 | 1,834.5 | 2.07× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 915.5 | 441.5 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,782.5 | 857.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,229.5 | 1,551.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 781.0 | 375.0 | 2.08× faster |
| Arguments: bincount weights | 8 elements | 525.4 | 252.2 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 655.2 | 314.5 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 412.4 | 197.9 | 2.08× faster |
| logical or | 3 elements | 392.7 | 188.4 | 2.08× faster |
| add | 1,024 elements | 669.9 | 321.1 | 2.09× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 919.5 | 440.5 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 579.6 | 277.6 | 2.09× faster |
| integer multiply | 3 elements, int64 | 381.0 | 182.2 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,104.1 | 527.3 | 2.09× faster |
| Output reuse: greater | 512 × 3, float64 | 844.4 | 403.1 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,266.5 | 2,034.0 | 2.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,055.5 | 503.0 | 2.10× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 63,016.3 | 29,968.3 | 2.10× faster |
| diff | 1,024 elements | 2,292.4 | 1,085.9 | 2.11× faster |
| integer pow | 3 elements, int64 | 363.6 | 172.2 | 2.11× faster |
| fmin.different | 1,024 elements | 695.6 | 329.2 | 2.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,357.0 | 642.0 | 2.11× faster |
| integer power | 3 elements, int64 | 363.6 | 172.0 | 2.11× faster |
| radians | 3 elements | 345.4 | 163.3 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 801.0 | 378.5 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 881.0 | 416.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 872.5 | 411.5 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,001.5 | 472.0 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,329.0 | 625.5 | 2.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 731.6 | 344.2 | 2.13× faster |
| frombuffer | 3 elements | 249.6 | 117.4 | 2.13× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,084.5 | 509.5 | 2.13× faster |
| integer subtract | 3 elements, int64 | 366.2 | 172.0 | 2.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 616.4 | 289.4 | 2.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,155.0 | 541.8 | 2.13× faster |
| Array method: copy | 1,024 elements | 410.4 | 192.0 | 2.14× faster |
| frombuffer | 1,024 elements | 251.4 | 117.6 | 2.14× faster |
| ceil | 3 elements | 339.1 | 158.3 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 790.5 | 369.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,876.5 | 1,340.5 | 2.15× faster |
| exp | 3 elements | 393.5 | 183.0 | 2.15× faster |
| power | 1,024 elements | 16,747.1 | 7,776.6 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.5 | 563.0 | 2.15× faster |
| pow | 1,024 elements | 16,753.4 | 7,773.1 | 2.16× faster |
| random.uniform | 1,024 elements | 7,923.1 | 3,676.0 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.5 | 570.5 | 2.16× faster |
| integer minimum | 1,024 elements, int64 | 741.3 | 343.4 | 2.16× faster |
| Output reuse: divide | 8 × 3, float64 | 658.5 | 304.0 | 2.17× faster |
| degrees | 3 elements | 342.9 | 158.2 | 2.17× faster |
| hypot | 3 elements | 376.2 | 172.8 | 2.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,337.5 | 614.0 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,249.0 | 573.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,183.5 | 1,460.4 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,354.0 | 2,455.3 | 2.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,524.5 | 698.5 | 2.18× faster |
| floor divide | 1,024 elements | 9,213.3 | 4,219.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 885.5 | 405.5 | 2.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,737.0 | 1,710.5 | 2.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,805.0 | 1,737.0 | 2.19× faster |
| rad2deg | 3 elements | 346.0 | 157.9 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 571.5 | 2.19× faster |
| Array method: flatten | 1,024 elements | 426.7 | 194.6 | 2.19× faster |
| Arguments: interp period | 512 elements | 16,213.4 | 7,391.8 | 2.19× faster |
| bitwise xor | 3 elements | 363.6 | 165.4 | 2.20× faster |
| Output reuse: square | 512 × 3, float64 | 765.8 | 348.2 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.5 | 1,524.5 | 2.20× faster |
| arcsinh | 1,024 elements | 17,026.6 | 7,732.4 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 552.0 | 2.20× faster |
| integer not equal | 1,024 elements, int64 | 611.7 | 277.6 | 2.20× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,473.1 | 666.8 | 2.21× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,824.3 | 1,730.6 | 2.21× faster |
| argmax | 1,024 elements | 1,138.0 | 514.7 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,283.5 | 580.5 | 2.21× faster |
| rint | 3 elements | 359.6 | 162.6 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,409.5 | 1,541.5 | 2.21× faster |
| multiply | 1,024 elements | 696.5 | 314.4 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 896.6 | 404.7 | 2.22× faster |
| integer operator.multiply | 1,024 elements, int64 | 822.7 | 370.7 | 2.22× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,317.7 | 1,044.2 | 2.22× faster |
| Arguments: astype dtype | 8 × 3, float64 | 374.7 | 168.8 | 2.22× faster |
| integer operator.less | 1,024 elements, int64 | 732.1 | 329.7 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,199.5 | 22,606.0 | 2.22× faster |
| bitwise and | 3 elements | 363.9 | 163.8 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 667.5 | 300.3 | 2.22× faster |
| copy | 3 elements | 429.4 | 193.1 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,430.0 | 1,541.0 | 2.23× faster |
| integer operator.less equal | 1,024 elements, int64 | 729.3 | 327.4 | 2.23× faster |
| Array method: astype | 3 elements | 330.6 | 148.4 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,239.0 | 556.0 | 2.23× faster |
| integer add | 1,024 elements, int64 | 716.1 | 320.9 | 2.23× faster |
| bitwise or | 3 elements | 363.9 | 163.0 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,279.5 | 573.0 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.5 | 572.5 | 2.23× faster |
| integer operator.greater | 1,024 elements, int64 | 730.0 | 326.7 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,885.0 | 8,445.5 | 2.24× faster |
| left shift | 3 elements | 385.3 | 172.3 | 2.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 962.0 | 430.0 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 181.7 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,223.5 | 546.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,659.5 | 8,324.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,387.5 | 1,510.0 | 2.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 429.0 | 191.0 | 2.25× faster |
| squared distance | 1,024 elements | 1,609.8 | 715.4 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,180.6 | 1,413.4 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 414.5 | 184.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.0 | 565.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,820.5 | 805.0 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,443.0 | 637.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 16,870.5 | 7,445.5 | 2.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 629.1 | 277.6 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,238.5 | 546.5 | 2.27× faster |
| where(condition): 2d | 8 × 2 | 672.0 | 296.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,027.5 | 7,951.0 | 2.27× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,078.9 | 474.5 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,981.5 | 10,984.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,253.5 | 22,509.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 557.0 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.5 | 556.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,985.5 | 7,887.5 | 2.28× faster |
| Output reuse: not equal | 512 × 3, float64 | 816.7 | 357.7 | 2.28× faster |
| vstack | 1,024 elements | 2,246.3 | 982.8 | 2.29× faster |
| sin | 3 elements | 343.8 | 150.4 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,606.5 | 1,576.5 | 2.29× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,267.0 | 990.9 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 429.0 | 187.5 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 663.3 | 289.8 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,373.5 | 1,910.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.0 | 548.0 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 417.0 | 182.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,289.5 | 10,601.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 654.0 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 429.0 | 187.0 | 2.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 395.8 | 172.4 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.0 | 553.5 | 2.30× faster |
| sqrt out | 8 elements | 370.0 | 161.1 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,904.0 | 827.5 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 385.6 | 167.1 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,946.5 | 1,276.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 855.5 | 370.5 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.0 | 575.5 | 2.31× faster |
| Output reuse: less | 512 × 3, float64 | 827.7 | 358.4 | 2.31× faster |
| concatenate | 3 elements | 604.1 | 261.4 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,343.0 | 1,446.5 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 366.1 | 158.4 | 2.31× faster |
| Output reuse: equal | 512 × 3, float64 | 824.4 | 356.5 | 2.31× faster |
| Array protocol: pickle | 3 int64 elements | 4,188.2 | 1,810.4 | 2.31× faster |
| integer greater | 3 elements, int64 | 368.6 | 159.3 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,745.0 | 10,229.5 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,591.5 | 1,976.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,177.5 | 1,797.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,592.0 | 10,577.5 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 421.0 | 181.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 403.6 | 173.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,655.0 | 8,015.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,651.5 | 8,010.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,220.5 | 8,252.5 | 2.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,116.3 | 908.6 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,590.0 | 1,970.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,927.5 | 826.5 | 2.33× faster |
| signbit | 3 elements | 364.3 | 156.2 | 2.33× faster |
| integer less equal | 3 elements, int64 | 364.2 | 156.1 | 2.33× faster |
| Output reuse: less equal | 512 × 3, float64 | 837.3 | 358.8 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,452.0 | 10,473.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,346.0 | 576.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,442.0 | 617.5 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.5 | 564.0 | 2.34× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,155.0 | 494.0 | 2.34× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 811.9 | 347.0 | 2.34× faster |
| copysign | 3 elements | 395.0 | 168.8 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,505.4 | 11,318.2 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,961.5 | 11,082.0 | 2.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,758.0 | 1,601.5 | 2.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,562.3 | 665.1 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 561.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 867.0 | 368.5 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 385.0 | 163.6 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.5 | 556.0 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 409.3 | 173.7 | 2.36× faster |
| Output reuse: floor | 8 × 3, float64 | 393.1 | 166.8 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.5 | 558.5 | 2.36× faster |
| integer less | 3 elements, int64 | 365.5 | 154.9 | 2.36× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.8 | 164.3 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,522.0 | 1,491.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,270.0 | 7,734.0 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 632.3 | 267.6 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,852.5 | 1,630.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,359.0 | 1,420.5 | 2.36× faster |
| Output reuse: sign | 8 × 3, float64 | 404.5 | 171.0 | 2.37× faster |
| transpose | 16 × 64 | 362.8 | 153.3 | 2.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,596.0 | 674.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,219.5 | 8,095.5 | 2.37× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,040.6 | 438.3 | 2.37× faster |
| isnan | 3 elements | 378.4 | 159.2 | 2.38× faster |
| divmod | 3 elements | 984.9 | 414.2 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,466.5 | 1,875.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 870.5 | 365.5 | 2.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,716.0 | 719.5 | 2.38× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 711.1 | 298.1 | 2.39× faster |
| not equal | 3 elements | 377.4 | 158.2 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,214.0 | 10,147.0 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 695.5 | 291.3 | 2.39× faster |
| less equal | 3 elements | 378.6 | 158.5 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,355.5 | 567.0 | 2.39× faster |
| cos | 3 elements | 358.9 | 150.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,775.5 | 7,843.0 | 2.39× faster |
| integer operator.subtract | 3 elements, int64 | 393.8 | 164.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,119.0 | 1,302.5 | 2.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,201.5 | 1,754.0 | 2.40× faster |
| operator.floordiv | 3 elements | 418.2 | 174.4 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,159.0 | 1,733.5 | 2.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,372.5 | 572.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,237.5 | 1,348.5 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 412.1 | 171.4 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,065.0 | 1,274.5 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,859.5 | 7,420.0 | 2.41× faster |
| greater equal | 3 elements | 378.4 | 157.2 | 2.41× faster |
| integer negative | 3 elements, int64 | 335.8 | 139.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,175.0 | 1,734.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,257.5 | 522.0 | 2.41× faster |
| isnan | 1,024 elements | 580.5 | 240.9 | 2.41× faster |
| equal | 3 elements | 379.7 | 157.5 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,335.0 | 553.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,139.5 | 7,516.0 | 2.41× faster |
| logical and | 3 elements | 387.1 | 160.3 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,687.0 | 10,635.5 | 2.42× faster |
| isinf | 3 elements | 377.8 | 156.4 | 2.42× faster |
| atleast 1d | 3 elements | 244.8 | 101.3 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,264.0 | 7,557.0 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 642.2 | 265.7 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.5 | 481.5 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,380.0 | 570.5 | 2.42× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 716.9 | 296.3 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,082.5 | 1,271.0 | 2.43× faster |
| bitwise or | 1,024 elements | 711.5 | 293.3 | 2.43× faster |
| integer abs | 1,024 elements, int64 | 644.2 | 265.4 | 2.43× faster |
| trunc | 3 elements | 374.9 | 154.4 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,153.0 | 1,298.5 | 2.43× faster |
| reshape | 1,024 elements | 663.3 | 273.1 | 2.43× faster |
| integer not equal | 3 elements, int64 | 383.1 | 157.7 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,492.0 | 5,137.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.0 | 528.5 | 2.43× faster |
| operator.right shift | 3 elements | 404.9 | 166.3 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,876.0 | 2,002.5 | 2.43× faster |
| isscalar | 3 elements | 674.3 | 276.9 | 2.44× faster |
| tan | 3 elements | 359.8 | 147.7 | 2.44× faster |
| atleast 2d | 3 elements | 472.7 | 193.9 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,150.0 | 1,290.0 | 2.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,823.0 | 746.4 | 2.44× faster |
| atleast 2d | 1,024 elements | 473.2 | 193.7 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,267.0 | 2,155.5 | 2.44× faster |
| arange | 3 elements | 354.0 | 144.8 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,112.5 | 455.0 | 2.45× faster |
| shape | 1,024 elements | 205.4 | 84.0 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 647.0 | 264.5 | 2.45× faster |
| integer operator.power | 3 elements, int64 | 395.5 | 161.6 | 2.45× faster |
| transpose | 1 × 3 | 361.4 | 147.5 | 2.45× faster |
| bitwise and | 1,024 elements | 704.7 | 287.5 | 2.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,344.5 | 548.5 | 2.45× faster |
| integer maximum | 3 elements, int64 | 372.4 | 151.9 | 2.45× faster |
| integer minimum | 3 elements, int64 | 371.5 | 151.5 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,422.5 | 580.0 | 2.45× faster |
| bitwise xor | 1,024 elements | 710.0 | 289.4 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 952.8 | 388.2 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,932.5 | 2,008.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,189.0 | 7,404.5 | 2.46× faster |
| isfinite | 3 elements | 376.6 | 153.3 | 2.46× faster |
| integer equal | 3 elements, int64 | 383.9 | 156.2 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,249.0 | 1,727.5 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 710.0 | 288.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,436.5 | 583.0 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.0 | 529.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,261.5 | 1,322.5 | 2.47× faster |
| bitwise invert | 3 elements | 333.3 | 135.1 | 2.47× faster |
| bitwise not | 3 elements | 333.6 | 135.2 | 2.47× faster |
| integer operator.equal | 1,024 elements, int64 | 667.7 | 270.3 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.0 | 520.0 | 2.47× faster |
| bincount | 3 elements | 364.1 | 147.2 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,113.5 | 1,663.0 | 2.47× faster |
| shape | 3 elements | 205.6 | 83.1 | 2.47× faster |
| maximum | 3 elements | 381.2 | 153.9 | 2.48× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,379.5 | 2,170.5 | 2.48× faster |
| arcsin | 1,024 elements | 6,239.1 | 2,516.9 | 2.48× faster |
| logical and | 1,024 elements | 1,613.1 | 650.7 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,988.0 | 2,012.0 | 2.48× faster |
| where(condition): 2d | 512 × 2 | 5,522.0 | 2,226.9 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,376.5 | 555.0 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,394.5 | 561.5 | 2.48× faster |
| pow | 3 elements | 411.1 | 165.5 | 2.48× faster |
| power | 3 elements | 410.5 | 165.2 | 2.48× faster |
| arctan | 1,024 elements | 6,228.9 | 2,506.3 | 2.49× faster |
| isscalar | 1,024 elements | 674.8 | 271.4 | 2.49× faster |
| greater | 3 elements | 391.8 | 157.5 | 2.49× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,356.0 | 2,151.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,224.5 | 6,914.0 | 2.49× faster |
| square | 1,024 elements | 705.5 | 282.9 | 2.49× faster |
| nonzero | 3 elements | 532.1 | 213.3 | 2.49× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.4 | 157.7 | 2.49× faster |
| log1p | 1,024 elements | 8,389.7 | 3,361.5 | 2.50× faster |
| integer absolute | 3 elements, int64 | 332.5 | 133.1 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,302.0 | 1,320.5 | 2.50× faster |
| unravel index | 3 elements | 783.6 | 313.2 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.0 | 537.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 519.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 383.5 | 153.0 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,380.5 | 550.5 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,991.0 | 1,591.0 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.5 | 157.2 | 2.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,622.3 | 646.2 | 2.51× faster |
| integer operator.not equal | 1,024 elements, int64 | 685.4 | 273.0 | 2.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,457.0 | 1,376.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,620.0 | 7,007.5 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 383.5 | 152.5 | 2.51× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.6 | 150.4 | 2.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,044.0 | 6,768.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,889.0 | 1,542.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,116.5 | 9,151.5 | 2.53× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,328.0 | 525.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,262.5 | 2,081.5 | 2.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,171.5 | 6,791.0 | 2.53× faster |
| operator.left shift | 3 elements | 416.3 | 164.5 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 256.5 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,089.0 | 2,008.0 | 2.53× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,046.0 | 807.0 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,945.5 | 5,104.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,663.5 | 1,442.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,543.5 | 1,394.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,380.5 | 8,799.5 | 2.54× faster |
| operator.xor | 3 elements | 405.7 | 159.4 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,774.5 | 3,052.5 | 2.55× faster |
| sign | 3 elements | 356.2 | 139.8 | 2.55× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.5 | 457.5 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 439.0 | 2.55× faster |
| interp | 3 elements | 772.2 | 302.8 | 2.55× faster |
| fmax | 3 elements | 426.8 | 167.3 | 2.55× faster |
| arccos | 3 elements | 366.9 | 143.7 | 2.55× faster |
| result type | 1,024 elements | 183.5 | 71.8 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,678.5 | 1,439.0 | 2.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,842.5 | 1,502.9 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,331.0 | 519.5 | 2.56× faster |
| copysign | 1,024 elements | 1,267.7 | 494.4 | 2.56× faster |
| in-place right shift | 1,024 elements | 1,286.0 | 501.0 | 2.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,927.9 | 3,476.6 | 2.57× faster |
| Output reuse: abs | 8 × 3, float64 | 389.0 | 151.4 | 2.57× faster |
| less | 3 elements | 405.5 | 157.8 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.5 | 545.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,148.0 | 3,170.0 | 2.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,390.5 | 540.5 | 2.57× faster |
| atleast 1d | 1,024 elements | 261.2 | 101.5 | 2.57× faster |
| positive | 3 elements | 334.5 | 129.9 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,723.0 | 8,423.5 | 2.58× faster |
| fmin | 3 elements | 426.6 | 165.4 | 2.58× faster |
| nvarray | 3 elements | 317.7 | 123.1 | 2.58× faster |
| interp.unordered | 3 elements | 797.0 | 308.6 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 718.0 | 278.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,409.5 | 8,672.5 | 2.58× faster |
| invert | 3 elements | 350.1 | 135.2 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,322.5 | 1,283.0 | 2.59× faster |
| minimum | 3 elements | 398.4 | 153.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,710.5 | 8,760.5 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,181.0 | 8,169.5 | 2.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,092.5 | 1,962.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,041.0 | 2,326.5 | 2.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,810.5 | 6,469.0 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 737.0 | 283.5 | 2.60× faster |
| Output reuse: rint | 8 × 3, float64 | 404.3 | 155.5 | 2.60× faster |
| diagonal | 1 × 3 | 627.2 | 241.1 | 2.60× faster |
| squeeze | 1 × 3 | 278.4 | 107.0 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,969.5 | 6,906.0 | 2.60× faster |
| logical xor | 1,024 elements | 1,606.3 | 617.1 | 2.60× faster |
| diagonal | 32 × 32 | 627.2 | 240.8 | 2.60× faster |
| log2 | 1,024 elements | 7,475.4 | 2,862.6 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 673.9 | 257.8 | 2.61× faster |
| Output reuse: invert | 8 × 3, int64 | 380.9 | 145.7 | 2.61× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,420.0 | 543.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,380.5 | 527.5 | 2.62× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,490.6 | 951.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,225.0 | 9,253.0 | 2.62× faster |
| reshape | 3 elements | 662.4 | 252.5 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,108.0 | 1,946.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,295.5 | 1,254.5 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 481.3 | 183.2 | 2.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,872.5 | 1,474.0 | 2.63× faster |
| unique: return counts | 512 elements | 12,489.5 | 4,752.0 | 2.63× faster |
| flip | 1,024 elements | 405.9 | 154.2 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,504.5 | 1,331.0 | 2.63× faster |
| minimum | 1,024 elements | 700.6 | 266.0 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.0 | 408.0 | 2.63× faster |
| flip | 3 elements | 406.7 | 154.3 | 2.64× faster |
| frombuffer.offset | 3 elements | 483.2 | 183.3 | 2.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,234.8 | 3,501.6 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,558.0 | 1,349.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,123.0 | 8,765.0 | 2.64× faster |
| sqrt | 3 elements | 326.9 | 123.9 | 2.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,249.6 | 851.6 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 713.5 | 270.0 | 2.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,955.7 | 739.0 | 2.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,074.5 | 6,449.5 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 658.0 | 248.5 | 2.65× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 735.0 | 277.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,361.0 | 2,401.0 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,798.5 | 1,433.0 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,356.5 | 9,550.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,230.0 | 2,346.0 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,394.0 | 523.5 | 2.66× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,739.8 | 1,028.8 | 2.66× faster |
| count nonzero | 3 elements | 274.2 | 102.9 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,262.0 | 473.5 | 2.67× faster |
| matmul | 1,024 elements | 893.4 | 334.7 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,874.5 | 9,313.5 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,424.5 | 2,030.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,554.0 | 2,450.0 | 2.68× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,426.0 | 533.0 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,447.5 | 541.0 | 2.68× faster |
| true divide | 3 elements | 358.6 | 134.0 | 2.68× faster |
| Output reuse: positive | 8 × 3, float64 | 392.6 | 146.7 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,352.0 | 505.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,443.0 | 2,406.5 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,431.5 | 1,281.0 | 2.68× faster |
| in-place floor divide | 3 elements | 916.5 | 342.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,460.5 | 2,035.5 | 2.68× faster |
| copy | 1,024 elements | 689.2 | 256.9 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.5 | 428.0 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,784.0 | 6,999.5 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.0 | 403.5 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,416.0 | 8,348.5 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,369.5 | 509.5 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 418.5 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,516.5 | 1,680.0 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.5 | 507.5 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.0 | 425.5 | 2.69× faster |
| integer operator.negative | 3 elements, int64 | 354.3 | 131.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,268.0 | 1,583.5 | 2.70× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.3 | 148.4 | 2.70× faster |
| integer true divide | 3 elements, int64 | 832.3 | 308.5 | 2.70× faster |
| operator.xor | 1,024 elements | 717.7 | 265.8 | 2.70× faster |
| Output reuse: isfinite | 8 × 3, float64 | 403.5 | 149.3 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.5 | 149.2 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 417.0 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.0 | 424.5 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,348.0 | 2,344.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,132.0 | 1,526.0 | 2.71× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,084.0 | 7,047.0 | 2.71× faster |
| dot | 1,024 elements | 639.0 | 235.9 | 2.71× faster |
| integer divide | 3 elements, int64 | 832.1 | 307.1 | 2.71× faster |
| maximum | 1,024 elements | 707.4 | 260.8 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,809.9 | 3,978.5 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 744.0 | 273.5 | 2.72× faster |
| random.randint | 1,024 elements | 11,903.3 | 4,370.8 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,837.0 | 1,408.0 | 2.73× faster |
| argmin | 1,024 elements | 1,121.8 | 411.6 | 2.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,654.5 | 1,340.0 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 768.0 | 281.5 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 353.6 | 129.6 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,754.0 | 1,742.0 | 2.73× faster |
| floor divide | 3 elements | 391.4 | 143.4 | 2.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,227.5 | 449.5 | 2.73× faster |
| vstack | 3 elements | 1,734.9 | 635.2 | 2.73× faster |
| arange | 1,024 elements | 679.5 | 248.7 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,896.5 | 1,790.0 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,569.5 | 2,036.0 | 2.74× faster |
| negative | 3 elements | 343.1 | 125.4 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 502.5 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,610.0 | 6,799.0 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 351.2 | 128.3 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,468.0 | 536.0 | 2.74× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.7 | 146.3 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.5 | 421.0 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,578.0 | 2,034.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 682.5 | 248.5 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 406.5 | 148.0 | 2.75× faster |
| Arguments: index range | 512 × 3, float64 | 26,996.5 | 9,822.5 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,857.1 | 4,676.5 | 2.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,449.0 | 527.0 | 2.75× faster |
| invert | 1,024 elements | 552.7 | 200.4 | 2.76× faster |
| arccos | 1,024 elements | 6,352.3 | 2,302.7 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,798.0 | 1,737.0 | 2.76× faster |
| stack | 1,024 elements | 2,523.7 | 913.3 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,561.0 | 1,288.5 | 2.76× faster |
| Output reuse: hypot | 8 × 3, float64 | 839.4 | 303.6 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,894.5 | 1,408.5 | 2.76× faster |
| absolute | 3 elements | 342.7 | 123.9 | 2.77× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,958.5 | 707.0 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,473.8 | 531.7 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 342.4 | 123.5 | 2.77× faster |
| abs | 3 elements | 342.8 | 123.6 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,548.0 | 1,279.0 | 2.77× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,996.0 | 719.0 | 2.78× faster |
| argwhere | 1,024 elements | 5,278.8 | 1,900.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 342.9 | 123.4 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,384.0 | 498.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,536.0 | 1,632.0 | 2.78× faster |
| Output reuse: clip | 8 × 3, float64 | 1,800.7 | 647.0 | 2.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 688.0 | 247.0 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,363.5 | 489.5 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 421.3 | 151.1 | 2.79× faster |
| divide | 3 elements | 374.6 | 134.3 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,083.4 | 388.4 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,332.0 | 1,192.0 | 2.80× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,246.3 | 803.2 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.0 | 406.0 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,947.0 | 6,763.5 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 404.0 | 2.80× faster |
| mod | 3 elements | 398.9 | 142.2 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 648.5 | 231.0 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 420.0 | 149.4 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,803.5 | 1,707.5 | 2.81× faster |
| integer positive | 1,024 elements, int64 | 621.6 | 220.6 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,384.5 | 1,555.5 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,462.0 | 1,227.5 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,447.0 | 513.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,910.0 | 1,386.0 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 421.2 | 149.3 | 2.82× faster |
| logical not | 3 elements | 355.0 | 125.6 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.5 | 399.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,539.0 | 1,604.5 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,406.5 | 497.0 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 421.6 | 148.9 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,161.0 | 1,116.0 | 2.83× faster |
| round.decimals | 3 elements | 2,347.2 | 828.5 | 2.83× faster |
| remainder | 3 elements | 398.9 | 140.8 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,413.0 | 498.5 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,416.0 | 499.5 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 422.4 | 149.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 421.7 | 148.6 | 2.84× faster |
| diag | 3 elements | 994.4 | 350.2 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,786.5 | 1,333.0 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,630.0 | 1,628.5 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,749.5 | 1,669.0 | 2.85× faster |
| Output reuse: negative | 8 × 3, float64 | 422.9 | 148.6 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,385.5 | 1,540.5 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,979.5 | 1,045.5 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 383.0 | 2.85× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,302.0 | 805.6 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,265.0 | 442.5 | 2.86× faster |
| random.rand | 3 elements | 498.1 | 174.2 | 2.86× faster |
| fliplr | 1,024 elements | 346.6 | 121.2 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,257.5 | 439.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,482.5 | 517.5 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 354.4 | 123.7 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,813.0 | 1,329.5 | 2.87× faster |
| column stack | 3 elements | 1,634.0 | 568.9 | 2.87× faster |
| fliplr | 3 elements | 346.3 | 120.4 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,432.5 | 1,539.5 | 2.88× faster |
| hypot | 1,024 elements | 9,107.1 | 3,162.8 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 426.5 | 2.88× faster |
| sort | 3 elements, non-monotonic | 808.8 | 280.3 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.5 | 1,542.0 | 2.89× faster |
| around.decimals | 3 elements | 2,405.6 | 832.8 | 2.89× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 744.0 | 257.5 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,453.5 | 1,538.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,391.5 | 480.5 | 2.90× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,653.8 | 3,323.7 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.0 | 398.5 | 2.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,450.4 | 842.1 | 2.91× faster |
| right shift | 1,024 elements | 831.6 | 285.7 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,505.5 | 1,204.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,419.5 | 487.5 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,573.0 | 1,913.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,494.5 | 513.0 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,224.1 | 419.7 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,415.0 | 484.5 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,357.5 | 5,253.5 | 2.92× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 702.0 | 240.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,350.5 | 461.0 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,304.0 | 445.0 | 2.93× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 704.0 | 240.0 | 2.93× faster |
| left shift | 1,024 elements | 740.7 | 252.1 | 2.94× faster |
| integer operator.positive | 3 elements, int64 | 366.2 | 124.6 | 2.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,787.0 | 1,288.5 | 2.94× faster |
| sign | 1,024 elements | 1,223.3 | 416.2 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,712.5 | 1,602.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,962.0 | 1,346.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,827.0 | 5,026.5 | 2.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,441.5 | 488.5 | 2.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.5 | 1,550.0 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,469.0 | 1,512.0 | 2.96× faster |
| bitwise not | 1,024 elements | 572.0 | 193.5 | 2.96× faster |
| diag | 32 elements | 1,326.2 | 448.3 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.0 | 388.0 | 2.96× faster |
| linspace: dtype=float64 | 512 samples | 5,614.6 | 1,896.9 | 2.96× faster |
| in-place left shift | 1,024 elements | 1,178.5 | 398.0 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,973.0 | 1,004.0 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,613.5 | 1,557.0 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,930.5 | 6,047.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.5 | 450.0 | 2.97× faster |
| linspace: dtype=bool | 512 samples | 6,257.8 | 2,109.3 | 2.97× faster |
| array equiv | 1,024 elements | 1,977.0 | 666.2 | 2.97× faster |
| ptp | 1,024 elements | 2,531.9 | 852.5 | 2.97× faster |
| broadcast arrays | 3 elements | 1,044.9 | 351.4 | 2.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,086.5 | 1,710.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,165.0 | 1,063.5 | 2.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,983.5 | 6,039.0 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 369.3 | 124.0 | 2.98× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,574.0 | 1,534.5 | 2.98× faster |
| broadcast arrays | 1,024 elements | 1,051.9 | 352.7 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,955.0 | 4,342.0 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,436.5 | 5,173.0 | 2.98× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,284.5 | 1,435.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,253.0 | 1,089.5 | 2.99× faster |
| bitwise invert | 1,024 elements | 579.0 | 193.9 | 2.99× faster |
| operator.matmul | 1,024 elements | 902.1 | 302.1 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.5 | 449.5 | 2.99× faster |
| array equal | 1,024 elements | 1,671.6 | 559.4 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.0 | 429.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,844.5 | 4,964.0 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.5 | 380.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,415.0 | 472.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,893.5 | 1,296.0 | 3.00× faster |
| in-place power | 3 elements | 418.0 | 139.0 | 3.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,595.5 | 1,527.5 | 3.01× faster |
| expm1 | 1,024 elements | 7,488.8 | 2,488.9 | 3.01× faster |
| ix  | 1,024 elements | 1,933.6 | 641.7 | 3.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,919.0 | 1,300.5 | 3.01× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,193.0 | 395.0 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,744.5 | 1,239.5 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,763.5 | 1,576.5 | 3.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,812.0 | 1,261.0 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,706.5 | 1,224.5 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,264.0 | 417.5 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,153.5 | 381.0 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.5 | 386.5 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,262.5 | 1,737.5 | 3.03× faster |
| logical not | 1,024 elements | 1,086.7 | 358.6 | 3.03× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,134.8 | 1,691.5 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,281.5 | 422.0 | 3.04× faster |
| fmin.different | 3 elements | 388.6 | 127.9 | 3.04× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,084.7 | 356.9 | 3.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,719.0 | 1,222.5 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,783.5 | 586.0 | 3.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,572.2 | 843.9 | 3.05× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,471.3 | 482.3 | 3.05× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,497.6 | 490.9 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,009.0 | 1,314.0 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,430.0 | 468.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,043.5 | 1,323.5 | 3.06× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,105.0 | 361.5 | 3.06× faster |
| flatnonzero | 3 elements | 911.8 | 298.1 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,902.0 | 1,602.5 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.0 | 1,235.5 | 3.06× faster |
| 3D vector negation | pre-existing rows | 362.9 | 118.6 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,649.0 | 1,519.0 | 3.06× faster |
| inner | 1,024 elements | 871.5 | 284.7 | 3.06× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,001.6 | 326.8 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,901.5 | 1,272.5 | 3.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,399.6 | 7,630.7 | 3.07× faster |
| 2D vector negation | pre-existing rows | 362.6 | 118.2 | 3.07× faster |
| round.decimals | 1,024 elements | 3,799.9 | 1,238.0 | 3.07× faster |
| integer operator.true divide | 3 elements, int64 | 865.0 | 281.8 | 3.07× faster |
| bool | scalar 1,024 | 255.8 | 83.3 | 3.07× faster |
| ix  | 3 elements | 1,924.8 | 626.6 | 3.07× faster |
| linspace: dtype=int64 | 512 samples | 6,950.1 | 2,261.0 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,667.1 | 4,444.8 | 3.07× faster |
| bool | scalar 3 | 255.6 | 83.1 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,879.5 | 1,260.5 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,849.0 | 1,250.5 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,993.9 | 4,869.0 | 3.08× faster |
| squared length | 1,024 elements | 707.7 | 229.7 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,398.5 | 453.5 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.5 | 1,233.0 | 3.08× faster |
| in-place power | 1,024 elements | 721.0 | 233.5 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,321.0 | 1,399.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,033.5 | 1,305.0 | 3.09× faster |
| operator.left shift | 1,024 elements | 752.4 | 243.1 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,317.0 | 425.5 | 3.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,316.0 | 425.0 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,490.5 | 1,773.0 | 3.10× faster |
| around.decimals | 1,024 elements | 3,868.5 | 1,249.2 | 3.10× faster |
| operator.right shift | 1,024 elements | 856.8 | 276.6 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.0 | 428.0 | 3.10× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,499.8 | 484.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,808.5 | 1,229.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,323.5 | 3,654.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.5 | 409.0 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,644.0 | 6,984.0 | 3.10× faster |
| Arguments: take clip | 8 × 3, float64 | 992.3 | 320.1 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,304.5 | 3,646.0 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,391.5 | 448.5 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.5 | 441.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,052.5 | 3,876.5 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,391.5 | 447.5 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,411.5 | 453.5 | 3.11× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,918.9 | 616.4 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,428.0 | 1,422.0 | 3.11× faster |
| vecdot | 1,024 elements | 845.9 | 271.3 | 3.12× faster |
| Array method: prod | 3 elements | 659.0 | 211.2 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,949.4 | 944.4 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.5 | 406.0 | 3.13× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,807.3 | 576.6 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,309.8 | 417.6 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,616.0 | 3,701.5 | 3.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,241.5 | 1,351.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,571.0 | 1,453.5 | 3.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,280.0 | 407.0 | 3.14× faster |
| Array method: sum | 1,024 elements | 769.5 | 244.3 | 3.15× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,573.3 | 3,038.5 | 3.15× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,345.5 | 426.5 | 3.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,908.6 | 604.8 | 3.16× faster |
| Output reuse: radians | 512 × 3, float64 | 2,427.3 | 768.8 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.5 | 413.0 | 3.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 684.1 | 216.1 | 3.17× faster |
| distance | 1,024 elements | 2,423.4 | 764.6 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,527.0 | 1,428.0 | 3.17× faster |
| eye | 2 × 2 | 1,039.7 | 327.7 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,423.0 | 448.0 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,369.5 | 431.0 | 3.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,722.0 | 1,170.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,605.0 | 1,446.0 | 3.18× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,679.0 | 1,154.5 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,440.5 | 1,707.0 | 3.19× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.5 | 436.5 | 3.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,188.5 | 372.8 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,499.0 | 3,919.5 | 3.19× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,742.5 | 6,816.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,469.5 | 1,713.0 | 3.19× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,197.5 | 375.0 | 3.19× faster |
| Array protocol: contains | 1,024 int64 elements | 1,832.4 | 573.6 | 3.19× faster |
| isneginf | 1,024 elements | 1,765.6 | 552.4 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,303.5 | 3,848.0 | 3.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,907.0 | 909.1 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.0 | 423.5 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,531.5 | 3,601.5 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,499.5 | 3,903.5 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.5 | 422.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,607.5 | 1,436.0 | 3.21× faster |
| Arguments: searchsorted right | 512 elements | 1,002.6 | 312.4 | 3.21× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,335.4 | 2,283.3 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,542.0 | 1,413.5 | 3.21× faster |
| all | 1,024 elements | 2,089.1 | 650.0 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,420.0 | 5,730.0 | 3.21× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.5 | 418.5 | 3.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,497.5 | 5,744.5 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,328.0 | 1,032.0 | 3.22× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.6 | 434.1 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,274.5 | 395.0 | 3.23× faster |
| array equiv | 3 elements | 1,540.8 | 477.3 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,407.5 | 1,983.0 | 3.23× faster |
| rad2deg | 1,024 elements | 1,757.7 | 543.7 | 3.23× faster |
| outer | 1,024 elements | 11,308.2 | 3,497.9 | 3.23× faster |
| degrees | 1,024 elements | 1,759.5 | 543.5 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,940.5 | 907.8 | 3.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,314.5 | 1,023.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,295.5 | 3,484.5 | 3.24× faster |
| Output reuse: stack | 8 × 3, float64 | 2,238.0 | 688.1 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 2,255.9 | 693.4 | 3.25× faster |
| integer operator.invert | 1,024 elements, int64 | 617.3 | 189.6 | 3.26× faster |
| radians | 1,024 elements | 1,762.8 | 541.4 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.3 | 113.7 | 3.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,094.0 | 1,868.5 | 3.26× faster |
| deg2rad | 1,024 elements | 1,767.6 | 541.8 | 3.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.0 | 420.5 | 3.26× faster |
| Output reuse: round | 512 × 3, float64 | 1,401.7 | 429.3 | 3.27× faster |
| linspace: retstep=True | 512 samples | 5,173.2 | 1,582.0 | 3.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 688.2 | 210.4 | 3.27× faster |
| moveaxis | 1 × 3 | 2,169.1 | 663.1 | 3.27× faster |
| full | 1,024 elements | 992.5 | 303.2 | 3.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,884.5 | 1,490.5 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,864.0 | 1,179.0 | 3.28× faster |
| log10 | 1,024 elements | 9,427.2 | 2,875.2 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,522.0 | 1,378.0 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,386.0 | 422.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,404.0 | 3,471.0 | 3.29× faster |
| moveaxis | 16 × 64 | 2,163.5 | 658.3 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,442.0 | 1,349.0 | 3.29× faster |
| stack | 3 elements | 1,825.5 | 553.8 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 705.5 | 213.9 | 3.30× faster |
| nanmax | 1,024 elements, finite/NaN | 2,936.0 | 889.1 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,911.5 | 1,182.0 | 3.31× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,456.7 | 439.3 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 998.5 | 301.0 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,439.5 | 433.5 | 3.32× faster |
| Array method: max | 3 elements | 546.2 | 164.2 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,683.5 | 1,407.5 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,380.5 | 414.5 | 3.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,077.0 | 923.6 | 3.33× faster |
| Arguments: unique equal nan | 512 elements | 11,237.2 | 3,371.9 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,416.0 | 7,923.2 | 3.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,575.5 | 5,570.0 | 3.33× faster |
| cumsum | 1,024 elements | 3,913.7 | 1,169.9 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 894.4 | 267.3 | 3.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,590.0 | 1,371.5 | 3.35× faster |
| Array method: min | 3 elements | 542.8 | 162.1 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,723.0 | 3,500.5 | 3.35× faster |
| Output reuse: argmax | 8 × 3, float64 | 896.1 | 267.5 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,003.0 | 298.5 | 3.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,752.5 | 521.5 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,733.1 | 515.7 | 3.36× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,389.9 | 711.0 | 3.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,734.5 | 1,705.5 | 3.36× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,416.7 | 421.1 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,454.5 | 1,323.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,672.5 | 3,458.5 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 3,960.5 | 3.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,577.5 | 1,353.5 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,158.5 | 3,888.5 | 3.38× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,953.0 | 576.4 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,978.0 | 3,239.5 | 3.39× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,452.5 | 722.8 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,154.0 | 1,813.5 | 3.39× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,588.7 | 3,414.5 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,000.0 | 3,240.5 | 3.39× faster |
| integer operator.positive | 1,024 elements, int64 | 644.1 | 189.7 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,901.0 | 3,503.5 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,169.0 | 3,871.5 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,590.4 | 1,055.4 | 3.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,092.5 | 1,789.5 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,907.0 | 1,441.0 | 3.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,349.5 | 395.5 | 3.41× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,350.0 | 687.5 | 3.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,776.5 | 1,397.0 | 3.42× faster |
| array equal | 3 elements | 1,296.4 | 378.9 | 3.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,509.0 | 1,314.0 | 3.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,661.6 | 3,976.6 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,880.5 | 3,166.5 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,088.0 | 3,221.0 | 3.44× faster |
| trace | 32 × 32 | 1,062.4 | 308.5 | 3.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,230.0 | 647.5 | 3.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,141.0 | 331.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,941.5 | 3,462.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,796.0 | 1,389.0 | 3.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,227.3 | 644.2 | 3.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,843.5 | 1,400.5 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,462.5 | 3,892.5 | 3.46× faster |
| take | 3 elements | 880.6 | 254.6 | 3.46× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,472.6 | 425.7 | 3.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,641.8 | 1,052.7 | 3.46× faster |
| full like | 1,024 elements | 1,194.6 | 344.9 | 3.46× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,228.0 | 354.5 | 3.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,641.4 | 1,050.7 | 3.47× faster |
| eye | 32 × 32 | 1,473.3 | 425.0 | 3.47× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,387.5 | 400.0 | 3.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,745.0 | 1,078.5 | 3.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,992.5 | 1,437.0 | 3.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,413.1 | 406.4 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.5 | 1,392.0 | 3.48× faster |
| hstack | 1,024 elements | 1,854.1 | 533.1 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,751.5 | 3,086.5 | 3.48× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,177.5 | 624.0 | 3.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,904.0 | 1,404.5 | 3.49× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,471.0 | 1,278.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,650.0 | 1,327.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,956.5 | 1,129.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,192.5 | 625.5 | 3.51× faster |
| diff | 3 elements | 1,811.7 | 516.8 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,854.0 | 1,384.0 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,942.0 | 5,961.0 | 3.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,959.5 | 1,126.5 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,596.5 | 5,574.0 | 3.52× faster |
| Output reuse: positive | 512 × 3, float64 | 1,004.6 | 285.7 | 3.52× faster |
| cross | 1,024 × 3 | 22,624.3 | 6,409.7 | 3.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,474.0 | 700.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,856.0 | 1,091.0 | 3.53× faster |
| linspace: endpoint=False | 512 samples | 4,626.3 | 1,308.1 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,501.0 | 6,062.5 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,178.5 | 1,740.5 | 3.55× faster |
| Array method: any | 3 elements | 1,164.3 | 327.8 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,950.5 | 5,615.5 | 3.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 671.9 | 189.1 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,599.5 | 1,012.5 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,322.1 | 933.8 | 3.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,300.0 | 5,401.5 | 3.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,369.0 | 663.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,731.0 | 3,000.5 | 3.58× faster |
| take | 1,024 elements | 2,277.1 | 635.8 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,557.0 | 7,692.0 | 3.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,402.5 | 670.5 | 3.58× faster |
| trace | 1 × 3 | 1,039.5 | 290.0 | 3.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.5 | 206.5 | 3.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,412.0 | 672.5 | 3.59× faster |
| logical or | 1,024 elements | 1,616.5 | 450.7 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,842.0 | 5,530.0 | 3.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,294.0 | 639.0 | 3.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,261.0 | 629.5 | 3.59× faster |
| sin | 1,024 elements | 6,830.6 | 1,900.2 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,741.0 | 1,318.5 | 3.60× faster |
| isposinf | 1,024 elements | 2,225.5 | 618.8 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,307.5 | 641.5 | 3.60× faster |
| Output reuse: maximum | 8 × 3, float64 | 681.7 | 188.8 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,982.0 | 6,085.0 | 3.61× faster |
| Arguments: fromiter count | 512 Python integers | 10,267.3 | 2,838.7 | 3.62× faster |
| sin out | 512 elements | 4,063.9 | 1,123.4 | 3.62× faster |
| Output reuse: minimum | 8 × 3, float64 | 681.3 | 188.3 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,271.0 | 627.5 | 3.62× faster |
| Output reuse: cos | 512 × 3, float64 | 10,650.2 | 2,935.9 | 3.63× faster |
| linalg.norm | 1,024 elements | 1,149.4 | 316.6 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,606.5 | 3,471.0 | 3.63× faster |
| Output reuse: fmax | 8 × 3, float64 | 747.1 | 205.2 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.5 | 1,259.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,618.5 | 3,460.0 | 3.65× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,170.6 | 320.9 | 3.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 574.1 | 157.3 | 3.65× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,894.6 | 518.7 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,542.0 | 969.5 | 3.65× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 717.5 | 196.0 | 3.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,134.5 | 1,948.5 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.0 | 1,253.0 | 3.66× faster |
| cos | 1,024 elements | 7,609.3 | 2,077.5 | 3.66× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,531.5 | 418.0 | 3.66× faster |
| nanmin | 1,024 elements, finite/NaN | 2,954.4 | 805.8 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,134.5 | 1,127.5 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,298.0 | 1,989.5 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,724.7 | 1,014.1 | 3.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,445.0 | 665.0 | 3.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.5 | 1,249.5 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,730.5 | 1,283.0 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,760.0 | 3,460.5 | 3.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,182.0 | 1,404.5 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 28,837.8 | 7,808.9 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 932.5 | 252.3 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,698.5 | 1,541.0 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,999.0 | 1,348.5 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,518.0 | 1,758.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,388.5 | 644.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,252.0 | 606.5 | 3.71× faster |
| rollaxis | 1 × 3 | 645.4 | 173.7 | 3.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,405.0 | 647.0 | 3.72× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,517.5 | 676.5 | 3.72× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,305.0 | 619.0 | 3.72× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,463.5 | 661.5 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,982.5 | 3,485.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,259.5 | 606.5 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,299.0 | 616.5 | 3.73× faster |
| rollaxis | 16 × 64 | 646.5 | 173.1 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.5 | 1,232.5 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,384.0 | 1,440.0 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,737.0 | 1,533.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.0 | 1,220.0 | 3.75× faster |
| amin | 1,024 elements | 1,471.9 | 392.6 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,790.0 | 1,544.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,552.5 | 679.5 | 3.76× faster |
| intp | scalar 3 | 306.4 | 81.3 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,640.5 | 1,230.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,766.5 | 1,527.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,957.5 | 1,310.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,413.0 | 3.79× faster |
| ravel multi index | 3 elements | 981.2 | 258.8 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 969.3 | 255.3 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,831.5 | 5,201.5 | 3.81× faster |
| fromiter | 1,024 elements | 19,916.4 | 5,217.8 | 3.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 658.9 | 172.2 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,469.0 | 1,429.0 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 848.0 | 221.4 | 3.83× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,139.1 | 296.4 | 3.84× faster |
| intp | scalar 1,024 | 311.8 | 81.1 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 873.8 | 227.0 | 3.85× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,143.3 | 296.8 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,067.5 | 1,315.5 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,531.5 | 1,435.0 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,099.5 | 1,321.0 | 3.86× faster |
| int64 | scalar 1,024 | 314.0 | 81.3 | 3.86× faster |
| Output reuse: sin | 512 × 3, float64 | 10,504.2 | 2,717.6 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 878.0 | 226.1 | 3.88× faster |
| int64 | scalar 3 | 316.6 | 81.5 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,058.0 | 1,300.0 | 3.89× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,196.5 | 564.5 | 3.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,585.5 | 662.5 | 3.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,924.7 | 748.7 | 3.91× faster |
| ones | 1,024 elements | 1,087.0 | 278.0 | 3.91× faster |
| identity | 2 × 2 | 1,375.2 | 351.5 | 3.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,404.0 | 614.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,049.5 | 1,288.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.0 | 1,299.5 | 3.92× faster |
| fabs | 1,024 elements | 1,795.8 | 457.4 | 3.93× faster |
| Output reuse: equal | 8 × 3, float64 | 668.0 | 170.1 | 3.93× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,300.8 | 1,349.0 | 3.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,721.5 | 438.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,212.0 | 1,326.0 | 3.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,664.5 | 1,441.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,947.5 | 1,258.0 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 868.9 | 220.9 | 3.93× faster |
| 2D vector addition | indexed row, tuple as right operand | 889.8 | 226.1 | 3.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,402.5 | 609.5 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,741.2 | 441.3 | 3.95× faster |
| Output reuse: greater | 8 × 3, float64 | 668.6 | 169.4 | 3.95× faster |
| clip | 1,024 elements | 2,362.6 | 598.5 | 3.95× faster |
| Output reuse: less | 8 × 3, float64 | 664.0 | 168.2 | 3.95× faster |
| Output reuse: tan | 512 × 3, float64 | 11,897.3 | 3,010.4 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 892.2 | 225.7 | 3.95× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,969.5 | 5,808.0 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,741.9 | 440.0 | 3.96× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,346.0 | 592.5 | 3.96× faster |
| Output reuse: greater equal | 8 × 3, float64 | 662.8 | 167.3 | 3.96× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,452.0 | 617.5 | 3.97× faster |
| expand dims | 1,024 elements | 1,280.6 | 322.4 | 3.97× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,416.0 | 608.0 | 3.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,190.5 | 299.0 | 3.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,435.5 | 611.5 | 3.98× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,886.9 | 1,726.3 | 3.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,382.0 | 596.5 | 3.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,520.5 | 630.5 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,297.5 | 574.0 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 905.8 | 226.1 | 4.01× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,502.2 | 374.7 | 4.01× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,394.0 | 597.0 | 4.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,488.5 | 620.5 | 4.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 576.0 | 4.01× faster |
| Output reuse: less equal | 8 × 3, float64 | 668.3 | 166.4 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,371.5 | 590.0 | 4.02× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,241.5 | 557.0 | 4.02× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,276.0 | 565.5 | 4.02× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,292.5 | 815.5 | 4.04× faster |
| 3D vector addition | indexed row, tuple as right operand | 926.0 | 229.2 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 881.0 | 218.0 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 921.2 | 227.9 | 4.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,994.0 | 1,234.5 | 4.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,472.5 | 611.0 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,394.0 | 591.5 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 893.0 | 220.4 | 4.05× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,618.5 | 646.0 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,378.5 | 586.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,537.5 | 625.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 911.3 | 224.3 | 4.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,729.0 | 917.0 | 4.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,120.0 | 5,188.5 | 4.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,602.5 | 638.0 | 4.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,528.0 | 619.5 | 4.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,344.4 | 819.4 | 4.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,260.0 | 553.0 | 4.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,319.0 | 567.0 | 4.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,452.0 | 4,999.5 | 4.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,319.5 | 1,297.5 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,636.5 | 1,374.0 | 4.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,239.5 | 1,277.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,533.5 | 617.0 | 4.11× faster |
| identity | 32 × 32 | 1,837.0 | 447.1 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 886.8 | 215.8 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,397.0 | 583.0 | 4.11× faster |
| in-place bitwise and | 1,024 elements | 1,143.5 | 278.0 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.0 | 361.5 | 4.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,905.0 | 5,324.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,310.0 | 561.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,529.0 | 614.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,657.0 | 887.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,624.5 | 636.5 | 4.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,439.3 | 833.3 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,733.0 | 1,389.0 | 4.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,841.0 | 930.5 | 4.13× faster |
| broadcast shapes | 1,024 elements | 1,134.4 | 274.8 | 4.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,570.5 | 622.5 | 4.13× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,544.0 | 616.0 | 4.13× faster |
| meshgrid | two 32-element vectors | 11,469.1 | 2,773.9 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,444.5 | 590.5 | 4.14× faster |
| in-place bitwise xor | 1,024 elements | 1,153.0 | 278.5 | 4.14× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,417.0 | 342.0 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,621.5 | 5,218.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,320.5 | 560.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,460.5 | 593.5 | 4.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,356.5 | 567.5 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,669.5 | 1,124.5 | 4.15× faster |
| tan | 1,024 elements | 8,160.5 | 1,964.7 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,275.5 | 1,270.0 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,426.0 | 343.0 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 947.1 | 227.2 | 4.17× faster |
| Array protocol: iter | 3 int64 elements | 575.4 | 138.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,265.0 | 1,262.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,902.0 | 1,414.5 | 4.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,488.5 | 596.0 | 4.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,351.0 | 563.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,609.0 | 1,822.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,523.5 | 603.5 | 4.18× faster |
| amax | 1,024 elements | 1,464.1 | 349.6 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,520.5 | 601.5 | 4.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,578.0 | 615.0 | 4.19× faster |
| expand dims | 3 elements | 1,350.3 | 322.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,005.0 | 1,193.5 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,347.5 | 559.0 | 4.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,904.0 | 1,882.0 | 4.20× faster |
| broadcast shapes | 3 elements | 1,154.0 | 274.7 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,388.5 | 568.5 | 4.20× faster |
| full like | 3 elements | 896.6 | 213.4 | 4.20× faster |
| repeat | 3 elements | 825.6 | 196.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,149.0 | 1,225.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,419.5 | 575.5 | 4.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,810.8 | 430.3 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,818.5 | 5,175.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,468.5 | 585.5 | 4.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,156.5 | 1,223.0 | 4.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,823.2 | 668.8 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,822.6 | 431.4 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,268.0 | 300.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,507.0 | 1,302.5 | 4.23× faster |
| array | 1,024 elements | 29,720.9 | 7,028.6 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,533.0 | 362.5 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,315.0 | 1,255.5 | 4.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,410.5 | 568.5 | 4.24× faster |
| positive | 1,024 elements | 837.6 | 197.5 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,427.5 | 571.5 | 4.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,747.5 | 5,353.5 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,348.0 | 1,022.5 | 4.25× faster |
| full | 3 elements | 710.5 | 166.9 | 4.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,350.5 | 552.0 | 4.26× faster |
| 3D vector addition | indexed row, tuple as left operand | 973.6 | 228.6 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,345.5 | 550.5 | 4.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,818.6 | 661.4 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,804.0 | 892.5 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,586.5 | 1,309.5 | 4.27× faster |
| where | 3 elements | 836.3 | 196.0 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.0 | 342.5 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,356.0 | 1,250.5 | 4.28× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,165.5 | 272.0 | 4.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,262.5 | 994.5 | 4.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,732.5 | 870.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,451.5 | 568.5 | 4.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,317.5 | 305.5 | 4.31× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,439.0 | 565.0 | 4.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,713.0 | 5,027.0 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,034.5 | 239.5 | 4.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,589.7 | 1,988.1 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,291.0 | 1,224.5 | 4.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,434.0 | 791.8 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,447.5 | 564.0 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,625.0 | 5,210.5 | 4.34× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,652.0 | 1,070.5 | 4.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,322.0 | 533.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,780.0 | 1,556.0 | 4.36× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,477.0 | 1,256.7 | 4.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,725.6 | 2,001.8 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,038.0 | 1,155.5 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,756.5 | 1,090.0 | 4.36× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,963.3 | 908.0 | 4.36× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,469.0 | 336.0 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,509.5 | 345.0 | 4.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,466.0 | 1,020.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,191.0 | 1,183.5 | 4.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,530.5 | 1,032.0 | 4.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,070.8 | 2,292.7 | 4.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,517.5 | 573.0 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,490.0 | 339.0 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,174.5 | 267.0 | 4.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,612.0 | 1,048.0 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,147.0 | 260.0 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,336.0 | 302.5 | 4.42× faster |
| interp | 1,024 elements | 7,277.3 | 1,645.7 | 4.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,552.5 | 1,028.5 | 4.43× faster |
| broadcast to | 3 elements | 2,090.1 | 471.6 | 4.43× faster |
| Output reuse: std | 512 × 3, float64 | 29,258.6 | 6,601.0 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,146.5 | 258.5 | 4.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,312.5 | 521.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,218.5 | 1,174.0 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 318.0 | 4.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,398.5 | 539.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.5 | 1,020.0 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,178.0 | 264.5 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,467.0 | 329.0 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,210.0 | 495.5 | 4.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 752.0 | 168.5 | 4.46× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,397.0 | 537.0 | 4.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,345.0 | 525.0 | 4.47× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,368.0 | 530.0 | 4.47× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,368.5 | 530.0 | 4.47× faster |
| linalg.det | 32 × 32 | 9,757.9 | 2,179.1 | 4.48× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,496.0 | 555.0 | 4.50× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,704.3 | 2,156.7 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,403.5 | 534.0 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,175.5 | 4,475.5 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,152.5 | 255.5 | 4.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.5 | 247.5 | 4.51× faster |
| Output reuse: var | 512 × 3, float64 | 28,178.9 | 6,241.3 | 4.51× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,490.5 | 550.5 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,068.0 | 5,979.0 | 4.53× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.5 | 561.5 | 4.53× faster |
| determinant | 32 × 32 | 9,734.5 | 2,149.7 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,457.0 | 542.5 | 4.53× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 749.3 | 165.3 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,150.5 | 1,135.5 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,118.5 | 1,127.0 | 4.54× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,112.8 | 2,661.8 | 4.55× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,878.1 | 2,168.3 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,189.5 | 260.5 | 4.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,309.5 | 286.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,354.0 | 515.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,451.5 | 973.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,794.5 | 1,048.5 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,533.5 | 6,019.0 | 4.57× faster |
| broadcast to | 1,024 elements | 2,115.8 | 462.4 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,801.5 | 1,049.0 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,458.5 | 537.0 | 4.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,446.0 | 315.5 | 4.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,416.2 | 526.6 | 4.59× faster |
| count nonzero | 1,024 elements | 784.4 | 170.9 | 4.59× faster |
| ravel multi index | 1,024 elements | 5,809.9 | 1,265.3 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,053.0 | 1,316.0 | 4.60× faster |
| integer abs | 3 elements, int64 | 622.0 | 135.2 | 4.60× faster |
| in-place bitwise or | 1,024 elements | 1,202.0 | 261.0 | 4.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 238.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 520.0 | 4.61× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,065.5 | 1,099.5 | 4.61× faster |
| round | 1,024 elements | 1,302.5 | 282.7 | 4.61× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 940.5 | 204.0 | 4.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,396.4 | 736.2 | 4.61× faster |
| integer power | 1,024 elements, int64 | 2,400.7 | 519.8 | 4.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,302.0 | 498.0 | 4.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,253.0 | 920.0 | 4.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 944.0 | 204.0 | 4.63× faster |
| integer pow | 1,024 elements, int64 | 2,402.7 | 518.9 | 4.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,482.0 | 320.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,327.5 | 502.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,474.0 | 532.5 | 4.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.5 | 245.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,847.5 | 1,258.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,406.0 | 517.5 | 4.65× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 771.1 | 165.8 | 4.65× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,365.1 | 1,153.4 | 4.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,330.5 | 286.0 | 4.65× faster |
| nonzero | 1,024 elements | 2,959.1 | 636.0 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,216.0 | 261.0 | 4.66× faster |
| around | 1,024 elements | 1,499.6 | 321.8 | 4.66× faster |
| indices | 32 × 32 | 3,204.9 | 687.1 | 4.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 243.5 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,495.5 | 320.5 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,258.0 | 269.0 | 4.68× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.5 | 164.7 | 4.68× faster |
| Output reuse: left shift | 8 × 3, int64 | 762.3 | 162.8 | 4.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,368.5 | 505.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,830.0 | 1,243.0 | 4.69× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,536.4 | 1,606.1 | 4.69× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,691.9 | 6,325.6 | 4.69× faster |
| flatnonzero | 1,024 elements | 3,386.3 | 721.4 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,803.0 | 4,430.0 | 4.70× faster |
| Array method: any | 1,024 elements | 1,544.1 | 328.8 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 716.9 | 152.6 | 4.70× faster |
| unique: return index | 512 elements | 14,498.4 | 3,080.3 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,340.0 | 496.0 | 4.72× faster |
| result type | 3 elements | 352.1 | 74.6 | 4.72× faster |
| Arguments: std correction | 512 × 3, float64 | 29,780.4 | 6,307.4 | 4.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,460.5 | 521.0 | 4.72× faster |
| Arguments: var correction | 512 × 3, float64 | 28,527.7 | 6,040.3 | 4.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,678.5 | 4,584.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,933.5 | 1,889.0 | 4.73× faster |
| interp.unordered | 1,024 elements | 61,377.4 | 12,974.9 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,185.0 | 250.5 | 4.73× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.0 | 242.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,311.5 | 488.5 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,224.0 | 470.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,324.5 | 491.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 701.7 | 148.2 | 4.73× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,290.5 | 272.5 | 4.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,249.0 | 474.0 | 4.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,048.5 | 1,064.0 | 4.74× faster |
| vecdot | 3 elements | 734.6 | 154.8 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 964.0 | 203.0 | 4.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,744.3 | 6,048.3 | 4.75× faster |
| integer operator.power | 1,024 elements, int64 | 2,432.5 | 511.5 | 4.76× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.0 | 238.0 | 4.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,485.0 | 312.0 | 4.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,095.0 | 1,069.5 | 4.76× faster |
| bincount | 1,024 elements | 1,275.5 | 267.7 | 4.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,681.0 | 1,820.5 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 716.1 | 150.1 | 4.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,345.7 | 1,120.4 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,564.5 | 4,517.0 | 4.77× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 960.0 | 201.0 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,328.5 | 4,463.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,539.0 | 531.0 | 4.78× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,831.0 | 6,238.1 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,302.0 | 4,454.0 | 4.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,751.5 | 1,199.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,446.5 | 510.0 | 4.80× faster |
| matmul | 3 elements | 790.1 | 164.6 | 4.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,023.5 | 1,254.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,241.0 | 466.5 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 994.5 | 207.0 | 4.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,642.5 | 4,504.5 | 4.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,971.5 | 4,571.5 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 718.9 | 149.4 | 4.81× faster |
| ones like | 1,024 elements | 1,410.9 | 293.0 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,313.5 | 272.5 | 4.82× faster |
| 2D vector addition | existing row, tuple as left operand | 720.5 | 149.4 | 4.82× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,016.8 | 832.8 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,301.5 | 477.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,456.5 | 509.0 | 4.83× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,799.6 | 5,964.7 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,386.5 | 493.5 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 717.8 | 148.4 | 4.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,054.2 | 1,458.0 | 4.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,214.0 | 1,077.5 | 4.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,172.8 | 2,722.1 | 4.84× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,373.0 | 283.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,272.0 | 469.0 | 4.84× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,321.0 | 272.5 | 4.85× faster |
| meshgrid | two 3-element vectors | 10,271.5 | 2,116.6 | 4.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,775.0 | 1,188.5 | 4.86× faster |
| 3D vector addition | existing row, tuple as right operand | 751.6 | 154.5 | 4.86× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,217.6 | 455.1 | 4.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,177.0 | 1,062.0 | 4.87× faster |
| zeros like: dtype=bool | 8 elements | 1,051.9 | 215.5 | 4.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,303.0 | 471.0 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 714.4 | 146.1 | 4.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,966.5 | 1,220.0 | 4.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,473.4 | 3,777.2 | 4.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,433.5 | 497.5 | 4.89× faster |
| array split | 1,024 elements | 6,107.3 | 1,248.5 | 4.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,719.5 | 1,373.0 | 4.89× faster |
| outer | 3 elements | 1,760.1 | 358.6 | 4.91× faster |
| Output reuse: sum | 512 × 3, float64 | 9,008.3 | 1,833.8 | 4.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,832.0 | 1,184.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,632.5 | 938.5 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 749.3 | 151.2 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 699.9 | 141.2 | 4.96× faster |
| split | 1,024 elements | 6,770.1 | 1,365.1 | 4.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,356.0 | 475.0 | 4.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,165.5 | 1,041.0 | 4.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,208.5 | 847.5 | 4.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,807.9 | 565.1 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 740.7 | 148.8 | 4.98× faster |
| repeat | 1,024 elements | 2,865.4 | 575.3 | 4.98× faster |
| 3D vector addition | existing row, tuple as left operand | 750.8 | 150.6 | 4.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 747.7 | 149.7 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 753.3 | 150.6 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,289.5 | 457.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,739.0 | 945.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 751.2 | 149.6 | 5.02× faster |
| Array protocol: repr | 1,024 int64 elements | 29,246.9 | 5,821.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 472.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,681.5 | 929.5 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,018.5 | 202.0 | 5.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,717.5 | 935.0 | 5.05× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,281.5 | 253.5 | 5.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,343.0 | 854.0 | 5.09× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,114.0 | 414.6 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,710.0 | 1,310.5 | 5.12× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,537.1 | 495.1 | 5.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,742.0 | 923.5 | 5.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,363.0 | 846.5 | 5.15× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,121.6 | 794.6 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,646.5 | 895.0 | 5.19× faster |
| Array method: sum | 3 elements | 536.9 | 103.3 | 5.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,657.5 | 895.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,593.5 | 882.5 | 5.21× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,493.4 | 1,054.3 | 5.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,869.0 | 933.5 | 5.22× faster |
| Array method: mean | 1,024 elements | 2,331.6 | 444.4 | 5.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 738.4 | 140.7 | 5.25× faster |
| zeros like: dtype=int | 8 elements | 1,023.1 | 194.7 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,789.0 | 1,289.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,769.5 | 1,285.0 | 5.27× faster |
| sinh | 1,024 elements | 13,917.2 | 2,640.9 | 5.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,707.0 | 513.4 | 5.27× faster |
| prod | 1,024 elements | 2,421.7 | 458.1 | 5.29× faster |
| zeros like: dtype=float | 8 elements | 1,032.8 | 195.1 | 5.29× faster |
| Array method: all | 3 elements | 993.3 | 187.3 | 5.30× faster |
| in-place right shift | 3 elements | 854.0 | 161.0 | 5.30× faster |
| Arguments: interp period | 8 elements | 8,994.4 | 1,688.9 | 5.33× faster |
| arctan2 | 1,024 elements | 16,696.4 | 3,128.9 | 5.34× faster |
| integer operator.matmul | 3 elements, int64 | 761.2 | 142.3 | 5.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,285.0 | 7,698.0 | 5.36× faster |
| array split | 3 elements | 5,511.8 | 1,023.5 | 5.39× faster |
| in-place bitwise xor | 3 elements | 847.0 | 156.5 | 5.41× faster |
| in-place bitwise or | 3 elements | 859.0 | 158.5 | 5.42× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,533.4 | 1,757.8 | 5.42× faster |
| Output reuse: mean | 512 × 3, float64 | 11,254.2 | 2,075.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,316.5 | 1,164.0 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 1,135.3 | 208.8 | 5.44× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,243.5 | 596.2 | 5.44× faster |
| in-place mod | 3 elements | 863.0 | 158.5 | 5.44× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,714.7 | 1,596.5 | 5.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,870.5 | 891.5 | 5.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,316.5 | 423.5 | 5.47× faster |
| searchsorted | 3 elements | 903.0 | 164.4 | 5.49× faster |
| split | 3 elements | 6,186.9 | 1,123.7 | 5.51× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,347.7 | 244.6 | 5.51× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,896.0 | 525.5 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,323.0 | 784.0 | 5.51× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,163.5 | 388.0 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,207.5 | 1,112.5 | 5.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,904.5 | 1,237.0 | 5.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,737.0 | 7,282.0 | 5.59× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,129.5 | 380.5 | 5.60× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,919.6 | 873.0 | 5.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,229.0 | 393.5 | 5.66× faster |
| argsort | 3 elements, non-monotonic | 1,145.3 | 200.7 | 5.71× faster |
| around | 3 elements | 1,006.1 | 176.1 | 5.71× faster |
| zeros like: dtype=float | 512 elements | 1,318.1 | 229.8 | 5.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,173.8 | 378.3 | 5.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,493.7 | 2,166.2 | 5.77× faster |
| zeros like: dtype=int | 512 elements | 1,331.1 | 230.6 | 5.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,233.0 | 386.5 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,043.5 | 1,388.0 | 5.80× faster |
| operator.matmul | 3 elements | 778.9 | 134.2 | 5.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,076.7 | 3,622.4 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,748.0 | 472.0 | 5.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,714.1 | 2,010.8 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,170.0 | 1,401.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,209.0 | 1,407.0 | 5.83× faster |
| Output reuse: round | 8 × 3, float64 | 951.8 | 163.1 | 5.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,260.0 | 387.0 | 5.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,666.0 | 627.0 | 5.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,050.5 | 1,374.5 | 5.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,052.5 | 349.5 | 5.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,673.5 | 625.5 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,185.0 | 1,393.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,061.5 | 1,365.0 | 5.91× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,595.4 | 2,132.2 | 5.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,647.5 | 447.0 | 5.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,842.5 | 1,151.0 | 5.94× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,105.0 | 352.5 | 5.97× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,310.5 | 386.0 | 5.99× faster |
| integer positive | 3 elements, int64 | 822.0 | 137.3 | 5.99× faster |
| Output reuse: take | 512 × 3, float64 | 3,485.0 | 581.5 | 5.99× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,690.1 | 447.1 | 6.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,836.5 | 1,132.0 | 6.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,067.7 | 838.9 | 6.04× faster |
| interp.periodic | 3 elements | 8,998.6 | 1,489.5 | 6.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,668.5 | 606.5 | 6.05× faster |
| isclose | 1,024 elements | 17,082.0 | 2,823.8 | 6.05× faster |
| argmin | 3 elements | 905.6 | 149.2 | 6.07× faster |
| in-place left shift | 3 elements | 865.0 | 142.5 | 6.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,133.0 | 351.0 | 6.08× faster |
| argmax | 3 elements | 921.8 | 151.6 | 6.08× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,401.3 | 1,546.1 | 6.08× faster |
| hstack | 3 elements | 1,225.7 | 201.4 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,268.5 | 1,358.0 | 6.09× faster |
| in-place bitwise and | 3 elements | 867.5 | 142.0 | 6.11× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 972.6 | 159.1 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,299.5 | 1,352.5 | 6.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,046.0 | 653.5 | 6.19× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,737.5 | 280.6 | 6.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,013.0 | 4,200.5 | 6.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,669.5 | 431.0 | 6.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,104.5 | 4,209.0 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,192.5 | 353.5 | 6.20× faster |
| sum | 1,024 elements | 1,570.9 | 252.8 | 6.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,729.5 | 438.0 | 6.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,904.0 | 465.5 | 6.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,166.5 | 988.2 | 6.24× faster |
| inner | 3 elements | 730.8 | 117.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,360.0 | 377.0 | 6.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,348.0 | 374.5 | 6.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,182.0 | 344.5 | 6.33× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,702.2 | 742.3 | 6.33× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,514.8 | 10,650.5 | 6.34× faster |
| ptp | 3 elements | 2,106.9 | 329.1 | 6.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,836.1 | 286.5 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,237.5 | 349.0 | 6.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,645.0 | 412.5 | 6.41× faster |
| mod | 1,024 elements | 8,113.6 | 1,264.7 | 6.42× faster |
| 2D vector cross product | pre-existing rows | 453.6 | 70.7 | 6.42× faster |
| Array method: mean | 3 elements | 1,941.2 | 301.1 | 6.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,231.0 | 346.0 | 6.45× faster |
| round | 3 elements | 889.2 | 137.9 | 6.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,126.0 | 639.3 | 6.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,421.0 | 10,547.1 | 6.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,525.0 | 388.0 | 6.51× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,672.1 | 563.5 | 6.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,785.5 | 1,188.5 | 6.55× faster |
| linspace | 1,024 elements | 5,134.5 | 781.2 | 6.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,768.7 | 266.8 | 6.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,487.5 | 374.5 | 6.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,927.5 | 439.5 | 6.66× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,163.8 | 624.6 | 6.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,275.7 | 641.2 | 6.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,768.5 | 1,164.0 | 6.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,472.0 | 369.0 | 6.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,359.5 | 351.5 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,922.5 | 435.0 | 6.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,288.0 | 340.5 | 6.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,271.5 | 335.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,335.0 | 344.0 | 6.79× faster |
| ones like | 3 elements | 1,114.9 | 163.4 | 6.82× faster |
| zeros like | 1,024 elements | 1,255.1 | 183.0 | 6.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,877.2 | 273.7 | 6.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,859.0 | 416.5 | 6.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,925.0 | 426.0 | 6.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,232.4 | 614.2 | 6.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,070.0 | 445.0 | 6.90× faster |
| remainder | 1,024 elements | 8,112.5 | 1,175.9 | 6.90× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,353.5 | 340.5 | 6.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,419.5 | 349.0 | 6.93× faster |
| ones | 3 elements | 790.6 | 113.8 | 6.95× faster |
| Output reuse: all | 512 × 3, float64 | 8,616.2 | 1,238.5 | 6.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,397.5 | 344.0 | 6.97× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,485.8 | 8,813.0 | 6.98× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,408.0 | 345.0 | 6.98× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,419.6 | 203.3 | 6.98× faster |
| tile | 1,024 elements | 2,963.6 | 422.7 | 7.01× faster |
| indices | 2 × 2 | 2,208.3 | 314.2 | 7.03× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,123.0 | 302.0 | 7.03× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,148.5 | 305.5 | 7.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,459.0 | 3,903.5 | 7.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,231.0 | 317.0 | 7.04× faster |
| clip | 3 elements | 1,701.3 | 240.1 | 7.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,940.0 | 697.0 | 7.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,982.0 | 420.5 | 7.09× faster |
| cumsum | 3 elements | 1,279.8 | 178.8 | 7.16× faster |
| Output reuse: amin | 512 × 3, float64 | 18,926.1 | 2,642.9 | 7.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,114.5 | 294.5 | 7.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,089.0 | 1,126.0 | 7.18× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,710.0 | 2,459.0 | 7.20× faster |
| Output reuse: take | 8 × 3, float64 | 1,511.0 | 209.7 | 7.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,111.0 | 431.5 | 7.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,925.7 | 2,758.2 | 7.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,258.0 | 312.0 | 7.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,429.5 | 335.5 | 7.24× faster |
| Output reuse: amax | 512 × 3, float64 | 18,879.5 | 2,590.0 | 7.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,820.7 | 8,741.6 | 7.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,445.0 | 334.5 | 7.31× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,475.5 | 338.5 | 7.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,078.5 | 418.5 | 7.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,745.0 | 1,596.5 | 7.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,238.5 | 304.0 | 7.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,014.5 | 408.0 | 7.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,225.0 | 301.0 | 7.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,204.0 | 296.0 | 7.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,888.5 | 386.5 | 7.47× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,389.0 | 319.5 | 7.48× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,644.7 | 219.2 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,822.4 | 242.5 | 7.52× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,612.8 | 478.6 | 7.55× faster |
| zeros like | 3 elements | 909.7 | 120.2 | 7.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,293.5 | 302.5 | 7.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,787.0 | 629.0 | 7.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,935.0 | 385.0 | 7.62× faster |
| Output reuse: all | 8 × 3, float64 | 1,855.6 | 242.7 | 7.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,897.0 | 378.5 | 7.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,853.5 | 372.0 | 7.67× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,617.9 | 469.7 | 7.70× faster |
| cumprod | 3 elements | 1,180.8 | 152.9 | 7.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,647.6 | 213.2 | 7.73× faster |
| var | 1,024 elements | 10,905.7 | 1,409.3 | 7.74× faster |
| Arguments: unique options | 512 elements | 31,569.9 | 4,059.1 | 7.78× faster |
| dot | 3 elements | 539.8 | 69.4 | 7.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,624.5 | 2,005.0 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,140.2 | 274.4 | 7.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,651.8 | 595.6 | 7.81× faster |
| std | 1,024 elements | 11,407.7 | 1,457.0 | 7.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,346.0 | 299.5 | 7.83× faster |
| Output reuse: prod | 512 × 3, float64 | 8,698.7 | 1,107.9 | 7.85× faster |
| random.uniform | 3 elements | 1,698.5 | 216.3 | 7.85× faster |
| Output reuse: amax | 8 × 3, float64 | 2,085.9 | 264.8 | 7.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,779.5 | 605.6 | 7.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,430.0 | 686.5 | 7.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,104.6 | 4,041.4 | 7.94× faster |
| linspace: dtype=int64 | 8 samples | 5,723.4 | 720.4 | 7.94× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,696.6 | 591.1 | 7.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,062.0 | 259.0 | 7.96× faster |
| 2D vector dot product | pre-existing rows | 548.2 | 68.6 | 7.99× faster |
| unique: return index | 8 elements | 4,758.6 | 595.4 | 7.99× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,895.5 | 3,363.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,786.5 | 2,709.0 | 8.04× faster |
| 3D vector dot product | pre-existing rows | 550.2 | 68.2 | 8.07× faster |
| operator.divmod | 1,024 elements | 10,291.4 | 1,269.1 | 8.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,240.3 | 152.6 | 8.13× faster |
| Output reuse: any | 8 × 3, float64 | 1,902.4 | 233.8 | 8.14× faster |
| diagflat | 32 elements | 4,319.1 | 530.3 | 8.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,347.5 | 653.0 | 8.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,951.0 | 1,572.8 | 8.23× faster |
| isneginf | 3 elements | 1,243.5 | 151.0 | 8.24× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,756.5 | 576.7 | 8.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,200.4 | 2,445.6 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,355.5 | 1,858.0 | 8.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,034.0 | 366.5 | 8.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,717.3 | 207.2 | 8.29× faster |
| linspace: dtype=float64 | 8 samples | 4,822.0 | 579.8 | 8.32× faster |
| integer divmod | 1,024 elements, int64 | 10,244.4 | 1,231.1 | 8.32× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,441.0 | 172.3 | 8.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,581.3 | 661.6 | 8.44× faster |
| prod | 3 elements | 1,278.7 | 151.0 | 8.47× faster |
| mean | 1,024 elements | 2,740.6 | 323.5 | 8.47× faster |
| any | 3 elements | 1,807.2 | 211.5 | 8.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,301.5 | 3,412.5 | 8.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,188.7 | 3,035.1 | 8.63× faster |
| linspace: endpoint=False | 8 samples | 3,765.7 | 434.6 | 8.66× faster |
| diagflat | 3 elements | 3,756.2 | 431.2 | 8.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,501.5 | 286.0 | 8.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,531.6 | 2,340.4 | 8.77× faster |
| linspace: dtype=bool | 8 samples | 5,247.4 | 592.4 | 8.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,739.2 | 194.5 | 8.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,944.5 | 2,228.8 | 8.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,094.2 | 2,244.1 | 8.95× faster |
| squared length | 3 elements | 582.9 | 63.7 | 9.15× faster |
| 3D vector squared length | pre-existing rows | 591.7 | 64.2 | 9.22× faster |
| 2D vector squared length | pre-existing rows | 592.7 | 64.3 | 9.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,636.0 | 282.1 | 9.34× faster |
| determinant | 3 × 3 | 2,454.1 | 261.8 | 9.37× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,841.8 | 2,115.6 | 9.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,359.0 | 3,009.0 | 9.42× faster |
| linalg.det | 3 × 3 | 2,469.3 | 262.0 | 9.42× faster |
| linspace: retstep=True | 8 samples | 4,423.1 | 467.1 | 9.47× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,850.5 | 194.2 | 9.53× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,218.3 | 637.3 | 9.76× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,749.6 | 175.8 | 9.95× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,968.8 | 194.9 | 10.10× faster |
| allclose | 1,024 elements | 19,219.0 | 1,876.9 | 10.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,470.0 | 436.0 | 10.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,599.8 | 348.1 | 10.34× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,570.8 | 151.6 | 10.36× faster |
| any | 1,024 elements | 2,197.8 | 211.8 | 10.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,929.1 | 281.7 | 10.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,108.1 | 874.8 | 10.41× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,571.1 | 342.8 | 10.42× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,886.0 | 276.9 | 10.42× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,859.1 | 272.6 | 10.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,580.0 | 433.5 | 10.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,939.5 | 1,124.0 | 10.62× faster |
| isposinf | 3 elements | 1,604.8 | 149.8 | 10.71× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,025.4 | 279.0 | 10.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,332.0 | 1,128.0 | 10.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,359.0 | 1,400.0 | 10.97× faster |
| sum | 3 elements | 1,234.5 | 111.8 | 11.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,343.0 | 1,386.5 | 11.07× faster |
| amin | 3 elements | 1,210.9 | 109.2 | 11.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,425.5 | 1,119.0 | 11.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,140.5 | 1,085.5 | 11.18× faster |
| amax | 3 elements | 1,217.9 | 108.5 | 11.22× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,714.2 | 683.3 | 11.29× faster |
| unravel index | 1,024 elements | 15,397.0 | 1,361.8 | 11.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,869.2 | 3,235.7 | 11.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,529.5 | 388.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,420.5 | 377.5 | 11.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,565.0 | 386.0 | 11.83× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,172.5 | 1,525.4 | 11.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,963.3 | 1,336.5 | 11.94× faster |
| roll | 1,024 elements | 6,215.6 | 519.8 | 11.96× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,768.9 | 5,071.6 | 11.98× faster |
| argwhere | 3 elements | 1,958.0 | 162.5 | 12.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,784.8 | 5,035.9 | 12.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,081.0 | 1,082.0 | 12.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,450.5 | 1,112.0 | 12.10× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,175.0 | 2,227.5 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,279.0 | 1,079.5 | 12.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,082.5 | 1,061.5 | 12.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,130.3 | 5,118.3 | 12.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,910.8 | 5,012.9 | 12.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,263.5 | 5,110.8 | 12.38× faster |
| all | 3 elements | 1,691.3 | 136.1 | 12.43× faster |
| mean | 3 elements | 2,272.8 | 181.7 | 12.51× faster |
| tile | 3 elements | 2,378.5 | 189.9 | 12.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,598.2 | 5,065.3 | 12.56× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,283.5 | 2,329.5 | 12.57× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,945.8 | 5,051.6 | 12.66× faster |
| integer mod | 1,024 elements, int64 | 8,382.1 | 656.6 | 12.77× faster |
| nansum | 1,024 elements, finite/NaN | 7,030.7 | 549.9 | 12.79× faster |
| 3D vector length (norm) | pre-existing rows | 1,046.9 | 81.8 | 12.80× faster |
| integer floor divide | 1,024 elements, int64 | 8,278.2 | 646.6 | 12.80× faster |
| integer remainder | 1,024 elements, int64 | 8,416.5 | 652.0 | 12.91× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,425.6 | 650.3 | 12.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,470.0 | 342.5 | 13.05× faster |
| linalg.norm | 3 elements | 1,050.3 | 80.3 | 13.08× faster |
| 2D vector length (norm) | pre-existing rows | 1,051.7 | 79.4 | 13.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,796.0 | 880.0 | 13.40× faster |
| unique: axis=0, return counts | 512 × 2 | 195,144.2 | 14,554.9 | 13.41× faster |
| Output reuse: any | 512 × 3, float64 | 7,594.0 | 564.9 | 13.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,175.0 | 1,720.3 | 13.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,657.0 | 860.0 | 13.55× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,891.8 | 4,633.0 | 13.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,644.5 | 853.5 | 13.64× faster |
| operator.floordiv | 1,024 elements | 8,320.6 | 609.7 | 13.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,313.2 | 972.7 | 13.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,534.0 | 838.5 | 13.76× faster |
| Output reuse: mean | 8 × 3, float64 | 3,808.8 | 274.4 | 13.88× faster |
| normalize | 3 elements | 1,738.2 | 125.1 | 13.89× faster |
| 2D vector distance | pre-existing rows | 1,532.3 | 109.3 | 14.02× faster |
| distance | 3 elements | 1,553.1 | 110.2 | 14.09× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,612.4 | 4,574.5 | 14.12× faster |
| random.seed | seed value | 1,370.7 | 96.8 | 14.16× faster |
| 3D vector distance | pre-existing rows | 1,561.1 | 110.1 | 14.18× faster |
| Output reuse: var | 8 × 3, float64 | 9,562.4 | 673.1 | 14.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,031.0 | 1,057.5 | 14.21× faster |
| 3D vector squared distance | pre-existing rows | 1,025.1 | 72.0 | 14.24× faster |
| squared distance | 3 elements | 1,026.6 | 72.1 | 14.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,046.5 | 1,056.0 | 14.25× faster |
| unique: axis=0, return index | 512 × 2 | 205,575.4 | 14,425.8 | 14.25× faster |
| nansum | 3 elements, finite/NaN | 3,588.5 | 251.7 | 14.26× faster |
| 2D vector squared distance | pre-existing rows | 1,011.9 | 70.5 | 14.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,367.3 | 18,917.0 | 14.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,730.5 | 394.5 | 14.53× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,445.2 | 167.7 | 14.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,848.0 | 399.0 | 14.66× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,734.0 | 1,955.5 | 14.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,230.5 | 829.0 | 14.75× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,722.5 | 1,945.5 | 14.76× faster |
| linspace | 3 elements | 4,020.4 | 271.6 | 14.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,330.4 | 5,015.5 | 14.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,597.3 | 4,623.9 | 14.84× faster |
| 3D vector normalization | pre-existing rows | 1,799.7 | 120.7 | 14.91× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,968.9 | 198.6 | 14.95× faster |
| roll | 3 elements | 5,559.1 | 369.7 | 15.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,544.6 | 4,621.8 | 15.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,618.5 | 836.0 | 15.09× faster |
| 2D vector normalization | pre-existing rows | 1,822.3 | 120.7 | 15.10× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,040.7 | 14,934.7 | 15.34× faster |
| Output reuse: std | 8 × 3, float64 | 10,120.8 | 654.4 | 15.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,659.0 | 807.5 | 15.68× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,980.2 | 189.7 | 15.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,605.5 | 800.5 | 15.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,587.5 | 350.5 | 15.94× faster |
| random.randint | 3 elements | 4,489.8 | 281.5 | 15.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,556.7 | 899.0 | 16.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,774.0 | 356.0 | 16.22× faster |
| unique | 1,024 elements | 10,070.1 | 617.3 | 16.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,392.4 | 3,722.2 | 16.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,107.0 | 3,698.7 | 16.79× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,765.3 | 3,674.5 | 16.81× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,017.2 | 3,687.4 | 16.82× faster |
| unique: return counts | 8 elements | 8,843.1 | 525.3 | 16.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,821.5 | 226.0 | 16.91× faster |
| Arguments: unique equal nan | 8 elements | 8,525.6 | 503.4 | 16.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,810.4 | 568.4 | 17.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,010.0 | 226.0 | 17.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,771.2 | 268.7 | 17.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,578.0 | 586.0 | 18.05× faster |
| Arguments: var correction | 8 × 3, float64 | 9,793.5 | 533.5 | 18.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,178.5 | 225.0 | 18.57× faster |
| nanmax | 3 elements, finite/NaN | 2,557.1 | 135.8 | 18.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,622.0 | 562.5 | 18.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,203.5 | 587.5 | 19.07× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,133.7 | 3,096.8 | 19.10× faster |
| nanmin | 3 elements, finite/NaN | 2,593.8 | 134.1 | 19.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,469.7 | 539.8 | 19.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,760.3 | 492.0 | 19.84× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,236.5 | 1,209.0 | 20.05× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,967.0 | 1,232.5 | 20.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,411.0 | 561.0 | 20.34× faster |
| Arguments: std correction | 8 × 3, float64 | 10,396.4 | 504.1 | 20.62× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,299.7 | 495.8 | 20.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,200.4 | 838.2 | 21.71× faster |
| Arguments: unique options | 8 elements | 17,899.3 | 822.9 | 21.75× faster |
| Array protocol: contains | 3 int64 elements | 1,462.9 | 65.2 | 22.44× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,802.5 | 538.0 | 23.80× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,154.5 | 536.5 | 24.52× faster |
| unique | 3 elements | 7,326.0 | 293.5 | 24.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,631.5 | 556.5 | 26.29× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,819.0 | 560.0 | 26.46× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,049.5 | 2,161.7 | 26.85× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,243.5 | 2,151.1 | 27.08× faster |
| in-place mod | 1,024 elements | 9,046.5 | 331.5 | 27.29× faster |
| isclose | 3 elements | 13,822.1 | 498.8 | 27.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,321.2 | 2,110.4 | 28.11× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,305.2 | 946.7 | 44.69× faster |
| allclose | 3 elements | 15,769.4 | 351.1 | 44.91× faster |
| unique: axis=0, return index | 8 × 2 | 32,737.1 | 703.7 | 46.52× faster |
| std | 3 elements | 9,881.6 | 202.9 | 48.70× faster |
| unique: axis=0, return counts | 8 × 2 | 39,131.2 | 724.3 | 54.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,742.7 | 942.8 | 54.88× faster |
| var | 3 elements | 9,210.5 | 155.3 | 59.31× faster |
| 3D vector cross product | pre-existing rows | 14,986.5 | 128.2 | 116.90× faster |
| cross | 3 elements | 15,186.8 | 128.2 | 118.46× faster |
| Array protocol: repr | 3 int64 elements | 19,253.1 | 98.9 | 194.67× faster |
| coplanar | 4 points | 20,831.5 | 67.3 | 309.53× faster |
| coplanar | 1,024 points | 1,124,374.1 | 2,328.3 | 482.92× faster |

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
