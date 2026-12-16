# nvarray full benchmark (x86_64, linux)

**2026-12-16 06:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **5.19× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 89.9 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.2 | 89.3 | 1.06× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.3 | 48.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 84.7 | 86.4 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 85.4 | 86.8 | 1.02× slower |
| Arguments: bincount weights | 512 elements | 1,057.4 | 1,056.7 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,043.4 | 24,874.4 | 1.01× faster |
| divmod | 1,024 elements | 10,348.9 | 10,228.7 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 48.6 | 47.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.3 | 204.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,046.6 | 60,479.5 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,674.5 | 21,341.1 | 1.06× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.2 | 128.3 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,700.6 | 2,484.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,646.0 | 64,840.3 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,916.4 | 12,677.2 | 1.10× faster |
| Array method: tolist | 3 elements | 126.1 | 114.7 | 1.10× faster |
| integer maximum | 1,024 elements, int64 | 642.4 | 580.3 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.3 | 120.5 | 1.12× faster |
| Array method: transpose | 3 elements | 235.3 | 209.2 | 1.12× faster |
| Array method: transpose | 1,024 elements | 235.3 | 208.7 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.4 | 122.5 | 1.14× faster |
| floor divide | 1,024 elements | 9,012.0 | 7,902.8 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.2 | 122.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 287.4 | 249.4 | 1.15× faster |
| integer minimum | 1,024 elements, int64 | 673.8 | 579.3 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.4 | 120.7 | 1.16× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,793.6 | 15,259.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.5 | 151.1 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.0 | 176.2 | 1.18× faster |
| isnan | 1,024 elements | 571.4 | 477.1 | 1.20× faster |
| trunc | 3 elements | 377.8 | 315.1 | 1.20× faster |
| square | 3 elements | 376.4 | 313.8 | 1.20× faster |
| integer subtract | 1,024 elements, int64 | 665.5 | 551.7 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.4 | 88.8 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.2 | 1,270.1 | 1.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.3 | 319.3 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,141.7 | 51,592.3 | 1.26× faster |
| floor divide | 3 elements | 393.1 | 308.4 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,507.2 | 45,515.4 | 1.29× faster |
| integer operator.subtract | 1,024 elements, int64 | 699.5 | 542.9 | 1.29× faster |
| logical not | 1,024 elements | 1,081.5 | 838.9 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,651.7 | 9,700.6 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,241.9 | 2,484.4 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,375.8 | 1,792.7 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 385.4 | 290.3 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.7 | 118.4 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,719.4 | 9,539.7 | 1.33× faster |
| sqrt | 1,024 elements | 1,151.6 | 861.9 | 1.34× faster |
| Array method: reshape | 3 elements | 207.2 | 154.9 | 1.34× faster |
| divide | 1,024 elements | 966.2 | 721.1 | 1.34× faster |
| true divide | 1,024 elements | 960.6 | 716.4 | 1.34× faster |
| integer divide | 1,024 elements, int64 | 2,406.0 | 1,791.2 | 1.34× faster |
| log | 1,024 elements | 6,063.6 | 4,510.8 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.8 | 288.3 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 767.8 | 569.7 | 1.35× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 912.5 | 677.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.9 | 117.5 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 917.0 | 673.0 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 770.8 | 565.3 | 1.36× faster |
| Output reuse: log | 512 × 3, float64 | 8,840.3 | 6,475.9 | 1.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,187.5 | 12,575.0 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,451.3 | 1,047.7 | 1.39× faster |
| hypot | 1,024 elements | 9,072.9 | 6,549.3 | 1.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,554.7 | 9,033.3 | 1.39× faster |
| Output reuse: add | 512 × 3, float64 | 951.4 | 680.0 | 1.40× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,935.5 | 12,102.0 | 1.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,505.2 | 1,781.8 | 1.41× faster |
| isfinite | 1,024 elements | 618.3 | 438.5 | 1.41× faster |
| indices | 32 × 32 | 3,193.2 | 2,258.7 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.0 | 497.4 | 1.42× faster |
| Array method: ravel | 3 elements | 139.2 | 98.2 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 959.0 | 676.5 | 1.42× faster |
| exp | 1,024 elements | 6,019.9 | 4,232.5 | 1.42× faster |
| Output reuse: exp | 512 × 3, float64 | 8,648.2 | 6,073.4 | 1.42× faster |
| Array method: ravel | 1,024 elements | 139.5 | 97.6 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 525.5 | 367.1 | 1.43× faster |
| negative | 1,024 elements | 557.2 | 387.9 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,094.0 | 759.0 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 523.2 | 361.0 | 1.45× faster |
| ceil | 1,024 elements | 614.9 | 423.6 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 880.5 | 603.5 | 1.46× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,661.5 | 12,085.0 | 1.46× faster |
| floor | 1,024 elements | 619.8 | 419.3 | 1.48× faster |
| sqrt out | 512 elements | 774.7 | 523.7 | 1.48× faster |
| float64 | scalar 3 | 135.7 | 91.7 | 1.48× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,681.0 | 1,133.5 | 1.48× faster |
| float64 | scalar 1,024 | 135.9 | 91.0 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,033.4 | 687.5 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 548.2 | 361.6 | 1.52× faster |
| iterable | 1,024 elements | 127.6 | 84.0 | 1.52× faster |
| Output reuse: floor divide | 8 × 3, float64 | 833.3 | 544.6 | 1.53× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,340.5 | 876.0 | 1.53× faster |
| Array method: all | 1,024 elements | 1,416.6 | 924.7 | 1.53× faster |
| integer negative | 1,024 elements, int64 | 517.9 | 338.0 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 542.0 | 352.6 | 1.54× faster |
| Output reuse: exp | 8 × 3, float64 | 502.5 | 326.7 | 1.54× faster |
| iterable | 3 elements | 130.8 | 84.9 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 841.0 | 543.7 | 1.55× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,457.0 | 940.0 | 1.55× faster |
| Output reuse: log | 8 × 3, float64 | 503.7 | 323.8 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,826.0 | 1,171.0 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,399.1 | 892.6 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,449.0 | 2,192.0 | 1.57× faster |
| empty | 3 elements | 167.5 | 106.1 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,551.4 | 3,502.9 | 1.58× faster |
| zeros | 3 elements | 170.0 | 106.9 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,433.5 | 2,156.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.2 | 244.6 | 1.60× faster |
| trunc | 1,024 elements | 632.9 | 394.7 | 1.60× faster |
| nvarray | 3 elements | 170.0 | 106.0 | 1.60× faster |
| normalize | 1,024 elements | 2,761.4 | 1,719.4 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,364.3 | 2,094.6 | 1.61× faster |
| random.rand | 1,024 elements | 6,186.0 | 3,830.3 | 1.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 809.6 | 495.5 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,401.5 | 1,469.5 | 1.63× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.2 | 384.5 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 678.4 | 413.7 | 1.64× faster |
| integer operator.negative | 1,024 elements, int64 | 547.3 | 332.7 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 776.8 | 470.7 | 1.65× faster |
| add | 3 elements | 370.2 | 224.2 | 1.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,005.0 | 11,489.0 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,396.7 | 837.5 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 876.5 | 525.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 781.3 | 467.8 | 1.67× faster |
| ndim | 1,024 elements | 182.8 | 109.1 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,122.4 | 1,263.6 | 1.68× faster |
| ndim | 3 elements | 182.8 | 108.8 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 767.5 | 456.7 | 1.68× faster |
| square | 1,024 elements | 640.1 | 379.5 | 1.69× faster |
| Array method: astype | 1,024 elements | 790.8 | 466.2 | 1.70× faster |
| integer add | 1,024 elements, int64 | 677.3 | 397.8 | 1.70× faster |
| isinf | 1,024 elements | 590.9 | 346.2 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,373.0 | 3,139.0 | 1.71× faster |
| array | 3 elements | 319.2 | 186.4 | 1.71× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,752.7 | 2,189.4 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 705.4 | 410.4 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,312.0 | 3,090.5 | 1.72× faster |
| zeros | 1,024 elements | 318.0 | 184.8 | 1.72× faster |
| concatenate | 1,024 elements | 1,082.2 | 627.2 | 1.73× faster |
| greater equal | 1,024 elements | 552.0 | 319.8 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,770.7 | 1,602.5 | 1.73× faster |
| Output reuse: multiply | 512 × 3, float64 | 969.0 | 559.7 | 1.73× faster |
| var | 1,024 elements | 10,076.3 | 5,804.1 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,208.6 | 696.0 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 954.3 | 549.2 | 1.74× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,229.4 | 705.8 | 1.74× faster |
| multiply | 3 elements | 369.6 | 211.1 | 1.75× faster |
| not equal | 1,024 elements | 553.2 | 314.7 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 534.0 | 303.7 | 1.76× faster |
| Array method: min | 1,024 elements | 709.4 | 402.8 | 1.76× faster |
| signbit | 1,024 elements | 540.0 | 305.5 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 2,503.7 | 1,413.7 | 1.77× faster |
| size | 3 elements | 222.0 | 125.1 | 1.77× faster |
| in-place power | 1,024 elements | 836.5 | 471.0 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 598.8 | 337.0 | 1.78× faster |
| size | 1,024 elements | 222.1 | 124.9 | 1.78× faster |
| Array method: max | 1,024 elements | 717.9 | 401.2 | 1.79× faster |
| empty | 1,024 elements | 217.5 | 121.5 | 1.79× faster |
| subtract | 1,024 elements | 848.7 | 472.4 | 1.80× faster |
| empty like | 3 elements | 285.9 | 158.8 | 1.80× faster |
| less | 1,024 elements | 580.6 | 320.9 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,367.5 | 755.5 | 1.81× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,052.8 | 580.6 | 1.81× faster |
| subtract | 3 elements | 369.2 | 203.6 | 1.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,244.0 | 686.0 | 1.81× faster |
| bincount | 3 elements | 356.9 | 196.3 | 1.82× faster |
| var | 3 elements | 8,638.6 | 4,748.0 | 1.82× faster |
| fromiter | 3 elements | 537.8 | 294.7 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 511.4 | 279.6 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 442.4 | 241.7 | 1.83× faster |
| Output reuse: isinf | 512 × 3, float64 | 662.7 | 361.9 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,169.7 | 636.6 | 1.84× faster |
| less equal | 1,024 elements | 578.9 | 314.7 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 248.4 | 134.4 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 380.4 | 205.8 | 1.85× faster |
| greater | 1,024 elements | 582.8 | 315.3 | 1.85× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,186.7 | 1,181.4 | 1.85× faster |
| in-place floor divide | 1,024 elements | 2,115.0 | 1,141.0 | 1.85× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,535.1 | 826.7 | 1.86× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.0 | 282.7 | 1.86× faster |
| fabs | 3 elements | 369.5 | 198.9 | 1.86× faster |
| Array method: copy | 3 elements | 241.7 | 129.7 | 1.86× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 993.5 | 531.0 | 1.87× faster |
| Output reuse: log2 | 8 × 3, float64 | 537.2 | 286.6 | 1.87× faster |
| sinh | 3 elements | 401.9 | 214.3 | 1.88× faster |
| arcsinh | 3 elements | 407.3 | 217.1 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 948.0 | 505.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,927.5 | 2,620.5 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 739.6 | 393.3 | 1.88× faster |
| Array method: flatten | 3 elements | 247.0 | 131.3 | 1.88× faster |
| frombuffer.writable | 3 elements | 246.2 | 130.7 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.3 | 299.1 | 1.89× faster |
| 3D vector addition | pre-existing rows | 399.5 | 211.3 | 1.89× faster |
| Arguments: fromiter count | 8 Python integers | 718.6 | 379.6 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,773.5 | 934.5 | 1.90× faster |
| 2D vector addition | pre-existing rows | 399.0 | 210.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,811.5 | 950.0 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,687.4 | 2,457.8 | 1.91× faster |
| rint | 1,024 elements | 645.4 | 337.6 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,175.5 | 2,691.0 | 1.92× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,579.0 | 821.0 | 1.92× faster |
| column stack | 1,024 elements | 2,611.7 | 1,354.0 | 1.93× faster |
| invert | 1,024 elements | 571.7 | 296.3 | 1.93× faster |
| equal | 1,024 elements | 618.1 | 320.2 | 1.93× faster |
| sin out | 8 elements | 427.8 | 221.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,509.0 | 4,920.5 | 1.93× faster |
| Output reuse: rint | 512 × 3, float64 | 747.2 | 386.6 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,927.5 | 2,027.5 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 290.1 | 149.4 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,073.0 | 552.5 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,785.0 | 919.0 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.4 | 403.1 | 1.94× faster |
| log10 | 3 elements | 389.5 | 200.3 | 1.94× faster |
| rint | 3 elements | 365.8 | 188.1 | 1.94× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.8 | 281.4 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 978.7 | 502.7 | 1.95× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,321.5 | 1,190.0 | 1.95× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,031.0 | 526.5 | 1.96× faster |
| nvarray | 1,024 elements | 325.1 | 165.9 | 1.96× faster |
| integer add | 3 elements, int64 | 364.2 | 185.5 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,519.8 | 13,497.7 | 1.96× faster |
| empty like | 1,024 elements | 314.4 | 159.9 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 648.9 | 329.0 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.8 | 202.0 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.3 | 202.1 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,458.2 | 737.9 | 1.98× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,945.5 | 1,996.5 | 1.98× faster |
| integer less | 1,024 elements, int64 | 654.7 | 331.0 | 1.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,563.5 | 13,409.7 | 1.98× faster |
| log1p | 3 elements | 385.1 | 194.4 | 1.98× faster |
| exp | 3 elements | 382.1 | 192.7 | 1.98× faster |
| fmin | 1,024 elements | 740.7 | 373.4 | 1.98× faster |
| arctan2 | 3 elements | 403.6 | 203.4 | 1.98× faster |
| expm1 | 3 elements | 382.6 | 192.8 | 1.98× faster |
| bitwise invert | 1,024 elements | 588.0 | 296.3 | 1.98× faster |
| Output reuse: radians | 8 × 3, float64 | 399.4 | 201.2 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,805.5 | 4,927.0 | 1.99× faster |
| random.uniform | 1,024 elements | 7,893.9 | 3,964.5 | 1.99× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,078.7 | 541.7 | 1.99× faster |
| bitwise not | 1,024 elements | 590.1 | 296.2 | 1.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,081.5 | 2,044.0 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 804.6 | 402.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,835.0 | 916.0 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 718.6 | 358.7 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 448.3 | 223.4 | 2.01× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,685.0 | 839.5 | 2.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 803.8 | 400.2 | 2.01× faster |
| multiply | 1,024 elements | 706.4 | 351.6 | 2.01× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 536.8 | 267.1 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,413.5 | 702.5 | 2.01× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 513.6 | 255.1 | 2.01× faster |
| frombuffer | 1,024 elements | 251.3 | 124.8 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,395.5 | 1,189.0 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,579.0 | 783.5 | 2.02× faster |
| integer multiply | 3 elements, int64 | 363.8 | 180.1 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,642.0 | 812.5 | 2.02× faster |
| abs | 1,024 elements | 602.8 | 297.1 | 2.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,415.3 | 13,490.4 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 396.6 | 195.1 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,637.5 | 805.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,579.5 | 776.0 | 2.04× faster |
| arcsin | 3 elements | 379.1 | 186.2 | 2.04× faster |
| fmax | 1,024 elements | 747.9 | 367.3 | 2.04× faster |
| log2 | 3 elements | 382.2 | 187.4 | 2.04× faster |
| frombuffer | 3 elements | 250.8 | 122.9 | 2.04× faster |
| arctan | 3 elements | 379.4 | 185.8 | 2.04× faster |
| true divide | 3 elements | 357.8 | 175.2 | 2.04× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,231.0 | 602.5 | 2.04× faster |
| Output reuse: log10 | 8 × 3, float64 | 594.2 | 290.6 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 193.8 | 2.04× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,385.0 | 676.5 | 2.05× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,016.5 | 496.5 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,965.0 | 1,447.5 | 2.05× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,405.0 | 685.0 | 2.05× faster |
| log | 3 elements | 382.2 | 186.3 | 2.05× faster |
| divide | 3 elements | 359.8 | 175.3 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,153.5 | 2,023.0 | 2.05× faster |
| interp.periodic | 1,024 elements | 38,024.3 | 18,517.7 | 2.05× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,571.0 | 765.0 | 2.05× faster |
| integer mod | 3 elements, int64 | 389.4 | 189.3 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 675.0 | 328.1 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 677.6 | 329.2 | 2.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,877.1 | 5,764.3 | 2.06× faster |
| integer remainder | 3 elements, int64 | 389.2 | 188.8 | 2.06× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,854.1 | 898.2 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,063.0 | 1,482.5 | 2.07× faster |
| radians | 3 elements | 342.0 | 165.1 | 2.07× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,403.5 | 677.5 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,621.5 | 4,642.0 | 2.07× faster |
| cumprod | 1,024 elements | 5,261.4 | 2,535.0 | 2.08× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.6 | 469.4 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,394.5 | 4,518.0 | 2.08× faster |
| absolute | 1,024 elements | 616.2 | 296.2 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,943.0 | 2,375.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,334.5 | 2,081.5 | 2.08× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,012.8 | 485.8 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,268.5 | 2,046.0 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,841.5 | 10,467.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,263.5 | 2,043.0 | 2.09× faster |
| Array method: astype | 3 elements | 310.4 | 148.7 | 2.09× faster |
| deg2rad | 3 elements | 348.6 | 166.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,210.5 | 1,536.0 | 2.09× faster |
| integer operator.invert | 1,024 elements, int64 | 602.7 | 288.3 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,579.0 | 755.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,706.0 | 1,769.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,278.5 | 2,042.0 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,587.5 | 757.5 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,230.5 | 587.0 | 2.10× faster |
| integer operator.less | 1,024 elements, int64 | 683.4 | 326.0 | 2.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,530.6 | 5,974.9 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,110.5 | 1,483.0 | 2.10× faster |
| integer pow | 3 elements, int64 | 365.3 | 174.1 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,585.0 | 754.5 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,392.1 | 662.4 | 2.10× faster |
| integer power | 3 elements, int64 | 365.7 | 174.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,718.0 | 817.0 | 2.10× faster |
| argmax | 1,024 elements | 1,089.6 | 517.4 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 635.2 | 301.6 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 805.5 | 382.3 | 2.11× faster |
| Arguments: interp period | 512 elements | 16,925.3 | 8,019.2 | 2.11× faster |
| logical or | 3 elements | 399.6 | 189.2 | 2.11× faster |
| fmin.different | 1,024 elements | 682.3 | 322.7 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,527.5 | 2,612.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,240.5 | 2,001.0 | 2.12× faster |
| where(condition): 1d | 8 elements | 370.3 | 174.5 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 576.3 | 270.9 | 2.13× faster |
| right shift | 3 elements | 363.2 | 170.6 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 451.7 | 212.1 | 2.13× faster |
| Array method: copy | 1,024 elements | 424.2 | 199.1 | 2.13× faster |
| Output reuse: divide | 8 × 3, float64 | 648.1 | 303.3 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,632.0 | 763.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,631.0 | 762.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,698.0 | 1,725.5 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 698.4 | 325.1 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 385.4 | 179.3 | 2.15× faster |
| integer subtract | 3 elements, int64 | 370.4 | 172.3 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 700.9 | 325.7 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,924.0 | 10,184.5 | 2.15× faster |
| isnan | 3 elements | 384.3 | 178.5 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.5 | 218.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,720.0 | 2,655.0 | 2.15× faster |
| logical xor | 3 elements | 412.5 | 191.2 | 2.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,163.5 | 1,465.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,017.5 | 2,322.5 | 2.16× faster |
| power | 1,024 elements | 16,918.6 | 7,827.3 | 2.16× faster |
| take | 1,024 elements | 2,309.4 | 1,068.2 | 2.16× faster |
| isfinite | 3 elements | 382.8 | 177.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.2 | 216.9 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,667.0 | 1,693.5 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,009.0 | 10,619.5 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,037.5 | 10,166.0 | 2.17× faster |
| pow | 1,024 elements | 16,924.9 | 7,804.1 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,114.5 | 1,435.5 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 703.1 | 324.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,386.0 | 1,560.0 | 2.17× faster |
| operator.divmod | 3 elements | 1,074.7 | 493.1 | 2.18× faster |
| isinf | 3 elements | 383.3 | 175.5 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,671.5 | 764.5 | 2.19× faster |
| signbit | 3 elements | 394.7 | 180.5 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,354.5 | 23,023.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,596.5 | 10,325.5 | 2.19× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,654.0 | 755.5 | 2.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 638.9 | 291.8 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,762.0 | 803.5 | 2.19× faster |
| left shift | 3 elements | 369.2 | 168.3 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 680.5 | 310.0 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,411.7 | 2,463.8 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 675.5 | 307.5 | 2.20× faster |
| arcsinh | 1,024 elements | 17,000.9 | 7,738.1 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,418.0 | 2,010.0 | 2.20× faster |
| copy | 3 elements | 446.1 | 202.4 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,227.5 | 1,917.5 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 643.3 | 291.6 | 2.21× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,141.5 | 970.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,265.5 | 1,479.5 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,051.0 | 1,835.0 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 685.5 | 310.5 | 2.21× faster |
| transpose | 16 × 64 | 368.7 | 166.8 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,763.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,583.0 | 6,135.7 | 2.21× faster |
| concatenate | 3 elements | 586.1 | 264.7 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,973.0 | 1,790.5 | 2.22× faster |
| Output reuse: less | 512 × 3, float64 | 803.8 | 362.2 | 2.22× faster |
| Output reuse: equal | 512 × 3, float64 | 803.9 | 361.1 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,986.5 | 10,317.0 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 798.4 | 357.9 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,682.0 | 753.5 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,192.5 | 1,428.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,524.5 | 22,596.0 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 802.6 | 358.9 | 2.24× faster |
| rad2deg | 3 elements | 348.9 | 155.7 | 2.24× faster |
| floor | 3 elements | 338.9 | 151.1 | 2.24× faster |
| squared distance | 1,024 elements | 1,624.7 | 722.9 | 2.25× faster |
| integer divmod | 3 elements, int64 | 1,026.5 | 456.7 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 372.0 | 165.4 | 2.25× faster |
| Arguments: take clip | 512 × 3, float64 | 2,478.3 | 1,101.9 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,578.0 | 701.5 | 2.25× faster |
| ceil | 3 elements | 339.1 | 150.7 | 2.25× faster |
| bitwise or | 3 elements | 365.3 | 162.3 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,894.5 | 2,174.5 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,525.5 | 1,559.5 | 2.26× faster |
| degrees | 3 elements | 349.5 | 154.6 | 2.26× faster |
| bitwise xor | 3 elements | 364.7 | 160.9 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,649.5 | 1,609.5 | 2.27× faster |
| Array method: flatten | 1,024 elements | 436.5 | 192.4 | 2.27× faster |
| tan | 3 elements | 342.2 | 150.8 | 2.27× faster |
| bitwise and | 3 elements | 364.4 | 160.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,628.0 | 716.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,877.5 | 2,145.5 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,673.0 | 2,053.5 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 413.9 | 181.6 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,348.0 | 9,780.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,426.0 | 2,372.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,830.0 | 1,673.5 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,529.0 | 9,833.0 | 2.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,413.4 | 1,052.4 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,364.5 | 594.5 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,413.5 | 1,922.0 | 2.30× faster |
| integer not equal | 1,024 elements, int64 | 628.1 | 273.5 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 396.0 | 172.4 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,175.1 | 1,817.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,423.5 | 2,360.0 | 2.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.1 | 173.9 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,089.5 | 2,212.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,096.0 | 910.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,519.5 | 1,526.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,526.0 | 1,527.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,534.5 | 1,531.0 | 2.31× faster |
| integer multiply | 1,024 elements, int64 | 773.4 | 334.9 | 2.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,011.5 | 1,736.5 | 2.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,178.5 | 7,430.5 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 394.2 | 170.4 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,554.0 | 1,536.0 | 2.31× faster |
| expm1 | 1,024 elements | 7,446.6 | 3,207.7 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,044.5 | 1,310.0 | 2.32× faster |
| reshape | 1,024 elements | 637.4 | 274.2 | 2.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,286.0 | 7,435.0 | 2.32× faster |
| hypot | 3 elements | 399.8 | 171.9 | 2.33× faster |
| cos | 3 elements | 342.5 | 147.1 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,132.5 | 1,343.0 | 2.33× faster |
| sqrt out | 8 elements | 374.2 | 160.4 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,345.0 | 576.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,492.5 | 11,330.0 | 2.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,060.5 | 7,282.0 | 2.34× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,713.5 | 730.5 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,924.5 | 5,505.0 | 2.35× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 688.7 | 292.7 | 2.35× faster |
| atleast 1d | 3 elements | 245.4 | 104.2 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 923.5 | 391.5 | 2.36× faster |
| atleast 1d | 1,024 elements | 246.9 | 104.5 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,589.0 | 672.5 | 2.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,178.0 | 7,268.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,663.5 | 2,393.5 | 2.37× faster |
| vstack | 1,024 elements | 2,304.1 | 973.7 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 386.3 | 162.9 | 2.37× faster |
| sin | 3 elements | 342.1 | 144.2 | 2.37× faster |
| Output reuse: sign | 8 × 3, float64 | 406.3 | 171.2 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 918.5 | 387.0 | 2.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 472.0 | 198.5 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 162.2 | 2.38× faster |
| copysign | 3 elements | 406.4 | 170.6 | 2.38× faster |
| random.randint | 1,024 elements | 11,530.7 | 4,835.8 | 2.38× faster |
| power | 3 elements | 411.4 | 172.2 | 2.39× faster |
| operator.floordiv | 3 elements | 413.1 | 172.9 | 2.39× faster |
| integer abs | 1,024 elements, int64 | 617.6 | 258.3 | 2.39× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 702.7 | 293.6 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 618.2 | 258.2 | 2.39× faster |
| transpose | 1 × 3 | 371.4 | 155.0 | 2.40× faster |
| bitwise or | 1,024 elements | 705.3 | 294.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 837.0 | 349.0 | 2.40× faster |
| pow | 3 elements | 411.1 | 171.4 | 2.40× faster |
| invert | 3 elements | 330.3 | 137.7 | 2.40× faster |
| nonzero | 3 elements | 513.1 | 213.9 | 2.40× faster |
| positive | 3 elements | 334.7 | 139.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 827.5 | 344.5 | 2.40× faster |
| unravel index | 3 elements | 770.7 | 320.6 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,651.0 | 8,167.0 | 2.41× faster |
| operator.xor | 1,024 elements | 658.2 | 273.5 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 376.4 | 156.4 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,522.5 | 1,462.5 | 2.41× faster |
| bitwise invert | 3 elements | 330.2 | 136.9 | 2.41× faster |
| bitwise not | 3 elements | 330.2 | 136.9 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,765.0 | 1,975.5 | 2.41× faster |
| bitwise xor | 1,024 elements | 705.0 | 292.2 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 464.5 | 192.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 843.5 | 349.5 | 2.41× faster |
| operator.right shift | 3 elements | 392.6 | 162.5 | 2.42× faster |
| integer operator.power | 3 elements, int64 | 386.1 | 159.8 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,775.5 | 1,975.0 | 2.42× faster |
| copy | 1,024 elements | 661.6 | 273.5 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,378.0 | 569.5 | 2.42× faster |
| arccos | 3 elements | 337.7 | 139.3 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,885.0 | 1,187.5 | 2.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,403.4 | 1,400.5 | 2.43× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,994.0 | 820.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 910.5 | 374.5 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,341.0 | 1,781.5 | 2.44× faster |
| integer not equal | 3 elements, int64 | 366.6 | 150.4 | 2.44× faster |
| bitwise and | 1,024 elements | 708.1 | 290.5 | 2.44× faster |
| copysign | 1,024 elements | 1,255.4 | 514.9 | 2.44× faster |
| integer less | 3 elements, int64 | 370.6 | 152.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,498.0 | 1,434.5 | 2.44× faster |
| integer less equal | 3 elements, int64 | 366.8 | 150.1 | 2.44× faster |
| shape | 1,024 elements | 205.6 | 84.1 | 2.44× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 475.0 | 194.0 | 2.45× faster |
| integer greater | 3 elements, int64 | 368.3 | 150.4 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,560.0 | 637.0 | 2.45× faster |
| integer operator.subtract | 3 elements, int64 | 401.7 | 164.0 | 2.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,105.0 | 7,381.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,108.5 | 859.5 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,428.0 | 582.0 | 2.45× faster |
| all | 1,024 elements | 2,145.2 | 874.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.0 | 774.0 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,369.5 | 557.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,732.0 | 8,029.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,598.0 | 650.0 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 892.5 | 363.0 | 2.46× faster |
| shape | 3 elements | 206.0 | 83.7 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,681.0 | 1,899.0 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 845.5 | 343.0 | 2.47× faster |
| integer minimum | 3 elements, int64 | 373.1 | 151.3 | 2.47× faster |
| atleast 2d | 1,024 elements | 480.9 | 194.7 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.6 | 156.5 | 2.47× faster |
| arctan | 1,024 elements | 6,210.1 | 2,513.2 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,905.0 | 2,388.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,421.0 | 7,853.0 | 2.47× faster |
| add | 1,024 elements | 645.3 | 260.7 | 2.48× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,356.5 | 548.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,208.0 | 7,757.5 | 2.48× faster |
| integer maximum | 3 elements, int64 | 372.4 | 150.4 | 2.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,086.5 | 1,246.5 | 2.48× faster |
| integer operator.not equal | 1,024 elements, int64 | 661.8 | 267.2 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 602.0 | 243.0 | 2.48× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.8 | 152.5 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,372.5 | 554.0 | 2.48× faster |
| isscalar | 1,024 elements | 680.5 | 274.6 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,025.5 | 2,027.0 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 386.4 | 155.8 | 2.48× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 819.9 | 330.5 | 2.48× faster |
| atleast 2d | 3 elements | 485.0 | 195.4 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,749.5 | 1,510.0 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,626.5 | 1,863.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 842.0 | 339.0 | 2.48× faster |
| integer positive | 3 elements, int64 | 332.1 | 133.7 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,134.3 | 858.0 | 2.49× faster |
| operator.left shift | 3 elements | 398.0 | 159.8 | 2.49× faster |
| result type | 3 elements | 183.7 | 73.7 | 2.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,015.0 | 1,209.5 | 2.49× faster |
| log1p | 1,024 elements | 8,360.0 | 3,353.2 | 2.49× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,996.5 | 2,001.5 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,095.5 | 2,039.0 | 2.50× faster |
| isscalar | 3 elements | 683.8 | 273.6 | 2.50× faster |
| diagonal | 1 × 3 | 611.6 | 244.5 | 2.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,594.6 | 1,037.1 | 2.50× faster |
| result type | 1,024 elements | 183.7 | 73.4 | 2.50× faster |
| unique: return counts | 512 elements | 12,468.5 | 4,974.5 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,025.5 | 2,003.5 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,063.5 | 2,018.0 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,354.5 | 539.5 | 2.51× faster |
| logical and | 1,024 elements | 1,614.5 | 641.5 | 2.52× faster |
| diagonal | 32 × 32 | 614.2 | 244.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,296.5 | 3,293.0 | 2.52× faster |
| in-place right shift | 1,024 elements | 1,372.0 | 544.5 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,060.0 | 2,005.5 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 5,562.4 | 2,201.9 | 2.53× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 949.6 | 375.8 | 2.53× faster |
| sign | 3 elements | 341.7 | 135.2 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,875.7 | 3,510.9 | 2.53× faster |
| Arguments: tobytes order | 8 × 3, float64 | 390.2 | 154.3 | 2.53× faster |
| arcsin | 1,024 elements | 6,199.5 | 2,446.8 | 2.53× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,439.7 | 962.8 | 2.53× faster |
| integer equal | 3 elements, int64 | 382.6 | 150.9 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,595.1 | 1,023.3 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,416.5 | 558.5 | 2.54× faster |
| integer operator.equal | 1,024 elements, int64 | 672.2 | 264.9 | 2.54× faster |
| operator.xor | 3 elements | 396.1 | 156.0 | 2.54× faster |
| less | 3 elements | 387.5 | 152.5 | 2.54× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,451.0 | 570.0 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,396.0 | 547.5 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,622.5 | 1,420.5 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.4 | 148.7 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,511.5 | 591.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,138.5 | 7,874.0 | 2.56× faster |
| where | 1,024 elements | 1,729.6 | 676.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,922.5 | 751.2 | 2.56× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,219.5 | 476.5 | 2.56× faster |
| reshape | 3 elements | 649.2 | 253.6 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.0 | 568.5 | 2.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 835.3 | 325.9 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.5 | 547.5 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 879.5 | 343.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,251.5 | 7,897.0 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 650.1 | 253.5 | 2.56× faster |
| integer negative | 3 elements, int64 | 352.0 | 137.2 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.5 | 553.5 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,467.5 | 1,351.0 | 2.57× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.8 | 153.8 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,975.0 | 6,999.0 | 2.57× faster |
| where(condition): 2d | 8 × 2 | 678.4 | 264.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,544.0 | 7,605.5 | 2.57× faster |
| not equal | 3 elements | 391.4 | 152.3 | 2.57× faster |
| interp.unordered | 3 elements | 809.3 | 314.7 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.0 | 547.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,934.0 | 750.5 | 2.58× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.4 | 153.0 | 2.58× faster |
| Output reuse: invert | 8 × 3, int64 | 376.8 | 146.1 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,102.5 | 1,590.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,454.0 | 563.0 | 2.58× faster |
| flip | 1,024 elements | 418.2 | 161.9 | 2.58× faster |
| integer greater equal | 3 elements, int64 | 388.0 | 150.1 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,802.5 | 7,660.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,115.5 | 10,468.5 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,459.5 | 563.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,907.0 | 7,675.0 | 2.59× faster |
| less equal | 3 elements | 395.5 | 152.4 | 2.60× faster |
| greater equal | 3 elements | 394.9 | 152.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,202.5 | 2,002.0 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,111.0 | 1,196.5 | 2.60× faster |
| equal | 3 elements | 398.4 | 153.2 | 2.60× faster |
| integer abs | 3 elements, int64 | 331.6 | 127.5 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.5 | 491.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 2,081.0 | 2.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,891.9 | 1,494.3 | 2.60× faster |
| maximum | 3 elements | 384.3 | 147.5 | 2.61× faster |
| integer absolute | 3 elements, int64 | 332.3 | 127.5 | 2.61× faster |
| divmod | 3 elements | 1,003.3 | 384.9 | 2.61× faster |
| minimum | 3 elements | 384.9 | 147.5 | 2.61× faster |
| Output reuse: vecdot | 8 × 3, float64 | 970.6 | 371.8 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,458.0 | 558.5 | 2.61× faster |
| round.decimals | 3 elements | 2,400.1 | 919.2 | 2.61× faster |
| log2 | 1,024 elements | 7,407.7 | 2,836.4 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,245.5 | 2,008.0 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,402.5 | 536.5 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,417.0 | 542.0 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,096.0 | 8,067.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 540.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,261.0 | 1,246.0 | 2.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,526.5 | 9,747.5 | 2.62× faster |
| Output reuse: abs | 8 × 3, float64 | 390.2 | 149.0 | 2.62× faster |
| Output reuse: negative | 8 × 3, float64 | 389.9 | 148.7 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,371.5 | 7,383.5 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,461.5 | 557.0 | 2.62× faster |
| frombuffer.offset | 3 elements | 483.4 | 184.2 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,428.0 | 10,442.5 | 2.63× faster |
| around.decimals | 3 elements | 2,341.0 | 891.2 | 2.63× faster |
| logical not | 3 elements | 360.2 | 137.1 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,604.5 | 610.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,648.5 | 10,125.5 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 388.6 | 147.6 | 2.63× faster |
| logical xor | 1,024 elements | 1,606.7 | 610.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,230.5 | 1,601.5 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,956.5 | 9,447.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,207.0 | 6,892.0 | 2.64× faster |
| fmin | 3 elements | 452.5 | 171.1 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,942.5 | 10,177.5 | 2.65× faster |
| flip | 3 elements | 416.5 | 157.3 | 2.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 397.9 | 150.2 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,913.5 | 3,364.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,818.0 | 10,118.0 | 2.65× faster |
| interp | 3 elements | 821.3 | 309.5 | 2.65× faster |
| greater | 3 elements | 399.3 | 150.3 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,314.5 | 7,269.5 | 2.66× faster |
| frombuffer.offset | 1,024 elements | 490.4 | 184.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,494.5 | 2,066.5 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,035.0 | 7,532.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,366.5 | 513.5 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,500.5 | 7,324.0 | 2.66× faster |
| logical and | 3 elements | 418.8 | 157.2 | 2.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,956.0 | 1,108.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,077.5 | 1,526.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,455.0 | 7,282.0 | 2.67× faster |
| minimum | 1,024 elements | 701.9 | 262.7 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,125.5 | 420.5 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,977.0 | 10,074.0 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.2 | 148.5 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,935.5 | 1,466.5 | 2.68× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 484.5 | 180.5 | 2.68× faster |
| mod | 3 elements | 389.0 | 144.9 | 2.68× faster |
| diff | 1,024 elements | 2,240.7 | 834.6 | 2.68× faster |
| matmul | 1,024 elements | 880.8 | 328.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,651.5 | 2,103.5 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 878.0 | 326.5 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,845.6 | 4,775.9 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 148.7 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,594.5 | 592.5 | 2.69× faster |
| maximum | 1,024 elements | 703.5 | 261.3 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,143.5 | 1,538.5 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,805.8 | 4,011.8 | 2.69× faster |
| right shift | 1,024 elements | 760.3 | 282.2 | 2.69× faster |
| squeeze | 1 × 3 | 289.2 | 107.2 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,210.5 | 1,560.0 | 2.70× faster |
| remainder | 3 elements | 390.3 | 144.6 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,470.5 | 1,285.0 | 2.70× faster |
| integer operator.invert | 3 elements, int64 | 349.8 | 129.2 | 2.71× faster |
| fmax | 3 elements | 455.9 | 168.3 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,211.0 | 9,675.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,460.5 | 539.0 | 2.71× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,233.3 | 3,407.2 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,440.5 | 531.5 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,056.0 | 1,127.5 | 2.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 814.6 | 300.5 | 2.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,055.1 | 756.9 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,419.0 | 521.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,172.5 | 1,165.5 | 2.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,899.5 | 5,469.5 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 532.0 | 2.73× faster |
| sqrt | 3 elements | 332.5 | 121.9 | 2.73× faster |
| count nonzero | 3 elements | 274.6 | 100.6 | 2.73× faster |
| integer operator.greater equal | 3 elements, int64 | 395.2 | 144.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,683.0 | 2,076.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,277.5 | 1,197.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,463.0 | 1,264.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,718.0 | 2,087.0 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,446.5 | 4,907.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,591.0 | 2,038.0 | 2.74× faster |
| integer operator.less equal | 3 elements, int64 | 394.5 | 143.8 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 395.6 | 144.2 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,547.5 | 564.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,133.0 | 6,969.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,666.5 | 9,712.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 903.5 | 329.0 | 2.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,587.5 | 6,766.5 | 2.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,301.5 | 7,015.5 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 352.4 | 128.0 | 2.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,288.5 | 468.0 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,585.5 | 2,028.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,421.5 | 1,242.0 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,515.5 | 6,719.5 | 2.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.8 | 145.4 | 2.76× faster |
| dot | 1,024 elements | 649.7 | 235.1 | 2.76× faster |
| array equiv | 1,024 elements | 1,929.5 | 698.1 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.0 | 2,047.0 | 2.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,629.0 | 6,714.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,135.5 | 1,130.0 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,588.0 | 2,012.5 | 2.78× faster |
| negative | 3 elements | 344.6 | 124.1 | 2.78× faster |
| integer operator.equal | 3 elements, int64 | 400.6 | 144.1 | 2.78× faster |
| arccos | 1,024 elements | 6,357.6 | 2,286.5 | 2.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 492.5 | 177.0 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,233.0 | 1,161.5 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,464.5 | 526.0 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,708.5 | 2,048.5 | 2.79× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,415.5 | 5,526.5 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,549.0 | 3,064.5 | 2.79× faster |
| sort | 3 elements, non-monotonic | 799.4 | 285.9 | 2.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,534.5 | 548.5 | 2.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 506.5 | 181.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.5 | 499.5 | 2.80× faster |
| vstack | 3 elements | 1,766.4 | 630.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,422.5 | 2,290.0 | 2.80× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 422.7 | 150.6 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 354.7 | 126.3 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.5 | 524.0 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 354.1 | 125.7 | 2.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,258.0 | 1,156.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 343.7 | 122.0 | 2.82× faster |
| broadcast arrays | 3 elements | 1,049.8 | 372.6 | 2.82× faster |
| argwhere | 1,024 elements | 5,297.1 | 1,879.9 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 761.0 | 270.0 | 2.82× faster |
| operator.matmul | 1,024 elements | 830.7 | 294.5 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 772.0 | 273.5 | 2.82× faster |
| abs | 3 elements | 344.1 | 121.7 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 343.6 | 121.5 | 2.83× faster |
| round.decimals | 1,024 elements | 3,611.8 | 1,276.4 | 2.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,924.5 | 5,272.5 | 2.83× faster |
| around.decimals | 1,024 elements | 3,545.9 | 1,252.3 | 2.83× faster |
| absolute | 3 elements | 344.1 | 121.5 | 2.83× faster |
| left shift | 1,024 elements | 712.6 | 251.6 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,461.5 | 516.0 | 2.83× faster |
| array equal | 1,024 elements | 1,612.6 | 569.3 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,771.0 | 2,036.5 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,227.5 | 8,897.0 | 2.84× faster |
| fliplr | 1,024 elements | 355.3 | 125.3 | 2.84× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,648.0 | 5,516.0 | 2.84× faster |
| diag | 3 elements | 998.8 | 351.4 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,421.5 | 8,587.5 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 26,857.6 | 9,439.1 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,877.0 | 1,362.5 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.0 | 526.5 | 2.85× faster |
| column stack | 3 elements | 1,629.1 | 571.5 | 2.85× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,154.5 | 1,106.5 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 410.1 | 143.8 | 2.85× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 579.3 | 203.1 | 2.85× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,497.0 | 6,830.0 | 2.85× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,363.2 | 1,876.5 | 2.86× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,560.8 | 3,345.1 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 351.1 | 122.8 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,397.0 | 487.5 | 2.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,156.0 | 6,330.0 | 2.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,040.0 | 6,287.5 | 2.87× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,499.5 | 522.5 | 2.87× faster |
| isposinf | 1,024 elements | 2,211.7 | 769.9 | 2.87× faster |
| fliplr | 3 elements | 356.9 | 124.2 | 2.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,626.7 | 566.0 | 2.87× faster |
| integer positive | 1,024 elements, int64 | 572.3 | 199.1 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,602.5 | 2,295.5 | 2.88× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.5 | 521.5 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,568.0 | 8,884.0 | 2.88× faster |
| integer true divide | 3 elements, int64 | 834.5 | 289.9 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,535.0 | 2,269.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,536.0 | 1,227.5 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 372.5 | 129.1 | 2.89× faster |
| integer divide | 3 elements, int64 | 841.7 | 291.7 | 2.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,505.0 | 521.5 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 417.9 | 144.8 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,707.5 | 2,315.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,670.5 | 8,512.0 | 2.90× faster |
| distance | 1,024 elements | 2,272.3 | 781.9 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,493.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,623.0 | 8,436.5 | 2.92× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,229.1 | 763.5 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 783.0 | 268.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,940.0 | 8,534.5 | 2.92× faster |
| inner | 1,024 elements | 836.1 | 286.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,515.0 | 1,544.0 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,077.0 | 1,393.0 | 2.93× faster |
| arange | 3 elements | 384.7 | 131.3 | 2.93× faster |
| bool | scalar 1,024 | 256.8 | 87.6 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,486.5 | 1,189.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,022.0 | 1,371.5 | 2.93× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,048.5 | 697.5 | 2.94× faster |
| squared length | 1,024 elements | 676.5 | 230.3 | 2.94× faster |
| in-place floor divide | 3 elements | 932.0 | 317.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,618.0 | 2,926.5 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 787.0 | 267.0 | 2.95× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 721.0 | 244.5 | 2.95× faster |
| ones | 1,024 elements | 1,127.5 | 381.8 | 2.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,539.0 | 1,197.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,521.0 | 1,529.0 | 2.96× faster |
| argmin | 1,024 elements | 1,092.3 | 369.4 | 2.96× faster |
| bool | scalar 3 | 256.8 | 86.8 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,425.5 | 4,535.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.5 | 410.0 | 2.96× faster |
| random.rand | 3 elements | 529.8 | 178.8 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.0 | 402.5 | 2.96× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 729.5 | 246.0 | 2.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,004.9 | 338.7 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,534.0 | 1,527.5 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,557.0 | 1,531.5 | 2.98× faster |
| flatnonzero | 3 elements | 890.6 | 299.3 | 2.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,420.5 | 1,485.5 | 2.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,783.0 | 2,278.5 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 807.5 | 270.5 | 2.99× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,516.9 | 508.0 | 2.99× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,767.5 | 1,596.0 | 2.99× faster |
| diag | 32 elements | 1,337.5 | 447.7 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 770.0 | 257.5 | 2.99× faster |
| sign | 1,024 elements | 1,207.5 | 403.3 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,806.5 | 1,605.0 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,079.3 | 360.3 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,595.5 | 1,533.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,488.5 | 8,167.0 | 3.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,106.8 | 1,368.4 | 3.00× faster |
| Array method: prod | 3 elements | 622.2 | 207.2 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.5 | 1,099.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,812.0 | 1,600.0 | 3.01× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,832.0 | 1,273.0 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,473.5 | 489.5 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,445.0 | 480.0 | 3.01× faster |
| operator.left shift | 1,024 elements | 719.4 | 238.9 | 3.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,648.5 | 1,543.5 | 3.01× faster |
| Arguments: unique equal nan | 512 elements | 11,235.8 | 3,720.8 | 3.02× faster |
| array equiv | 3 elements | 1,526.7 | 505.4 | 3.02× faster |
| linspace: dtype=bool | 512 samples | 6,238.4 | 2,063.6 | 3.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,699.0 | 1,223.5 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,617.5 | 1,526.5 | 3.02× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,494.5 | 494.0 | 3.03× faster |
| linspace: dtype=float64 | 512 samples | 5,578.7 | 1,843.9 | 3.03× faster |
| integer operator.true divide | 3 elements, int64 | 850.9 | 281.2 | 3.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,577.0 | 521.0 | 3.03× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,478.0 | 488.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,547.0 | 8,093.0 | 3.03× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,099.2 | 362.3 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,597.0 | 2,173.5 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 741.0 | 244.0 | 3.04× faster |
| arange | 1,024 elements | 712.7 | 234.4 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 727.5 | 239.0 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,621.5 | 532.5 | 3.05× faster |
| Arguments: take clip | 8 × 3, float64 | 1,002.9 | 328.9 | 3.05× faster |
| vecdot | 1,024 elements | 828.3 | 271.6 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,252.0 | 410.5 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,869.5 | 1,922.5 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,852.0 | 1,588.5 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,131.1 | 697.6 | 3.05× faster |
| operator.right shift | 1,024 elements | 835.8 | 272.6 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,719.0 | 1,539.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,697.5 | 1,530.5 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,810.0 | 1,566.0 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,626.4 | 4,433.5 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,801.0 | 1,562.0 | 3.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,454.5 | 473.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,660.0 | 539.5 | 3.08× faster |
| isneginf | 1,024 elements | 1,793.2 | 582.6 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,891.5 | 1,911.0 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,499.0 | 485.5 | 3.09× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,287.3 | 416.7 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,251.5 | 405.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,743.5 | 1,534.0 | 3.09× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 752.0 | 243.0 | 3.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,427.0 | 461.0 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.5 | 413.0 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,815.0 | 7,046.5 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,856.5 | 599.2 | 3.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,982.9 | 4,835.4 | 3.10× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,505.0 | 485.5 | 3.10× faster |
| eye | 2 × 2 | 1,039.1 | 334.8 | 3.10× faster |
| in-place left shift | 1,024 elements | 1,250.5 | 402.5 | 3.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 649.3 | 208.6 | 3.11× faster |
| stack | 1,024 elements | 2,602.3 | 836.0 | 3.11× faster |
| ptp | 1,024 elements | 2,460.4 | 789.5 | 3.12× faster |
| fmin.different | 3 elements | 408.9 | 131.1 | 3.12× faster |
| 3D vector negation | pre-existing rows | 363.2 | 116.3 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,399.5 | 6,843.5 | 3.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,568.5 | 501.5 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 653.5 | 208.9 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,232.0 | 393.5 | 3.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 650.3 | 207.7 | 3.13× faster |
| ix  | 1,024 elements | 1,891.7 | 603.9 | 3.13× faster |
| 2D vector negation | pre-existing rows | 363.0 | 115.8 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,194.4 | 699.6 | 3.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,524.4 | 485.0 | 3.14× faster |
| Output reuse: fmax | 8 × 3, float64 | 653.9 | 207.9 | 3.15× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 755.0 | 240.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,765.5 | 1,196.5 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,927.5 | 1,564.5 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.0 | 402.0 | 3.15× faster |
| Array method: prod | 1,024 elements | 1,728.5 | 547.5 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,538.5 | 1,437.5 | 3.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,496.5 | 1,424.0 | 3.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,002.5 | 634.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,233.5 | 390.5 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,581.0 | 500.5 | 3.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,272.0 | 1,352.0 | 3.16× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,050.7 | 332.5 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.0 | 403.0 | 3.16× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,273.5 | 402.0 | 3.17× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,316.2 | 415.2 | 3.17× faster |
| Arguments: searchsorted right | 512 elements | 958.3 | 302.2 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,920.5 | 1,234.0 | 3.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,557.5 | 490.0 | 3.18× faster |
| moveaxis | 1 × 3 | 2,104.7 | 660.5 | 3.19× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,037.2 | 639.1 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,956.5 | 1,241.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,244.5 | 390.0 | 3.19× faster |
| linspace: dtype=int64 | 512 samples | 6,939.5 | 2,174.5 | 3.19× faster |
| cos | 1,024 elements | 7,596.2 | 2,377.5 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,917.0 | 1,225.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,931.0 | 1,226.0 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 428.5 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,914.5 | 1,219.5 | 3.21× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 745.0 | 232.0 | 3.21× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,184.5 | 368.0 | 3.22× faster |
| Output reuse: argmax | 8 × 3, float64 | 922.1 | 286.4 | 3.22× faster |
| ix  | 3 elements | 1,886.6 | 584.9 | 3.23× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,257.0 | 389.5 | 3.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,527.5 | 1,093.0 | 3.23× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 232.0 | 3.23× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.9 | 117.8 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.0 | 429.5 | 3.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,761.0 | 1,469.5 | 3.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.0 | 378.5 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,882.5 | 1,505.0 | 3.24× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,847.0 | 1,185.5 | 3.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,136.0 | 1,582.5 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,540.0 | 474.5 | 3.25× faster |
| Array method: sum | 1,024 elements | 764.1 | 235.4 | 3.25× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,056.7 | 325.4 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,025.5 | 1,239.0 | 3.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,977.4 | 607.8 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,618.0 | 497.0 | 3.26× faster |
| array equal | 3 elements | 1,246.8 | 382.4 | 3.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,356.0 | 8,075.8 | 3.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 435.5 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,641.0 | 1,420.0 | 3.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,244.0 | 380.5 | 3.27× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,670.4 | 816.6 | 3.27× faster |
| nanmax | 1,024 elements, finite/NaN | 2,961.2 | 905.2 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.5 | 1,436.0 | 3.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,406.5 | 429.0 | 3.28× faster |
| cumsum | 1,024 elements | 3,862.8 | 1,177.0 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,510.0 | 460.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,051.0 | 1,234.0 | 3.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,482.0 | 451.0 | 3.29× faster |
| log10 | 1,024 elements | 9,352.1 | 2,842.3 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,761.5 | 1,142.5 | 3.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,365.5 | 414.0 | 3.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,294.5 | 392.0 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.5 | 425.5 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,473.5 | 445.5 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,296.5 | 1,597.5 | 3.32× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,082.5 | 326.4 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,582.0 | 477.0 | 3.32× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,383.0 | 416.6 | 3.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,548.0 | 1,068.5 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,736.5 | 1,125.0 | 3.32× faster |
| moveaxis | 16 × 64 | 2,097.1 | 630.8 | 3.32× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,387.4 | 417.2 | 3.33× faster |
| ones like | 1,024 elements | 1,405.4 | 422.5 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.5 | 388.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,610.0 | 483.5 | 3.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,437.0 | 431.5 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,761.0 | 1,429.5 | 3.33× faster |
| integer operator.positive | 1,024 elements, int64 | 619.4 | 185.9 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,393.5 | 417.5 | 3.34× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,404.0 | 420.5 | 3.34× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,394.0 | 417.5 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,235.5 | 1,268.0 | 3.34× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,401.5 | 419.5 | 3.34× faster |
| sin out | 512 elements | 3,968.0 | 1,187.3 | 3.34× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,525.6 | 456.3 | 3.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,460.5 | 436.5 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 925.3 | 276.4 | 3.35× faster |
| hstack | 1,024 elements | 1,881.8 | 562.1 | 3.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,589.5 | 474.0 | 3.35× faster |
| diff | 3 elements | 1,753.5 | 522.9 | 3.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,431.0 | 1,023.0 | 3.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.5 | 381.5 | 3.35× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,865.1 | 2,940.0 | 3.36× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,140.2 | 935.8 | 3.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,050.5 | 313.0 | 3.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 420.0 | 3.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,044.6 | 608.6 | 3.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,497.9 | 445.7 | 3.36× faster |
| trace | 32 × 32 | 1,053.0 | 313.3 | 3.36× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,564.0 | 3,440.6 | 3.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,487.0 | 442.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,324.5 | 1,283.5 | 3.37× faster |
| Array protocol: contains | 1,024 int64 elements | 1,845.4 | 547.4 | 3.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,955.0 | 1,173.0 | 3.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,477.5 | 438.0 | 3.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,260.0 | 373.5 | 3.37× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,505.1 | 2,222.8 | 3.38× faster |
| full | 1,024 elements | 1,022.1 | 302.5 | 3.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,392.0 | 411.5 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,183.5 | 1,235.5 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,987.0 | 586.0 | 3.39× faster |
| Array method: min | 3 elements | 548.6 | 161.6 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,315.0 | 1,270.5 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,347.0 | 396.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,669.0 | 4,011.8 | 3.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,568.6 | 460.2 | 3.41× faster |
| full like | 1,024 elements | 1,177.3 | 345.1 | 3.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 631.6 | 185.1 | 3.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,511.0 | 442.5 | 3.41× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,560.5 | 456.7 | 3.42× faster |
| Output reuse: sum | 512 × 3, float64 | 9,073.4 | 2,653.7 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,033.0 | 302.0 | 3.42× faster |
| in-place power | 3 elements | 475.5 | 139.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,043.0 | 1,474.0 | 3.42× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,290.0 | 376.0 | 3.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,904.0 | 1,136.0 | 3.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,678.0 | 488.0 | 3.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,537.5 | 447.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,327.5 | 1,545.0 | 3.45× faster |
| linspace: retstep=True | 512 samples | 5,246.3 | 1,521.1 | 3.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,372.5 | 397.0 | 3.46× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.5 | 412.0 | 3.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,171.2 | 915.9 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,057.5 | 1,171.5 | 3.46× faster |
| rollaxis | 1 × 3 | 622.3 | 179.6 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,101.0 | 1,183.5 | 3.47× faster |
| trace | 1 × 3 | 1,017.7 | 293.5 | 3.47× faster |
| Array method: max | 3 elements | 556.9 | 160.5 | 3.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,304.0 | 375.5 | 3.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,070.7 | 884.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,234.5 | 1,219.0 | 3.47× faster |
| rollaxis | 16 × 64 | 619.4 | 178.1 | 3.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,599.0 | 459.5 | 3.48× faster |
| Array method: any | 3 elements | 1,122.5 | 321.7 | 3.49× faster |
| Output reuse: round | 512 × 3, float64 | 1,378.9 | 394.6 | 3.49× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.5 | 417.5 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,657.5 | 473.5 | 3.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,352.7 | 956.8 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,075.5 | 6,007.5 | 3.51× faster |
| stack | 3 elements | 1,829.7 | 521.5 | 3.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,663.0 | 5,319.0 | 3.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,467.5 | 988.0 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,266.5 | 1,784.5 | 3.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,822.0 | 1,373.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,588.5 | 1,306.0 | 3.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,090.0 | 1,162.5 | 3.52× faster |
| ravel multi index | 3 elements | 950.9 | 269.8 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,327.0 | 1,227.0 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,621.0 | 5,563.0 | 3.53× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,511.0 | 428.0 | 3.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 736.2 | 208.5 | 3.53× faster |
| intp | scalar 1,024 | 292.6 | 82.8 | 3.53× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,905.4 | 538.5 | 3.54× faster |
| Output reuse: stack | 8 × 3, float64 | 2,332.1 | 658.5 | 3.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,272.0 | 1,768.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,809.5 | 1,355.5 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 660.1 | 186.0 | 3.55× faster |
| eye | 32 × 32 | 1,514.0 | 426.3 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,179.5 | 1,456.5 | 3.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 665.9 | 187.1 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,591.0 | 447.0 | 3.56× faster |
| cross | 1,024 × 3 | 22,938.4 | 6,426.4 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,670.0 | 1,308.0 | 3.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,154.1 | 883.0 | 3.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,783.5 | 6,098.0 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,370.0 | 1,223.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,727.0 | 1,322.0 | 3.58× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,388.4 | 388.2 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,652.5 | 1,300.0 | 3.58× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,466.0 | 409.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,873.5 | 1,359.5 | 3.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,501.5 | 418.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,748.5 | 1,878.0 | 3.59× faster |
| nanmin | 1,024 elements, finite/NaN | 2,910.6 | 809.1 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,525.5 | 424.0 | 3.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,107.5 | 5,588.0 | 3.60× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,403.1 | 389.8 | 3.60× faster |
| sin | 1,024 elements | 6,783.6 | 1,881.3 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,557.0 | 986.0 | 3.61× faster |
| take | 3 elements | 928.2 | 257.2 | 3.61× faster |
| Arguments: index range | 8 × 3, float64 | 2,212.0 | 612.4 | 3.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,514.0 | 419.0 | 3.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,514.0 | 419.0 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,612.0 | 7,641.0 | 3.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,603.0 | 443.5 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,256.0 | 1,176.0 | 3.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,135.0 | 1,418.5 | 3.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,538.0 | 424.0 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,560.5 | 430.0 | 3.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,013.5 | 1,381.0 | 3.63× faster |
| logical or | 1,024 elements | 1,631.5 | 449.4 | 3.63× faster |
| Array protocol: iter | 1,024 int64 elements | 29,050.5 | 7,986.3 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,243.0 | 1,166.0 | 3.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,638.5 | 448.5 | 3.65× faster |
| Output reuse: cos | 512 × 3, float64 | 10,709.5 | 2,931.2 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,438.8 | 2,850.4 | 3.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,522.5 | 415.5 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,318.0 | 1,178.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,152.5 | 3,314.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,760.5 | 1,290.5 | 3.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,851.0 | 1,314.0 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,236.0 | 605.5 | 3.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,706.5 | 462.0 | 3.69× faster |
| meshgrid | two 32-element vectors | 11,129.9 | 3,012.3 | 3.69× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,318.0 | 6,027.0 | 3.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,604.5 | 432.0 | 3.71× faster |
| outer | 1,024 elements | 12,947.2 | 3,483.8 | 3.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,749.0 | 1,275.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,599.0 | 1,771.0 | 3.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,603.5 | 698.5 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 1,015.7 | 271.9 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,460.5 | 3,602.0 | 3.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 634.3 | 169.7 | 3.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,813.5 | 1,019.5 | 3.74× faster |
| intp | scalar 3 | 307.6 | 82.2 | 3.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,508.0 | 402.5 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,410.9 | 642.7 | 3.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,773.0 | 5,803.5 | 3.75× faster |
| Output reuse: equal | 8 × 3, float64 | 637.7 | 169.8 | 3.76× faster |
| Output reuse: greater | 8 × 3, float64 | 636.3 | 169.4 | 3.76× faster |
| linspace: endpoint=False | 512 samples | 4,744.7 | 1,261.9 | 3.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 637.1 | 169.1 | 3.77× faster |
| linalg.norm | 1,024 elements | 1,176.7 | 312.1 | 3.77× faster |
| int64 | scalar 3 | 307.0 | 81.4 | 3.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,914.8 | 1,037.0 | 3.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,976.5 | 5,291.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,193.5 | 3,228.5 | 3.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,082.0 | 5,048.5 | 3.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,304.5 | 3,519.5 | 3.78× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,480.0 | 391.5 | 3.78× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,062.2 | 544.8 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,580.5 | 3,320.5 | 3.79× faster |
| int64 | scalar 1,024 | 308.8 | 81.5 | 3.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,845.2 | 1,013.2 | 3.80× faster |
| Output reuse: less | 8 × 3, float64 | 636.4 | 167.5 | 3.80× faster |
| fromiter | 1,024 elements | 19,833.8 | 5,218.3 | 3.80× faster |
| Output reuse: sin | 512 × 3, float64 | 10,288.1 | 2,704.9 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,439.5 | 3,269.0 | 3.81× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,776.3 | 729.1 | 3.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,422.0 | 3,513.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,778.0 | 1,250.5 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,210.0 | 3,195.0 | 3.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,652.0 | 432.0 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,903.0 | 1,543.5 | 3.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,582.0 | 3,541.5 | 3.84× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,455.0 | 379.0 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 935.8 | 243.6 | 3.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,801.5 | 1,249.5 | 3.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,949.5 | 1,286.5 | 3.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,914.0 | 1,537.0 | 3.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,898.4 | 1,011.0 | 3.86× faster |
| Output reuse: tan | 512 × 3, float64 | 10,999.5 | 2,841.1 | 3.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,072.0 | 1,309.0 | 3.87× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,229.7 | 317.3 | 3.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,596.0 | 411.5 | 3.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 633.5 | 163.2 | 3.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,799.5 | 1,235.5 | 3.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,689.0 | 1,207.0 | 3.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,820.0 | 1,240.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,783.0 | 1,230.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,814.0 | 1,237.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,646.5 | 423.0 | 3.89× faster |
| bincount | 1,024 elements | 1,303.6 | 334.9 | 3.89× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,235.5 | 317.4 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,652.0 | 1,195.0 | 3.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,949.0 | 1,524.5 | 3.90× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,539.4 | 906.5 | 3.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,984.0 | 1,530.5 | 3.91× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,440.8 | 624.2 | 3.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,011.0 | 1,280.5 | 3.91× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,867.7 | 477.0 | 3.92× faster |
| expand dims | 3 elements | 1,288.1 | 328.3 | 3.92× faster |
| expand dims | 1,024 elements | 1,291.1 | 329.0 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,839.0 | 1,232.0 | 3.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,585.5 | 403.5 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,338.5 | 340.0 | 3.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,851.0 | 1,226.0 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,385.5 | 3,123.5 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,863.5 | 2,986.5 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,927.0 | 3,243.0 | 3.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,914.0 | 1,480.5 | 3.99× faster |
| identity | 2 × 2 | 1,432.3 | 357.8 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,850.5 | 2,957.0 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 851.4 | 212.2 | 4.01× faster |
| degrees | 1,024 elements | 1,747.1 | 435.2 | 4.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,686.5 | 1,913.5 | 4.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,997.8 | 992.7 | 4.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,789.0 | 1,436.5 | 4.03× faster |
| rad2deg | 1,024 elements | 1,755.1 | 435.3 | 4.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,142.5 | 283.2 | 4.03× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 756.5 | 187.5 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,513.0 | 3,589.0 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 871.6 | 215.5 | 4.04× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,597.9 | 641.3 | 4.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,878.0 | 3,178.5 | 4.05× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,710.0 | 422.0 | 4.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,581.0 | 5,566.0 | 4.06× faster |
| 2D vector addition | indexed row, tuple as right operand | 901.7 | 221.9 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,754.5 | 2,890.5 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,154.1 | 283.7 | 4.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,193.0 | 1,276.0 | 4.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,372.5 | 1,317.0 | 4.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 881.0 | 215.6 | 4.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,721.3 | 421.2 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 875.1 | 214.1 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,030.0 | 1,475.0 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,842.0 | 1,428.0 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,623.5 | 3,573.0 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,596.0 | 3,565.5 | 4.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,837.5 | 1,425.0 | 4.10× faster |
| around | 1,024 elements | 1,333.9 | 325.6 | 4.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,661.0 | 3,089.5 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 573.8 | 140.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,830.5 | 1,175.5 | 4.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,762.5 | 1,399.5 | 4.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,062.0 | 1,228.5 | 4.12× faster |
| amin | 1,024 elements | 1,466.5 | 355.1 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,670.5 | 1,615.0 | 4.13× faster |
| broadcast shapes | 3 elements | 1,178.8 | 285.4 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 887.9 | 214.9 | 4.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,805.0 | 1,404.5 | 4.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,937.5 | 1,434.5 | 4.14× faster |
| clip | 1,024 elements | 2,416.4 | 583.6 | 4.14× faster |
| positive | 1,024 elements | 826.7 | 199.6 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,725.0 | 4,762.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,077.0 | 1,225.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,812.5 | 1,643.5 | 4.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,433.5 | 3,482.0 | 4.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 895.2 | 215.8 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,195.5 | 2,938.0 | 4.15× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 899.2 | 216.4 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,421.0 | 822.5 | 4.16× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,532.5 | 1,808.5 | 4.17× faster |
| amax | 1,024 elements | 1,461.8 | 350.6 | 4.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,148.0 | 3,153.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,930.5 | 2,859.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.5 | 574.5 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 935.8 | 223.7 | 4.18× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,186.6 | 283.6 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 912.6 | 218.1 | 4.18× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 881.6 | 210.5 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,946.0 | 939.5 | 4.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,348.0 | 1,272.5 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 916.2 | 218.0 | 4.20× faster |
| tan | 1,024 elements | 8,251.2 | 1,961.9 | 4.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,825.5 | 1,381.0 | 4.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 882.5 | 208.6 | 4.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,298.0 | 1,249.5 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,670.5 | 628.5 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,689.0 | 868.0 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 900.5 | 211.7 | 4.25× faster |
| identity | 32 × 32 | 1,914.3 | 450.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,690.0 | 631.5 | 4.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,218.0 | 990.0 | 4.26× faster |
| Output reuse: take | 512 × 3, float64 | 3,516.9 | 824.0 | 4.27× faster |
| determinant | 32 × 32 | 9,986.8 | 2,338.0 | 4.27× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,798.9 | 2,059.2 | 4.27× faster |
| full | 3 elements | 731.2 | 171.1 | 4.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,442.5 | 1,271.0 | 4.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 736.8 | 172.0 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,373.5 | 554.0 | 4.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,387.0 | 1,022.5 | 4.29× faster |
| repeat | 3 elements | 844.5 | 196.8 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,622.0 | 609.5 | 4.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,260.5 | 989.0 | 4.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,185.5 | 971.5 | 4.31× faster |
| broadcast to | 3 elements | 2,115.7 | 491.0 | 4.31× faster |
| full like | 3 elements | 912.8 | 211.8 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,527.5 | 586.0 | 4.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,165.5 | 5,368.5 | 4.32× faster |
| linalg.det | 32 × 32 | 10,008.9 | 2,312.8 | 4.33× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 919.2 | 212.2 | 4.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,570.2 | 1,747.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,556.0 | 6,355.5 | 4.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,408.5 | 1,015.0 | 4.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,226.3 | 282.0 | 4.35× faster |
| Array method: any | 1,024 elements | 1,436.9 | 330.4 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,421.5 | 1,016.5 | 4.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,895.0 | 2,733.0 | 4.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,443.5 | 5,379.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,361.5 | 1,230.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,481.5 | 1,256.5 | 4.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,251.5 | 1,201.5 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,436.0 | 556.5 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,927.0 | 6,377.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,923.0 | 3,176.5 | 4.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,518.0 | 346.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.5 | 601.0 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,313.5 | 525.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,455.5 | 557.0 | 4.41× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 729.1 | 165.3 | 4.41× faster |
| Output reuse: mean | 512 × 3, float64 | 11,599.8 | 2,628.7 | 4.41× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,184.0 | 947.5 | 4.42× faster |
| Output reuse: left shift | 8 × 3, int64 | 731.0 | 165.5 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,525.0 | 570.5 | 4.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 958.2 | 216.4 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,059.0 | 5,205.5 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,583.0 | 357.0 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,090.5 | 3,166.5 | 4.45× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,409.9 | 3,013.3 | 4.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,436.5 | 996.5 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,366.5 | 531.5 | 4.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,016.5 | 5,161.0 | 4.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,818.5 | 3,096.0 | 4.46× faster |
| integer pow | 1,024 elements, int64 | 2,356.5 | 527.9 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,486.5 | 333.0 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,772.0 | 5,324.0 | 4.47× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,639.9 | 1,932.7 | 4.47× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 730.3 | 163.3 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,491.5 | 333.0 | 4.48× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 738.4 | 164.8 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,421.0 | 317.0 | 4.48× faster |
| interp | 1,024 elements | 7,320.5 | 1,631.9 | 4.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,369.0 | 5,206.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,508.0 | 1,226.5 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,333.5 | 519.0 | 4.50× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,907.7 | 2,202.7 | 4.50× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,771.1 | 2,170.1 | 4.50× faster |
| ravel multi index | 1,024 elements | 5,735.0 | 1,273.6 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,560.0 | 568.0 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,959.5 | 1,543.0 | 4.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,194.9 | 486.3 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,473.0 | 1,212.0 | 4.52× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,503.0 | 554.0 | 4.52× faster |
| Output reuse: std | 512 × 3, float64 | 30,225.5 | 6,677.2 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,472.0 | 5,171.0 | 4.54× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,039.0 | 888.9 | 4.54× faster |
| vecdot | 3 elements | 702.5 | 154.3 | 4.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,127.5 | 3,103.0 | 4.55× faster |
| integer power | 1,024 elements, int64 | 2,388.4 | 523.9 | 4.56× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,786.2 | 391.8 | 4.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,631.0 | 576.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,599.5 | 569.5 | 4.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,497.5 | 328.0 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,758.0 | 385.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,546.5 | 557.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,565.5 | 561.0 | 4.57× faster |
| 2D vector addition | existing row, tuple as right operand | 693.6 | 151.6 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,524.0 | 551.0 | 4.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,894.1 | 413.1 | 4.59× faster |
| broadcast to | 1,024 elements | 2,159.1 | 470.3 | 4.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,826.5 | 1,049.5 | 4.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,674.8 | 1,232.8 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,571.5 | 558.0 | 4.61× faster |
| in-place bitwise xor | 1,024 elements | 1,184.5 | 257.0 | 4.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,436.0 | 1,177.0 | 4.62× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,133.4 | 2,622.1 | 4.63× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,590.5 | 559.5 | 4.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,599.0 | 344.5 | 4.64× faster |
| where | 3 elements | 813.5 | 175.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,391.0 | 514.0 | 4.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,208.9 | 689.8 | 4.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,965.5 | 636.3 | 4.66× faster |
| integer operator.power | 1,024 elements, int64 | 2,434.5 | 521.8 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,720.5 | 583.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,448.5 | 524.5 | 4.67× faster |
| round | 1,024 elements | 1,311.0 | 280.7 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,545.5 | 545.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,576.0 | 551.5 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 675.3 | 144.5 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,662.5 | 569.5 | 4.68× faster |
| in-place bitwise or | 1,024 elements | 1,217.5 | 260.0 | 4.68× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,952.5 | 416.7 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,451.0 | 523.0 | 4.69× faster |
| Output reuse: radians | 512 × 3, float64 | 2,394.0 | 508.3 | 4.71× faster |
| Output reuse: var | 512 × 3, float64 | 29,024.0 | 6,158.5 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,348.0 | 498.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,263.5 | 480.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,766.5 | 586.5 | 4.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,941.5 | 1,259.5 | 4.72× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,682.8 | 6,503.6 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,368.5 | 502.0 | 4.72× faster |
| fabs | 1,024 elements | 1,773.3 | 375.8 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,793.5 | 1,226.5 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,716.5 | 574.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,870.5 | 606.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 692.4 | 146.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 698.1 | 147.2 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,787.0 | 587.5 | 4.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,783.0 | 1,219.0 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,245.5 | 262.5 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,333.0 | 491.5 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,413.5 | 508.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 688.6 | 144.9 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,888.0 | 818.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,570.5 | 540.5 | 4.76× faster |
| matmul | 3 elements | 768.3 | 161.5 | 4.76× faster |
| 2D vector addition | existing row, tuple as left operand | 697.9 | 146.7 | 4.76× faster |
| Arguments: std correction | 512 × 3, float64 | 30,469.6 | 6,404.5 | 4.76× faster |
| 3D vector addition | existing row, tuple as right operand | 725.6 | 152.4 | 4.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,428.5 | 510.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,465.0 | 517.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,624.0 | 1,178.5 | 4.77× faster |
| repeat | 1,024 elements | 2,823.0 | 590.5 | 4.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,035.9 | 634.8 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,597.0 | 542.5 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,048.5 | 1,262.5 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,589.5 | 540.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,907.0 | 606.5 | 4.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,417.5 | 295.5 | 4.80× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,753.6 | 6,410.0 | 4.80× faster |
| interp.unordered | 1,024 elements | 61,477.6 | 12,782.4 | 4.81× faster |
| count nonzero | 1,024 elements | 792.9 | 164.7 | 4.81× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,387.5 | 495.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,596.0 | 1,160.0 | 4.82× faster |
| in-place bitwise and | 1,024 elements | 1,230.5 | 255.0 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 689.5 | 142.7 | 4.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,616.5 | 334.5 | 4.83× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,700.8 | 2,214.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,625.0 | 1,369.0 | 4.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 708.6 | 146.1 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,745.0 | 1,184.0 | 4.85× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,636.3 | 749.2 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,692.5 | 554.0 | 4.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,597.0 | 328.5 | 4.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,743.1 | 769.8 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,570.0 | 528.5 | 4.86× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,163.3 | 1,060.3 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,807.5 | 986.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,642.0 | 542.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,934.0 | 1,217.0 | 4.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,375.0 | 895.5 | 4.89× faster |
| unique: return index | 512 elements | 14,632.2 | 2,994.4 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 680.7 | 139.3 | 4.89× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 528.5 | 4.89× faster |
| prod | 1,024 elements | 2,389.7 | 488.7 | 4.89× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,744.5 | 561.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,068.5 | 831.5 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,396.5 | 285.0 | 4.90× faster |
| outer | 3 elements | 1,713.1 | 349.6 | 4.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,607.5 | 328.0 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,420.5 | 493.5 | 4.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,980.0 | 1,218.0 | 4.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,595.5 | 935.5 | 4.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,947.0 | 802.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,656.5 | 539.5 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 730.2 | 148.2 | 4.93× faster |
| deg2rad | 1,024 elements | 1,746.4 | 353.7 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 733.5 | 148.4 | 4.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,003.1 | 202.8 | 4.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,018.0 | 1,014.0 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 7,203.3 | 1,454.5 | 4.95× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,437.0 | 492.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,058.5 | 1,222.5 | 4.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,607.0 | 929.5 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 728.7 | 147.0 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 725.8 | 146.4 | 4.96× faster |
| flatnonzero | 1,024 elements | 3,378.2 | 681.1 | 4.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,183.9 | 3,663.0 | 4.96× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,673.5 | 538.0 | 4.97× faster |
| meshgrid | two 3-element vectors | 10,236.4 | 2,058.8 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,967.5 | 1,198.5 | 4.98× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,732.0 | 548.5 | 4.98× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,295.5 | 1,062.5 | 4.98× faster |
| Arguments: var correction | 512 × 3, float64 | 29,480.5 | 5,904.7 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,438.0 | 288.0 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,450.5 | 290.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,746.0 | 548.0 | 5.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,481.0 | 495.0 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,859.2 | 5,947.4 | 5.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,224.2 | 1,040.3 | 5.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,228.0 | 244.5 | 5.02× faster |
| zeros like: dtype=float | 8 elements | 1,053.3 | 209.5 | 5.03× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,577.5 | 313.5 | 5.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 723.4 | 143.7 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,878.0 | 1,167.5 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 711.3 | 141.1 | 5.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,255.5 | 249.0 | 5.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,171.5 | 827.0 | 5.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,120.0 | 1,213.0 | 5.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,020.5 | 1,193.0 | 5.05× faster |
| array | 1,024 elements | 29,648.0 | 5,873.3 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,065.5 | 1,201.5 | 5.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,026.5 | 995.5 | 5.05× faster |
| std | 1,024 elements | 10,789.4 | 2,135.1 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,989.0 | 1,184.5 | 5.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,673.0 | 330.5 | 5.06× faster |
| array split | 1,024 elements | 5,949.5 | 1,174.7 | 5.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,434.0 | 283.0 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,282.0 | 252.5 | 5.08× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,590.0 | 313.0 | 5.08× faster |
| nonzero | 1,024 elements | 2,921.0 | 574.9 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,568.5 | 505.5 | 5.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,686.3 | 724.6 | 5.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,270.0 | 249.5 | 5.09× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,793.7 | 5,849.2 | 5.09× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,590.0 | 506.5 | 5.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,796.0 | 546.5 | 5.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,645.5 | 321.5 | 5.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,911.2 | 568.5 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,692.5 | 1,111.5 | 5.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,804.0 | 547.5 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,324.0 | 258.5 | 5.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,276.0 | 249.0 | 5.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,616.5 | 510.5 | 5.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,318.0 | 257.0 | 5.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,491.5 | 1,265.5 | 5.13× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,383.0 | 269.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,861.0 | 1,142.0 | 5.13× faster |
| Array method: sum | 3 elements | 537.1 | 104.6 | 5.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,633.5 | 318.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,772.0 | 538.5 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,372.0 | 460.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,613.5 | 506.5 | 5.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,403.5 | 8,014.5 | 5.17× faster |
| searchsorted | 3 elements | 869.5 | 168.2 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,623.5 | 506.5 | 5.18× faster |
| radians | 1,024 elements | 1,757.9 | 339.2 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,716.0 | 524.0 | 5.18× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,742.5 | 529.0 | 5.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,422.5 | 853.0 | 5.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,404.5 | 463.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,025.5 | 1,160.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,678.0 | 1,090.5 | 5.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,302.0 | 1,017.5 | 5.21× faster |
| arctan2 | 1,024 elements | 16,676.1 | 3,198.3 | 5.21× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,508.5 | 480.5 | 5.22× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,008.5 | 193.0 | 5.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.5 | 249.5 | 5.23× faster |
| split | 1,024 elements | 6,415.1 | 1,225.7 | 5.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,343.0 | 256.5 | 5.24× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,236.4 | 808.2 | 5.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,419.5 | 270.5 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,785.0 | 530.5 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,348.0 | 1,018.5 | 5.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,318.5 | 251.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,882.0 | 548.5 | 5.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,505.0 | 476.0 | 5.26× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,655.0 | 504.5 | 5.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,714.0 | 514.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,872.5 | 544.0 | 5.28× faster |
| zeros like: dtype=bool | 8 elements | 1,064.7 | 201.5 | 5.28× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,079.0 | 204.0 | 5.29× faster |
| Array method: mean | 1,024 elements | 2,336.9 | 441.3 | 5.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,612.5 | 869.5 | 5.30× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,302.0 | 245.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,212.5 | 1,167.5 | 5.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,488.5 | 467.5 | 5.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,608.5 | 490.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,846.0 | 1,098.0 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,791.5 | 524.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,787.5 | 523.0 | 5.33× faster |
| split | 3 elements | 5,688.8 | 1,067.3 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,685.0 | 503.0 | 5.34× faster |
| integer operator.matmul | 3 elements, int64 | 754.9 | 141.4 | 5.34× faster |
| sinh | 1,024 elements | 13,874.9 | 2,597.8 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,106.0 | 1,143.0 | 5.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,453.5 | 832.5 | 5.35× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,105.5 | 206.5 | 5.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,698.5 | 504.0 | 5.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,647.5 | 494.0 | 5.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,517.5 | 469.5 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 29,401.8 | 5,474.2 | 5.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,540.0 | 472.0 | 5.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,081.0 | 940.5 | 5.40× faster |
| zeros like: dtype=bool | 512 elements | 1,107.1 | 204.9 | 5.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 185.0 | 5.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,826.6 | 706.9 | 5.41× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,117.0 | 206.0 | 5.42× faster |
| array split | 3 elements | 5,093.8 | 938.6 | 5.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,667.5 | 491.5 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,873.0 | 528.0 | 5.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,762.0 | 507.5 | 5.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,348.0 | 430.9 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,687.0 | 493.0 | 5.45× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,574.3 | 1,571.7 | 5.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,450.5 | 997.5 | 5.46× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,896.5 | 530.0 | 5.47× faster |
| around | 3 elements | 977.3 | 178.8 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,201.0 | 951.5 | 5.47× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,674.0 | 487.5 | 5.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,627.5 | 476.5 | 5.51× faster |
| argsort | 3 elements, non-monotonic | 1,120.9 | 203.1 | 5.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,998.5 | 1,086.0 | 5.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,563.0 | 464.0 | 5.52× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,778.5 | 503.0 | 5.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,341.5 | 242.5 | 5.53× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,024.5 | 185.0 | 5.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,740.0 | 855.0 | 5.54× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,805.5 | 505.0 | 5.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,319.0 | 776.2 | 5.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,803.0 | 7,328.5 | 5.57× faster |
| zeros like: dtype=int | 8 elements | 1,061.5 | 190.2 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,738.5 | 490.5 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,585.0 | 463.0 | 5.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,732.0 | 4,787.0 | 5.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,889.5 | 1,233.5 | 5.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,601.0 | 4,757.5 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,338.0 | 951.5 | 5.61× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,467.5 | 261.5 | 5.61× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,739.0 | 488.0 | 5.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,762.5 | 492.0 | 5.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,487.5 | 797.0 | 5.63× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,651.0 | 470.0 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,708.0 | 479.0 | 5.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,351.5 | 239.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,776.5 | 489.0 | 5.68× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,308.5 | 230.0 | 5.69× faster |
| Output reuse: round | 8 × 3, float64 | 935.5 | 164.1 | 5.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,869.5 | 1,205.0 | 5.70× faster |
| zeros like: dtype=int | 512 elements | 1,275.0 | 223.5 | 5.70× faster |
| in-place bitwise or | 3 elements | 896.5 | 157.0 | 5.71× faster |
| argmax | 3 elements | 880.8 | 153.8 | 5.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,773.5 | 484.0 | 5.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,260.0 | 1,090.0 | 5.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,932.0 | 858.5 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,560.0 | 445.0 | 5.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,846.8 | 493.9 | 5.76× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,428.0 | 420.5 | 5.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,765.7 | 1,689.1 | 5.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,079.8 | 3,645.4 | 5.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,729.5 | 472.0 | 5.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,962.5 | 857.5 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,504.5 | 432.5 | 5.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,763.0 | 477.0 | 5.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,941.8 | 852.0 | 5.80× faster |
| zeros like: dtype=float | 512 elements | 1,305.8 | 224.6 | 5.81× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,417.4 | 243.0 | 5.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,403.6 | 411.4 | 5.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,603.0 | 445.5 | 5.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,485.0 | 424.5 | 5.85× faster |
| argmin | 3 elements | 880.4 | 150.3 | 5.86× faster |
| Arguments: interp period | 8 elements | 9,449.0 | 1,613.0 | 5.86× faster |
| interp.periodic | 3 elements | 8,833.7 | 1,507.3 | 5.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,781.0 | 474.0 | 5.87× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,903.8 | 835.8 | 5.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,500.5 | 425.0 | 5.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,964.5 | 1,179.0 | 5.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,117.0 | 865.5 | 5.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,745.0 | 464.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,447.0 | 413.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,517.5 | 424.0 | 5.94× faster |
| operator.matmul | 3 elements | 764.2 | 128.7 | 5.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,640.0 | 444.5 | 5.94× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,472.0 | 416.0 | 5.94× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,478.0 | 417.0 | 5.94× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,648.0 | 445.5 | 5.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,673.0 | 449.5 | 5.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,683.0 | 450.0 | 5.96× faster |
| in-place right shift | 3 elements | 937.0 | 157.0 | 5.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,663.5 | 445.0 | 5.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,867.0 | 812.5 | 5.99× faster |
| Array method: all | 3 elements | 1,044.9 | 174.3 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,068.0 | 844.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,067.0 | 843.5 | 6.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,440.0 | 406.0 | 6.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,465.0 | 409.0 | 6.03× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,448.5 | 406.0 | 6.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,464.5 | 407.0 | 6.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,734.5 | 450.5 | 6.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,716.0 | 446.0 | 6.09× faster |
| isclose | 1,024 elements | 17,280.1 | 2,835.1 | 6.10× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,626.1 | 429.6 | 6.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,543.5 | 414.5 | 6.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,365.5 | 385.0 | 6.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,525.0 | 410.0 | 6.16× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,875.5 | 463.5 | 6.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,916.0 | 470.0 | 6.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,109.9 | 500.4 | 6.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,508.0 | 403.5 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,295.0 | 851.0 | 6.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,405.0 | 386.0 | 6.23× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,430.5 | 549.8 | 6.24× faster |
| hstack | 3 elements | 1,194.8 | 191.1 | 6.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,707.0 | 432.0 | 6.27× faster |
| inner | 3 elements | 744.7 | 118.4 | 6.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,408.5 | 699.5 | 6.30× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,237.5 | 988.6 | 6.31× faster |
| in-place left shift | 3 elements | 910.0 | 144.0 | 6.32× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,560.0 | 404.0 | 6.34× faster |
| in-place bitwise and | 3 elements | 900.0 | 142.0 | 6.34× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,409.0 | 379.0 | 6.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,552.0 | 401.0 | 6.36× faster |
| in-place bitwise xor | 3 elements | 910.5 | 143.0 | 6.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,757.5 | 1,056.0 | 6.40× faster |
| 2D vector cross product | pre-existing rows | 457.0 | 71.3 | 6.41× faster |
| mod | 1,024 elements | 8,105.1 | 1,260.5 | 6.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,025.0 | 775.0 | 6.48× faster |
| sum | 1,024 elements | 1,556.8 | 239.0 | 6.51× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,262.8 | 347.2 | 6.52× faster |
| ones like | 3 elements | 1,088.3 | 166.7 | 6.53× faster |
| Array method: mean | 3 elements | 1,973.9 | 302.2 | 6.53× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,012.6 | 5,658.6 | 6.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,033.6 | 10,524.9 | 6.56× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,788.1 | 272.1 | 6.57× faster |
| in-place mod | 3 elements | 927.5 | 141.0 | 6.58× faster |
| ptp | 3 elements | 2,011.8 | 305.2 | 6.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,859.0 | 1,343.5 | 6.59× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,678.8 | 404.8 | 6.62× faster |
| round | 3 elements | 893.2 | 134.4 | 6.65× faster |
| tile | 1,024 elements | 2,920.4 | 439.1 | 6.65× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,359.7 | 10,425.7 | 6.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,683.0 | 1,003.0 | 6.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,400.4 | 656.8 | 6.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,811.0 | 1,312.0 | 6.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,129.5 | 1,358.5 | 6.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,106.5 | 1,351.5 | 6.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,858.5 | 1,308.5 | 6.77× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,519.5 | 815.0 | 6.77× faster |
| Output reuse: sum | 8 × 3, float64 | 1,959.5 | 289.0 | 6.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,158.5 | 1,348.0 | 6.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,974.5 | 1,314.0 | 6.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,308.8 | 1,943.1 | 6.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,922.0 | 1,156.0 | 6.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,139.0 | 1,332.5 | 6.86× faster |
| Output reuse: all | 512 × 3, float64 | 8,599.0 | 1,252.3 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,962.5 | 570.0 | 6.95× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,405.0 | 345.5 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,187.5 | 600.5 | 6.97× faster |
| cumsum | 3 elements | 1,316.0 | 188.5 | 6.98× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,906.0 | 416.0 | 6.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,848.5 | 1,123.0 | 6.99× faster |
| zeros like | 1,024 elements | 1,242.8 | 177.5 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,054.0 | 579.0 | 7.00× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,874.0 | 2,550.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,902.0 | 1,692.5 | 7.03× faster |
| linspace | 1,024 elements | 5,319.9 | 755.7 | 7.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,884.0 | 1,118.0 | 7.05× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,470.7 | 207.6 | 7.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,523.5 | 355.0 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,738.3 | 525.4 | 7.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,298.0 | 1,024.0 | 7.13× faster |
| nansum | 1,024 elements, finite/NaN | 7,353.1 | 1,025.6 | 7.17× faster |
| isneginf | 3 elements | 1,258.2 | 175.3 | 7.18× faster |
| remainder | 1,024 elements | 8,435.9 | 1,173.8 | 7.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,818.4 | 948.1 | 7.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,143.0 | 992.0 | 7.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,567.5 | 354.0 | 7.25× faster |
| indices | 2 × 2 | 2,298.0 | 314.7 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,794.1 | 244.5 | 7.34× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,412.6 | 8,618.8 | 7.36× faster |
| Output reuse: prod | 8 × 3, float64 | 1,897.5 | 257.6 | 7.37× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,148.6 | 8,536.2 | 7.40× faster |
| ones | 3 elements | 817.8 | 110.3 | 7.41× faster |
| random.uniform | 3 elements | 1,708.0 | 230.0 | 7.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 359.0 | 7.43× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,052.3 | 2,665.6 | 7.52× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,354.7 | 3,767.6 | 7.53× faster |
| Output reuse: take | 8 × 3, float64 | 1,533.3 | 202.2 | 7.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,485.0 | 326.5 | 7.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,692.7 | 612.9 | 7.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,811.5 | 366.5 | 7.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,017.5 | 393.0 | 7.68× faster |
| dot | 3 elements | 548.4 | 71.2 | 7.70× faster |
| 3D vector dot product | pre-existing rows | 549.4 | 71.2 | 7.72× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,044.6 | 2,597.6 | 7.72× faster |
| Output reuse: amin | 512 × 3, float64 | 18,983.4 | 2,459.7 | 7.72× faster |
| 2D vector dot product | pre-existing rows | 549.0 | 71.1 | 7.72× faster |
| Output reuse: all | 8 × 3, float64 | 2,018.9 | 260.3 | 7.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,168.7 | 279.4 | 7.76× faster |
| Output reuse: amin | 8 × 3, float64 | 2,261.4 | 291.2 | 7.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,441.0 | 312.5 | 7.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,439.0 | 311.5 | 7.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,862.5 | 2,781.0 | 7.86× faster |
| clip | 3 elements | 1,759.4 | 223.6 | 7.87× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,621.0 | 587.2 | 7.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,693.5 | 592.3 | 7.92× faster |
| zeros like | 3 elements | 934.9 | 117.9 | 7.93× faster |
| Output reuse: any | 8 × 3, float64 | 2,002.0 | 252.3 | 7.93× faster |
| Output reuse: amax | 512 × 3, float64 | 18,892.4 | 2,379.2 | 7.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,876.0 | 1,998.5 | 7.94× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,533.5 | 316.5 | 8.00× faster |
| diagflat | 32 elements | 4,242.8 | 529.7 | 8.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,743.0 | 341.0 | 8.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,900.5 | 606.0 | 8.09× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,575.0 | 316.0 | 8.15× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,426.8 | 174.6 | 8.17× faster |
| unique: return index | 8 elements | 4,612.9 | 564.3 | 8.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,609.0 | 319.0 | 8.18× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,776.9 | 217.1 | 8.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,684.0 | 3,975.6 | 8.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,230.5 | 392.5 | 8.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,440.5 | 1,862.5 | 8.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,783.9 | 213.8 | 8.34× faster |
| operator.divmod | 1,024 elements | 10,315.1 | 1,236.1 | 8.34× faster |
| Arguments: unique options | 512 elements | 32,270.7 | 3,866.4 | 8.35× faster |
| mean | 1,024 elements | 2,621.5 | 313.5 | 8.36× faster |
| linspace: dtype=int64 | 8 samples | 5,469.3 | 653.1 | 8.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,267.0 | 3,243.0 | 8.41× faster |
| integer divmod | 1,024 elements, int64 | 10,394.8 | 1,235.8 | 8.41× faster |
| diagflat | 3 elements | 3,691.5 | 433.4 | 8.52× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,254.5 | 147.2 | 8.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,384.0 | 279.5 | 8.53× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,216.3 | 2,368.7 | 8.53× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,642.0 | 305.0 | 8.66× faster |
| prod | 3 elements | 1,315.3 | 151.7 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,407.0 | 277.5 | 8.67× faster |
| any | 3 elements | 1,864.8 | 212.2 | 8.79× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,674.6 | 189.8 | 8.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,600.5 | 3,333.5 | 8.88× faster |
| cumprod | 3 elements | 1,245.2 | 139.8 | 8.91× faster |
| 3D vector squared length | pre-existing rows | 597.9 | 66.8 | 8.95× faster |
| squared length | 3 elements | 598.8 | 66.7 | 8.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,873.5 | 320.0 | 8.98× faster |
| 2D vector squared length | pre-existing rows | 597.3 | 66.4 | 9.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,628.9 | 2,956.0 | 9.01× faster |
| linspace: dtype=float64 | 8 samples | 4,750.2 | 522.5 | 9.09× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,225.3 | 573.8 | 9.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,274.0 | 3,079.5 | 9.18× faster |
| isposinf | 3 elements | 1,597.9 | 173.6 | 9.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,526.0 | 2,303.7 | 9.34× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,804.6 | 192.9 | 9.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,135.1 | 548.1 | 9.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,702.5 | 287.0 | 9.42× faster |
| linspace: dtype=bool | 8 samples | 5,215.0 | 551.3 | 9.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,223.6 | 545.8 | 9.57× faster |
| Output reuse: prod | 512 × 3, float64 | 8,781.9 | 916.2 | 9.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,644.6 | 2,148.2 | 9.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,818.3 | 2,153.1 | 9.67× faster |
| linalg.det | 3 × 3 | 2,556.7 | 263.4 | 9.71× faster |
| determinant | 3 × 3 | 2,575.2 | 264.9 | 9.72× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,789.3 | 180.2 | 9.93× faster |
| linspace: endpoint=False | 8 samples | 3,967.5 | 396.0 | 10.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,233.7 | 912.3 | 10.12× faster |
| any | 1,024 elements | 2,182.6 | 212.6 | 10.27× faster |
| linspace: retstep=True | 8 samples | 4,336.6 | 419.8 | 10.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,338.2 | 607.7 | 10.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,592.7 | 150.6 | 10.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,723.2 | 349.6 | 10.65× faster |
| allclose | 1,024 elements | 19,345.1 | 1,814.0 | 10.66× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,050.0 | 286.0 | 10.66× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,064.6 | 285.7 | 10.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,135.7 | 198.0 | 10.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,775.6 | 346.2 | 10.91× faster |
| amax | 3 elements | 1,228.1 | 111.6 | 11.00× faster |
| unravel index | 1,024 elements | 15,401.3 | 1,388.7 | 11.09× faster |
| amin | 3 elements | 1,235.2 | 111.1 | 11.12× faster |
| sum | 3 elements | 1,255.1 | 112.1 | 11.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,256.6 | 198.9 | 11.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,884.0 | 1,128.0 | 11.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,912.4 | 5,353.5 | 11.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,596.5 | 1,347.5 | 11.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,645.8 | 5,409.5 | 11.58× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,744.8 | 5,395.9 | 11.63× faster |
| random.seed | seed value | 1,378.5 | 118.0 | 11.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,553.1 | 5,494.2 | 11.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,620.0 | 1,320.5 | 11.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,364.5 | 1,128.5 | 11.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,298.3 | 5,410.5 | 11.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,667.1 | 5,437.6 | 11.89× faster |
| tile | 3 elements | 2,359.9 | 197.1 | 11.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,438.4 | 5,366.8 | 12.01× faster |
| mean | 3 elements | 2,221.5 | 184.6 | 12.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,001.0 | 1,073.0 | 12.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,393.5 | 1,101.0 | 12.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,166.2 | 259.9 | 12.18× faster |
| nansum | 3 elements, finite/NaN | 3,566.8 | 292.7 | 12.19× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,539.5 | 2,305.5 | 12.38× faster |
| roll | 1,024 elements | 6,290.5 | 506.5 | 12.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,215.0 | 2,427.0 | 12.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,162.5 | 1,129.5 | 12.54× faster |
| 3D vector length (norm) | pre-existing rows | 1,056.4 | 83.6 | 12.64× faster |
| integer remainder | 1,024 elements, int64 | 8,460.8 | 666.8 | 12.69× faster |
| integer mod | 1,024 elements, int64 | 8,487.4 | 667.3 | 12.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,131.5 | 560.3 | 12.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,345.5 | 1,125.5 | 12.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,447.9 | 656.2 | 12.87× faster |
| unique: axis=0, return counts | 512 × 2 | 195,744.2 | 15,024.7 | 13.03× faster |
| linalg.norm | 3 elements | 1,078.4 | 82.3 | 13.10× faster |
| argwhere | 3 elements | 1,923.1 | 145.3 | 13.24× faster |
| 2D vector length (norm) | pre-existing rows | 1,068.9 | 80.4 | 13.29× faster |
| integer floor divide | 1,024 elements, int64 | 8,301.5 | 618.7 | 13.42× faster |
| operator.floordiv | 1,024 elements | 8,321.3 | 619.4 | 13.43× faster |
| 3D vector squared distance | pre-existing rows | 1,008.1 | 74.9 | 13.46× faster |
| Output reuse: any | 512 × 3, float64 | 7,949.3 | 583.1 | 13.63× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,766.7 | 5,366.4 | 13.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,554.0 | 1,058.0 | 13.76× faster |
| squared distance | 3 elements | 1,022.0 | 74.2 | 13.77× faster |
| unique: axis=0, return index | 512 × 2 | 205,873.8 | 14,853.3 | 13.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,531.0 | 1,047.0 | 13.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,318.4 | 1,167.7 | 13.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,164.5 | 369.5 | 13.98× faster |
| 2D vector squared distance | pre-existing rows | 1,024.5 | 73.0 | 14.03× faster |
| 3D vector distance | pre-existing rows | 1,591.0 | 113.2 | 14.05× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,992.9 | 19,339.7 | 14.06× faster |
| distance | 3 elements | 1,593.7 | 113.2 | 14.08× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,714.6 | 4,576.4 | 14.14× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 65,325.2 | 4,619.4 | 14.14× faster |
| all | 3 elements | 1,755.6 | 122.9 | 14.28× faster |
| 2D vector distance | pre-existing rows | 1,608.4 | 111.9 | 14.37× faster |
| normalize | 3 elements | 1,751.5 | 121.8 | 14.38× faster |
| random.randint | 3 elements | 4,156.8 | 282.2 | 14.73× faster |
| Output reuse: mean | 8 × 3, float64 | 4,301.3 | 292.0 | 14.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,743.9 | 15,311.9 | 14.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,208.5 | 1,017.5 | 14.95× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,528.1 | 169.0 | 14.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,429.5 | 1,031.0 | 14.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,013.9 | 200.9 | 15.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,058.0 | 1,931.0 | 15.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,144.3 | 4,639.3 | 15.12× faster |
| roll | 3 elements | 5,547.4 | 366.6 | 15.13× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,006.5 | 1,912.0 | 15.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,071.5 | 1,576.9 | 15.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,897.0 | 320.5 | 15.28× faster |
| 3D vector normalization | pre-existing rows | 1,872.2 | 121.9 | 15.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,265.0 | 4,572.5 | 15.37× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,072.5 | 895.9 | 15.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,715.5 | 801.0 | 15.87× faster |
| 2D vector normalization | pre-existing rows | 1,902.2 | 118.1 | 16.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,076.0 | 807.5 | 16.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,068.5 | 250.5 | 16.24× faster |
| linspace | 3 elements | 4,094.0 | 251.7 | 16.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,879.5 | 779.5 | 16.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,133.5 | 189.3 | 16.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,653.0 | 739.0 | 17.12× faster |
| Output reuse: var | 8 × 3, float64 | 10,439.1 | 607.8 | 17.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,722.6 | 3,570.6 | 17.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,179.5 | 237.0 | 17.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,714.0 | 773.5 | 17.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,886.5 | 3,546.7 | 17.73× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,634.1 | 3,525.6 | 17.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,776.0 | 3,524.4 | 17.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,795.5 | 772.0 | 17.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,014.2 | 278.4 | 18.01× faster |
| unique | 1,024 elements | 10,397.9 | 573.0 | 18.15× faster |
| nanmax | 3 elements, finite/NaN | 2,509.9 | 138.3 | 18.15× faster |
| nanmin | 3 elements, finite/NaN | 2,460.8 | 135.4 | 18.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,986.5 | 766.0 | 18.26× faster |
| unique: return counts | 8 elements | 9,124.4 | 498.6 | 18.30× faster |
| Output reuse: std | 8 × 3, float64 | 11,194.3 | 595.0 | 18.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 231.0 | 19.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,790.5 | 723.0 | 19.07× faster |
| Arguments: unique equal nan | 8 elements | 8,965.1 | 467.4 | 19.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,192.7 | 787.9 | 19.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,124.8 | 2,907.0 | 20.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,238.0 | 1,156.5 | 20.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,548.5 | 545.5 | 21.17× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,133.5 | 1,167.5 | 21.53× faster |
| Array protocol: contains | 3 int64 elements | 1,465.1 | 66.3 | 22.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,943.9 | 487.6 | 22.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,021.0 | 531.5 | 22.62× faster |
| in-place mod | 1,024 elements | 9,149.0 | 402.5 | 22.73× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,882.2 | 819.2 | 23.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,722.0 | 498.5 | 23.51× faster |
| Arguments: var correction | 8 × 3, float64 | 10,754.8 | 455.3 | 23.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,432.5 | 481.7 | 23.73× faster |
| Arguments: unique options | 8 elements | 18,872.3 | 772.2 | 24.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,220.0 | 498.5 | 24.51× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,711.5 | 422.4 | 25.36× faster |
| Arguments: std correction | 8 × 3, float64 | 11,181.5 | 431.1 | 25.94× faster |
| isclose | 3 elements | 13,533.1 | 514.7 | 26.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,208.1 | 422.6 | 26.52× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,599.0 | 504.5 | 26.96× faster |
| unique | 3 elements | 7,335.0 | 271.1 | 27.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,287.5 | 491.0 | 27.06× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,721.5 | 514.5 | 28.61× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,789.0 | 515.5 | 28.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,192.9 | 2,083.7 | 28.89× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,695.4 | 2,033.3 | 29.36× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,839.7 | 2,013.1 | 29.73× faster |
| std | 3 elements | 9,353.4 | 299.5 | 31.23× faster |
| allclose | 3 elements | 15,507.1 | 353.7 | 43.84× faster |
| unique: axis=0, return index | 8 × 2 | 33,336.9 | 688.1 | 48.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,826.5 | 882.9 | 48.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,315.4 | 933.9 | 54.95× faster |
| unique: axis=0, return counts | 8 × 2 | 39,604.2 | 687.2 | 57.63× faster |
| 3D vector cross product | pre-existing rows | 15,059.7 | 125.4 | 120.09× faster |
| cross | 3 elements | 15,206.6 | 125.9 | 120.78× faster |
| Array protocol: repr | 3 int64 elements | 19,160.8 | 105.7 | 181.28× faster |
| coplanar | 4 points | 19,804.0 | 69.8 | 283.72× faster |
| coplanar | 1,024 points | 1,152,428.0 | 2,326.6 | 495.33× faster |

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
