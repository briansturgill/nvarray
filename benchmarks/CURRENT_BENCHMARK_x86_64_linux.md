# nvarray full benchmark (x86_64, linux)

**2026-12-16 05:26 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.14× faster** · Average nvarray vs NumPy: **5.02× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.1 | 86.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 87.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.8 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 83.2 | 86.7 | 1.04× slower |
| add **NumPy wins** | 1,024 elements | 657.8 | 660.2 | 1.00× slower |
| integer less equal **NumPy wins** | 3 elements, int64 | 399.8 | 400.4 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 47.3 | 47.2 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.2 | 47.1 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,074.1 | 24,921.9 | 1.01× faster |
| divmod | 1,024 elements | 10,220.5 | 10,069.5 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,975.7 | 60,101.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,600.4 | 66,871.9 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,648.2 | 21,370.0 | 1.06× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 132.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,857.2 | 12,850.7 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,728.8 | 2,487.1 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 222.8 | 202.7 | 1.10× faster |
| Array method: tolist | 3 elements | 125.2 | 112.7 | 1.11× faster |
| fmin | 1,024 elements | 756.0 | 679.8 | 1.11× faster |
| fmax | 1,024 elements | 749.5 | 670.5 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 894.5 | 800.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 236.9 | 209.2 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 882.5 | 778.5 | 1.13× faster |
| fmin.different | 1,024 elements | 706.0 | 622.5 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 139.0 | 122.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 119.9 | 1.14× faster |
| floor divide | 1,024 elements | 9,028.9 | 7,896.1 | 1.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,130.6 | 15,845.6 | 1.14× faster |
| Array method: transpose | 3 elements | 238.6 | 208.3 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.9 | 120.3 | 1.15× faster |
| power | 3 elements | 429.6 | 374.3 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 140.2 | 122.1 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 285.9 | 248.6 | 1.15× faster |
| pow | 3 elements | 433.1 | 374.2 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.5 | 151.6 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.8 | 177.5 | 1.17× faster |
| Array method: astype | 1,024 elements | 766.8 | 652.4 | 1.18× faster |
| Arguments: bincount weights | 512 elements | 1,031.9 | 853.6 | 1.21× faster |
| integer maximum | 1,024 elements, int64 | 701.3 | 579.2 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.3 | 88.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,083.5 | 2,488.1 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,076.6 | 864.8 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,585.6 | 1,273.3 | 1.25× faster |
| trunc | 3 elements | 391.1 | 314.0 | 1.25× faster |
| isnan | 1,024 elements | 594.7 | 477.3 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,395.5 | 1,119.1 | 1.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.2 | 326.1 | 1.26× faster |
| integer minimum | 1,024 elements, int64 | 735.8 | 576.3 | 1.28× faster |
| square | 3 elements | 387.9 | 303.5 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,094.1 | 50,786.2 | 1.28× faster |
| floor divide | 3 elements | 402.6 | 314.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,234.4 | 45,392.6 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,254.1 | 970.3 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,614.9 | 9,738.9 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,513.0 | 9,642.3 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,317.1 | 1,013.8 | 1.30× faster |
| square | 1,024 elements | 650.8 | 500.2 | 1.30× faster |
| integer divide | 1,024 elements, int64 | 2,336.3 | 1,793.7 | 1.30× faster |
| logical not | 1,024 elements | 1,110.6 | 845.2 | 1.31× faster |
| Array method: reshape | 3 elements | 207.1 | 157.3 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 934.0 | 708.5 | 1.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 930.5 | 705.5 | 1.32× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,014.0 | 767.0 | 1.32× faster |
| integer true divide | 1,024 elements, int64 | 2,382.8 | 1,794.7 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.4 | 116.9 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 764.9 | 570.9 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.9 | 117.1 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 756.7 | 561.6 | 1.35× faster |
| divide | 1,024 elements | 975.0 | 716.0 | 1.36× faster |
| true divide | 1,024 elements | 974.1 | 715.3 | 1.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,429.8 | 1,782.9 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 774.4 | 567.1 | 1.37× faster |
| sign | 1,024 elements | 1,221.9 | 893.6 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,562.5 | 9,048.2 | 1.39× faster |
| Array method: ravel | 3 elements | 138.5 | 99.7 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 403.0 | 290.0 | 1.39× faster |
| frombuffer.writable | 3 elements | 235.0 | 168.7 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,661.5 | 1,192.5 | 1.39× faster |
| Array method: ravel | 1,024 elements | 139.1 | 99.8 | 1.39× faster |
| sqrt | 1,024 elements | 1,204.2 | 860.7 | 1.40× faster |
| hypot | 1,024 elements | 9,127.2 | 6,519.6 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 976.0 | 697.0 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,497.6 | 1,069.2 | 1.40× faster |
| Output reuse: trunc | 8 × 3, float64 | 399.4 | 284.9 | 1.40× faster |
| Array method: all | 1,024 elements | 1,306.3 | 929.1 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.7 | 1,045.7 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,260.5 | 895.5 | 1.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,860.0 | 3,440.0 | 1.41× faster |
| Output reuse: isnan | 512 × 3, float64 | 646.8 | 450.4 | 1.44× faster |
| isfinite | 1,024 elements | 628.6 | 437.6 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,103.5 | 766.5 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 244.9 | 169.6 | 1.44× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,240.1 | 3,607.2 | 1.45× faster |
| float64 | scalar 1,024 | 133.8 | 91.9 | 1.46× faster |
| integer pow | 3 elements, int64 | 538.1 | 368.2 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 720.6 | 491.5 | 1.47× faster |
| Output reuse: abs | 512 × 3, float64 | 776.9 | 529.4 | 1.47× faster |
| zeros | 1,024 elements | 285.0 | 194.1 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 673.9 | 458.8 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,398.0 | 950.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,054.0 | 3,433.5 | 1.47× faster |
| float64 | scalar 3 | 134.5 | 91.0 | 1.48× faster |
| floor | 1,024 elements | 630.7 | 426.1 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 544.5 | 367.4 | 1.48× faster |
| ceil | 1,024 elements | 640.1 | 426.6 | 1.50× faster |
| iterable | 1,024 elements | 125.3 | 83.3 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 542.8 | 360.4 | 1.51× faster |
| sqrt out | 512 elements | 792.1 | 525.6 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,034.5 | 684.1 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,173.0 | 2,096.6 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 849.7 | 559.8 | 1.52× faster |
| integer operator.add | 1,024 elements, int64 | 742.8 | 489.2 | 1.52× faster |
| iterable | 3 elements | 128.6 | 84.4 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 823.8 | 540.2 | 1.52× faster |
| zeros | 3 elements | 170.0 | 110.7 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 558.3 | 363.5 | 1.54× faster |
| integer equal | 3 elements, int64 | 398.2 | 258.8 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,835.0 | 1,189.5 | 1.54× faster |
| Output reuse: isinf | 512 × 3, float64 | 672.9 | 433.6 | 1.55× faster |
| multiply | 1,024 elements | 745.8 | 479.8 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.9 | 299.7 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.6 | 299.5 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,048.5 | 670.6 | 1.56× faster |
| empty | 3 elements | 167.8 | 107.1 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,157.5 | 3,284.5 | 1.57× faster |
| nvarray | 3 elements | 170.1 | 107.8 | 1.58× faster |
| in-place floor divide | 1,024 elements | 2,003.5 | 1,267.5 | 1.58× faster |
| normalize | 1,024 elements | 2,706.7 | 1,711.7 | 1.58× faster |
| flip | 1,024 elements | 409.0 | 258.3 | 1.58× faster |
| flip | 3 elements | 410.2 | 258.8 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 557.4 | 350.9 | 1.59× faster |
| where(condition): 1d | 8 elements | 372.6 | 234.1 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.3 | 244.7 | 1.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,483.0 | 3,415.5 | 1.61× faster |
| repeat | 1,024 elements | 2,852.9 | 1,761.3 | 1.62× faster |
| integer negative | 1,024 elements, int64 | 536.3 | 330.4 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,270.5 | 780.5 | 1.63× faster |
| concatenate | 1,024 elements | 999.4 | 613.6 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,324.0 | 3,263.5 | 1.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 765.0 | 468.1 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,658.5 | 3,457.0 | 1.64× faster |
| equal | 1,024 elements | 567.3 | 344.8 | 1.65× faster |
| log | 1,024 elements | 6,091.8 | 3,696.6 | 1.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 819.5 | 494.9 | 1.66× faster |
| less equal | 1,024 elements | 572.3 | 344.4 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 686.7 | 412.5 | 1.66× faster |
| indices | 32 × 32 | 3,460.2 | 2,077.2 | 1.67× faster |
| isinf | 1,024 elements | 614.6 | 367.8 | 1.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,143.6 | 1,281.2 | 1.67× faster |
| fmin | 3 elements | 446.8 | 265.4 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,817.5 | 5,237.6 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,214.5 | 10,217.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 513.9 | 304.8 | 1.69× faster |
| Output reuse: isfinite | 512 × 3, float64 | 732.5 | 432.7 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,785.4 | 1,643.0 | 1.70× faster |
| ndim | 3 elements | 181.6 | 107.1 | 1.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,532.0 | 3,250.0 | 1.70× faster |
| array | 3 elements | 319.5 | 187.2 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 754.6 | 441.3 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 510.6 | 297.6 | 1.72× faster |
| subtract | 1,024 elements | 815.7 | 475.2 | 1.72× faster |
| empty | 1,024 elements | 212.5 | 123.5 | 1.72× faster |
| integer add | 1,024 elements, int64 | 687.2 | 398.7 | 1.72× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,210.0 | 701.9 | 1.72× faster |
| take | 1,024 elements | 2,269.6 | 1,316.5 | 1.72× faster |
| rint | 1,024 elements | 655.3 | 379.2 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,729.2 | 2,157.6 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,996.5 | 2,887.0 | 1.73× faster |
| exp | 1,024 elements | 6,011.8 | 3,468.5 | 1.73× faster |
| in-place power | 1,024 elements | 827.0 | 477.0 | 1.73× faster |
| integer operator.negative | 1,024 elements, int64 | 559.7 | 322.7 | 1.73× faster |
| add | 3 elements | 382.2 | 219.8 | 1.74× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,248.0 | 717.0 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 949.5 | 545.5 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,477.0 | 847.5 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,126.0 | 12,102.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,674.5 | 957.5 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 436.7 | 249.4 | 1.75× faster |
| empty like | 3 elements | 281.8 | 160.8 | 1.75× faster |
| bincount | 3 elements | 355.9 | 202.9 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 962.0 | 545.5 | 1.76× faster |
| fmax | 3 elements | 446.7 | 253.2 | 1.76× faster |
| multiply | 3 elements | 381.7 | 216.2 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,503.0 | 11,613.0 | 1.77× faster |
| trunc | 1,024 elements | 666.1 | 377.1 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,709.5 | 4,897.8 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,096.5 | 616.4 | 1.78× faster |
| size | 1,024 elements | 219.1 | 123.1 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,974.5 | 9,533.0 | 1.78× faster |
| ndim | 1,024 elements | 190.8 | 107.0 | 1.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,230.5 | 690.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.8 | 245.3 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,812.0 | 11,639.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,667.5 | 932.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,679.0 | 936.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,738.0 | 4,869.5 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,499.6 | 2,507.5 | 1.79× faster |
| greater | 1,024 elements | 566.8 | 315.6 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 2,550.1 | 1,419.8 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,065.0 | 2,259.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,420.0 | 1,900.5 | 1.80× faster |
| Output reuse: invert | 512 × 3, int64 | 732.8 | 407.2 | 1.80× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,183.0 | 1,213.0 | 1.80× faster |
| size | 3 elements | 221.2 | 122.8 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,298.0 | 720.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,493.5 | 827.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,463.5 | 11,313.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 444.5 | 245.6 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,572.0 | 11,358.0 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 607.5 | 334.8 | 1.81× faster |
| fromiter | 3 elements | 531.5 | 292.8 | 1.82× faster |
| Array method: min | 1,024 elements | 763.5 | 420.4 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,004.0 | 11,553.0 | 1.82× faster |
| random.rand | 1,024 elements | 6,136.1 | 3,374.8 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,098.5 | 2,803.5 | 1.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 932.9 | 512.2 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,835.0 | 2,105.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,730.0 | 948.0 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,907.4 | 1,044.6 | 1.83× faster |
| greater equal | 1,024 elements | 572.7 | 313.6 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,433.0 | 784.5 | 1.83× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,033.5 | 565.6 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,763.8 | 14,633.3 | 1.83× faster |
| Output reuse: add | 512 × 3, float64 | 1,044.3 | 570.4 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,998.5 | 11,468.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,047.0 | 12,038.5 | 1.83× faster |
| var | 1,024 elements | 10,812.7 | 5,904.1 | 1.83× faster |
| not equal | 1,024 elements | 579.0 | 315.7 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,912.0 | 4,847.0 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 519.3 | 282.4 | 1.84× faster |
| Array method: copy | 3 elements | 242.6 | 131.9 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,561.5 | 848.5 | 1.84× faster |
| subtract | 3 elements | 380.3 | 206.1 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,454.0 | 785.5 | 1.85× faster |
| signbit | 1,024 elements | 557.0 | 300.6 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.8 | 208.7 | 1.85× faster |
| Array method: flatten | 3 elements | 247.1 | 133.3 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,073.5 | 578.0 | 1.86× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,071.4 | 576.8 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,332.5 | 1,791.5 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,433.5 | 9,345.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 19,843.0 | 10,629.5 | 1.87× faster |
| fmin.different | 3 elements | 406.4 | 217.5 | 1.87× faster |
| where | 1,024 elements | 1,712.3 | 913.1 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,523.0 | 812.0 | 1.88× faster |
| negative | 1,024 elements | 570.4 | 303.6 | 1.88× faster |
| Output reuse: arctan | 8 × 3, float64 | 521.6 | 277.6 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,326.5 | 704.5 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,532.0 | 10,899.5 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,425.3 | 13,481.9 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,093.5 | 11,159.5 | 1.89× faster |
| var | 3 elements | 9,024.7 | 4,774.2 | 1.89× faster |
| Arguments: fromiter count | 8 Python integers | 689.3 | 364.5 | 1.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,443.5 | 13,452.4 | 1.89× faster |
| less | 1,024 elements | 604.5 | 318.9 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.5 | 782.0 | 1.90× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,242.8 | 1,181.5 | 1.90× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,263.0 | 1,192.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,483.0 | 781.0 | 1.90× faster |
| fabs | 3 elements | 376.2 | 198.1 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,934.6 | 13,653.5 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,326.0 | 1,747.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,505.0 | 790.5 | 1.90× faster |
| arcsinh | 3 elements | 417.3 | 219.1 | 1.90× faster |
| integer not equal | 3 elements, int64 | 411.3 | 215.8 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,348.0 | 11,197.5 | 1.91× faster |
| sinh | 3 elements | 411.7 | 215.9 | 1.91× faster |
| Array method: max | 1,024 elements | 760.9 | 398.7 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 19,857.5 | 10,403.0 | 1.91× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,352.0 | 708.0 | 1.91× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,008.5 | 525.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,604.5 | 835.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,466.5 | 2,322.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 663.5 | 343.9 | 1.93× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 414.5 | 214.0 | 1.94× faster |
| logical xor | 3 elements | 382.3 | 197.2 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,858.5 | 1,988.0 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,289.5 | 2,209.0 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,535.5 | 790.5 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,532.0 | 786.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,127.0 | 10,824.0 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,915.0 | 2,005.5 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,271.5 | 1,163.0 | 1.95× faster |
| copysign | 3 elements | 411.1 | 210.4 | 1.95× faster |
| nvarray | 1,024 elements | 336.9 | 172.2 | 1.96× faster |
| searchsorted | 1,024 elements | 13,623.6 | 6,963.1 | 1.96× faster |
| Output reuse: log1p | 8 × 3, float64 | 575.8 | 294.1 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 985.0 | 502.6 | 1.96× faster |
| Output reuse: arcsin | 8 × 3, float64 | 542.1 | 276.6 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 731.7 | 372.6 | 1.96× faster |
| Output reuse: log2 | 8 × 3, float64 | 551.1 | 280.1 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,131.0 | 1,590.0 | 1.97× faster |
| column stack | 1,024 elements | 2,610.8 | 1,325.2 | 1.97× faster |
| radians | 3 elements | 339.5 | 172.3 | 1.97× faster |
| empty like | 1,024 elements | 312.5 | 158.4 | 1.97× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 502.5 | 254.7 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,202.5 | 609.5 | 1.97× faster |
| interp.periodic | 1,024 elements | 38,397.8 | 19,456.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,667.0 | 4,390.5 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 425.0 | 215.0 | 1.98× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 791.7 | 400.3 | 1.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,847.0 | 1,438.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,705.0 | 2,375.5 | 1.98× faster |
| 3D vector addition | pre-existing rows | 410.5 | 207.1 | 1.98× faster |
| 2D vector addition | pre-existing rows | 408.6 | 206.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 290.5 | 146.3 | 1.99× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 431.0 | 217.0 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,784.0 | 3,414.5 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,814.0 | 3,428.5 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 526.3 | 264.5 | 1.99× faster |
| deg2rad | 3 elements | 338.6 | 170.0 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,152.5 | 578.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.6 | 206.3 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,092.0 | 2,048.0 | 2.00× faster |
| expm1 | 3 elements | 393.2 | 196.4 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,591.0 | 4,285.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,162.0 | 1,576.5 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 412.9 | 205.6 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 770.1 | 382.7 | 2.01× faster |
| log10 | 3 elements | 398.6 | 198.0 | 2.01× faster |
| operator.divmod | 3 elements | 960.1 | 476.7 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,476.0 | 1,724.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,587.0 | 1,778.5 | 2.02× faster |
| Array method: copy | 1,024 elements | 406.6 | 201.3 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,098.5 | 2,028.5 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 736.2 | 364.1 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,972.5 | 1,469.5 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 708.0 | 350.0 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,569.5 | 775.5 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,599.0 | 789.5 | 2.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,141.0 | 563.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,310.0 | 1,632.5 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,576.0 | 776.5 | 2.03× faster |
| arctan2 | 3 elements | 414.8 | 204.3 | 2.03× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,058.0 | 521.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,941.5 | 3,417.5 | 2.03× faster |
| abs | 1,024 elements | 608.6 | 299.2 | 2.03× faster |
| logical or | 3 elements | 390.4 | 191.8 | 2.04× faster |
| log1p | 3 elements | 397.6 | 195.1 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 408.5 | 200.0 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 405.3 | 198.4 | 2.04× faster |
| Output reuse: expm1 | 8 × 3, float64 | 564.0 | 276.0 | 2.04× faster |
| true divide | 3 elements | 369.1 | 180.6 | 2.04× faster |
| divide | 3 elements | 369.9 | 180.8 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,712.0 | 2,302.5 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 714.5 | 349.0 | 2.05× faster |
| sin out | 8 elements | 444.1 | 216.9 | 2.05× faster |
| frombuffer | 1,024 elements | 247.2 | 120.5 | 2.05× faster |
| integer greater equal | 1,024 elements, int64 | 686.5 | 334.1 | 2.05× faster |
| Array method: flatten | 1,024 elements | 413.5 | 201.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,633.0 | 2,252.0 | 2.06× faster |
| rad2deg | 3 elements | 339.8 | 165.1 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,639.0 | 2,733.0 | 2.06× faster |
| rint | 3 elements | 383.6 | 185.8 | 2.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.4 | 697.5 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,979.0 | 1,441.0 | 2.07× faster |
| cumprod | 1,024 elements | 5,250.4 | 2,537.9 | 2.07× faster |
| integer mod | 3 elements, int64 | 395.2 | 190.9 | 2.07× faster |
| log2 | 3 elements | 396.1 | 191.3 | 2.07× faster |
| Array method: astype | 3 elements | 309.4 | 149.3 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,566.5 | 2,201.5 | 2.07× faster |
| integer multiply | 3 elements, int64 | 375.6 | 180.7 | 2.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,046.0 | 984.0 | 2.08× faster |
| arctan | 3 elements | 395.7 | 190.2 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,234.5 | 1,553.5 | 2.08× faster |
| integer remainder | 3 elements, int64 | 397.6 | 190.9 | 2.08× faster |
| Output reuse: radians | 8 × 3, float64 | 416.1 | 199.7 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.0 | 166.9 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,335.5 | 639.5 | 2.09× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 415.0 | 198.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,151.0 | 1,505.5 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 729.5 | 348.5 | 2.09× faster |
| Output reuse: greater | 512 × 3, float64 | 838.5 | 400.4 | 2.09× faster |
| arcsin | 3 elements | 390.5 | 186.4 | 2.09× faster |
| Output reuse: divide | 8 × 3, float64 | 642.8 | 306.6 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 696.1 | 332.0 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 842.9 | 401.5 | 2.10× faster |
| frombuffer | 3 elements | 249.1 | 118.6 | 2.10× faster |
| Arguments: interp period | 512 elements | 16,528.7 | 7,869.3 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,598.5 | 761.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,343.5 | 1,588.0 | 2.11× faster |
| log | 3 elements | 395.1 | 187.5 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,488.5 | 1,654.5 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,279.0 | 1,554.5 | 2.11× faster |
| absolute | 1,024 elements | 630.9 | 298.8 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,201.0 | 568.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,769.0 | 834.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,651.0 | 1,720.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,224.0 | 575.5 | 2.13× faster |
| integer add | 3 elements, int64 | 394.8 | 185.6 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,710.0 | 1,743.5 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,413.6 | 663.5 | 2.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 411.5 | 193.0 | 2.13× faster |
| copy | 3 elements | 431.0 | 202.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,875.0 | 1,808.5 | 2.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 603.8 | 281.4 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 16,979.0 | 7,908.0 | 2.15× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,726.7 | 5,455.6 | 2.15× faster |
| degrees | 3 elements | 347.2 | 161.3 | 2.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,104.0 | 1,442.0 | 2.15× faster |
| pow | 1,024 elements | 16,744.7 | 7,776.3 | 2.15× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 423.5 | 196.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 853.5 | 396.0 | 2.16× faster |
| power | 1,024 elements | 16,744.5 | 7,765.8 | 2.16× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,437.9 | 1,130.5 | 2.16× faster |
| exp | 3 elements | 398.3 | 184.4 | 2.16× faster |
| where(condition): 1d | 512 elements | 1,446.9 | 669.6 | 2.16× faster |
| signbit | 3 elements | 379.2 | 175.2 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,725.5 | 2,181.5 | 2.17× faster |
| Arguments: take clip | 512 × 3, float64 | 2,470.3 | 1,139.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 873.0 | 402.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,793.0 | 2,208.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,432.5 | 659.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 856.5 | 393.5 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 712.8 | 327.3 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,142.5 | 23,017.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,021.0 | 7,812.5 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.5 | 556.5 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 712.6 | 326.7 | 2.18× faster |
| Output reuse: add | 8 × 3, float64 | 654.4 | 300.0 | 2.18× faster |
| integer subtract | 3 elements, int64 | 374.4 | 171.4 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,026.5 | 1,385.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,308.5 | 1,513.5 | 2.19× faster |
| right shift | 3 elements | 379.8 | 173.7 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,233.0 | 563.5 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.0 | 583.5 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 557.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 397.9 | 181.5 | 2.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 718.4 | 327.4 | 2.19× faster |
| argmax | 1,024 elements | 1,130.5 | 514.8 | 2.20× faster |
| left shift | 3 elements | 380.8 | 173.4 | 2.20× faster |
| integer operator.greater equal | 1,024 elements, int64 | 716.3 | 326.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,005.8 | 7,732.7 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,412.0 | 2,459.8 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 829.5 | 377.0 | 2.20× faster |
| concatenate | 3 elements | 582.2 | 264.6 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.5 | 571.0 | 2.20× faster |
| Output reuse: subtract | 8 × 3, float64 | 647.0 | 293.8 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,043.0 | 3,652.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,170.5 | 8,248.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,029.0 | 7,729.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,391.0 | 1,539.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,277.0 | 579.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,749.5 | 1,698.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,056.0 | 1,383.5 | 2.21× faster |
| Output reuse: multiply | 8 × 3, float64 | 645.8 | 292.2 | 2.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,443.5 | 5,627.8 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,376.5 | 1,526.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,632.5 | 2,094.0 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 4,057.6 | 1,832.8 | 2.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,079.7 | 2,294.1 | 2.21× faster |
| random.uniform | 1,024 elements | 7,824.7 | 3,527.4 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,438.5 | 1,550.0 | 2.22× faster |
| isfinite | 3 elements | 392.0 | 176.7 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,216.0 | 1,898.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,374.0 | 8,271.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,730.5 | 2,128.5 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,307.5 | 588.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 669.5 | 300.5 | 2.23× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 658.5 | 295.5 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,999.5 | 1,345.5 | 2.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,606.5 | 720.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,224.0 | 1,889.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,458.0 | 22,543.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,457.0 | 8,244.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,633.0 | 8,306.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,293.0 | 1,465.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,655.0 | 2,070.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 833.0 | 370.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 873.5 | 387.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,288.5 | 1,458.5 | 2.25× faster |
| isinf | 3 elements | 392.7 | 174.1 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,100.0 | 11,127.0 | 2.26× faster |
| isnan | 3 elements | 397.6 | 176.2 | 2.26× faster |
| hypot | 3 elements | 396.2 | 175.2 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,464.5 | 10,790.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,830.0 | 806.5 | 2.27× faster |
| ceil | 3 elements | 346.2 | 152.5 | 2.27× faster |
| floor | 3 elements | 346.9 | 152.6 | 2.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,141.5 | 1,381.9 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,499.5 | 7,251.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,685.0 | 7,769.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,884.5 | 7,855.5 | 2.28× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,347.0 | 590.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,376.0 | 602.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,890.0 | 1,701.5 | 2.29× faster |
| copysign | 1,024 elements | 1,278.5 | 557.9 | 2.29× faster |
| integer divmod | 3 elements, int64 | 1,217.7 | 531.3 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,894.5 | 826.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 563.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 858.0 | 374.0 | 2.29× faster |
| bitwise xor | 3 elements | 377.1 | 164.3 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,209.0 | 526.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,508.0 | 11,094.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 878.0 | 381.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 881.5 | 382.5 | 2.30× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 571.8 | 248.1 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,822.5 | 2,091.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,993.5 | 7,793.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,522.0 | 1,955.5 | 2.31× faster |
| in-place right shift | 1,024 elements | 1,278.5 | 552.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,373.0 | 1,456.0 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 661.5 | 285.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,045.0 | 2,175.0 | 2.32× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,335.5 | 575.5 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,569.5 | 1,967.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,054.5 | 2,175.5 | 2.32× faster |
| invert | 1,024 elements | 617.8 | 265.8 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 856.3 | 368.3 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,483.5 | 10,523.5 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.0 | 554.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 535.5 | 2.33× faster |
| Output reuse: less | 512 × 3, float64 | 838.4 | 360.3 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.5 | 564.0 | 2.33× faster |
| bitwise invert | 1,024 elements | 615.8 | 264.6 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 657.5 | 282.5 | 2.33× faster |
| Output reuse: less equal | 512 × 3, float64 | 831.2 | 356.9 | 2.33× faster |
| transpose | 16 × 64 | 362.3 | 155.5 | 2.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,038.8 | 874.9 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,832.5 | 10,654.0 | 2.33× faster |
| unique: return counts | 512 elements | 12,507.1 | 5,365.5 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,384.0 | 1,880.5 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 421.5 | 180.8 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,274.0 | 546.0 | 2.33× faster |
| Output reuse: not equal | 512 × 3, float64 | 837.5 | 358.6 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.0 | 547.0 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 569.0 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 664.0 | 284.0 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,266.5 | 541.5 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,767.5 | 7,163.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,927.0 | 8,083.0 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 752.0 | 321.0 | 2.34× faster |
| Output reuse: equal | 512 × 3, float64 | 838.8 | 357.7 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,503.9 | 11,291.7 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.5 | 560.5 | 2.35× faster |
| all | 1,024 elements | 2,065.6 | 877.4 | 2.35× faster |
| bitwise not | 1,024 elements | 619.6 | 263.1 | 2.35× faster |
| integer power | 3 elements, int64 | 386.0 | 163.9 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,285.0 | 545.5 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,230.0 | 1,370.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,907.5 | 1,232.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,390.5 | 1,436.5 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,271.5 | 538.5 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.5 | 564.0 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,194.7 | 926.3 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,108.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 862.0 | 363.5 | 2.37× faster |
| atleast 1d | 1,024 elements | 245.0 | 103.3 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 679.0 | 285.5 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,363.5 | 573.0 | 2.38× faster |
| atleast 1d | 3 elements | 245.4 | 103.0 | 2.38× faster |
| divmod | 3 elements | 919.8 | 386.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,944.5 | 7,949.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,946.5 | 816.5 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.5 | 538.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,133.5 | 3,406.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,099.5 | 10,489.5 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,376.5 | 5,172.0 | 2.39× faster |
| sqrt out | 8 elements | 385.1 | 160.9 | 2.39× faster |
| bitwise and | 3 elements | 391.6 | 163.6 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,821.0 | 1,178.5 | 2.39× faster |
| isscalar | 1,024 elements | 678.2 | 283.1 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 412.2 | 172.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,444.5 | 602.5 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,836.0 | 2,016.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,421.0 | 7,675.5 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,889.0 | 7,445.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 742.5 | 309.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,352.0 | 562.5 | 2.40× faster |
| bitwise xor | 1,024 elements | 706.0 | 293.4 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,901.0 | 1,205.0 | 2.41× faster |
| shape | 3 elements | 202.9 | 84.2 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,223.0 | 507.5 | 2.41× faster |
| arccos | 3 elements | 346.4 | 143.6 | 2.41× faster |
| shape | 1,024 elements | 204.1 | 84.5 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,848.5 | 2,006.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,910.5 | 3,271.5 | 2.42× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 724.7 | 299.2 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,225.0 | 1,331.0 | 2.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 415.6 | 171.5 | 2.42× faster |
| atleast 2d | 1,024 elements | 468.3 | 193.2 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 495.0 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.5 | 543.0 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 403.0 | 166.2 | 2.42× faster |
| integer operator.equal | 1,024 elements, int64 | 646.1 | 266.4 | 2.43× faster |
| logical and | 3 elements | 391.2 | 161.2 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,803.5 | 743.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,799.5 | 1,565.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,125.5 | 1,699.0 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 698.5 | 287.0 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,404.3 | 987.8 | 2.43× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,115.0 | 457.8 | 2.44× faster |
| atleast 2d | 3 elements | 469.1 | 192.5 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,237.5 | 507.5 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,807.5 | 3,201.5 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,668.5 | 9,703.0 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,334.5 | 547.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,231.5 | 504.5 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.5 | 540.0 | 2.44× faster |
| Output reuse: vecdot | 8 × 3, float64 | 921.0 | 377.2 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,689.0 | 7,647.5 | 2.44× faster |
| vstack | 1,024 elements | 2,343.0 | 958.3 | 2.44× faster |
| integer abs | 1,024 elements, int64 | 645.8 | 264.1 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,859.0 | 3,206.5 | 2.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,341.0 | 547.0 | 2.45× faster |
| integer operator.subtract | 3 elements, int64 | 404.7 | 164.9 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,205.5 | 1,712.5 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 403.4 | 164.1 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 751.0 | 305.5 | 2.46× faster |
| isscalar | 3 elements | 680.8 | 276.9 | 2.46× faster |
| transpose | 1 × 3 | 365.1 | 148.4 | 2.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 730.8 | 296.9 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,287.5 | 9,863.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,381.5 | 1,373.0 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,306.5 | 530.0 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,389.5 | 563.0 | 2.47× faster |
| operator.right shift | 3 elements | 403.8 | 163.6 | 2.47× faster |
| sin | 3 elements | 361.3 | 146.3 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,824.7 | 738.8 | 2.47× faster |
| integer absolute | 1,024 elements, int64 | 651.4 | 263.7 | 2.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,265.0 | 2,131.0 | 2.47× faster |
| bitwise or | 3 elements | 403.9 | 163.4 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,793.5 | 9,609.0 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,156.5 | 1,677.5 | 2.48× faster |
| squared distance | 1,024 elements | 1,635.8 | 659.8 | 2.48× faster |
| cos | 3 elements | 370.7 | 149.3 | 2.48× faster |
| unravel index | 3 elements | 798.2 | 321.3 | 2.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,072.5 | 8,463.5 | 2.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,999.5 | 6,827.5 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,002.5 | 9,236.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,426.0 | 9,788.0 | 2.50× faster |
| result type | 1,024 elements | 184.0 | 73.7 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,955.0 | 1,983.5 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,019.5 | 1,208.0 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 427.2 | 170.9 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,299.5 | 519.0 | 2.50× faster |
| nonzero | 3 elements | 522.9 | 208.7 | 2.51× faster |
| integer greater equal | 3 elements, int64 | 384.3 | 153.3 | 2.51× faster |
| integer less | 3 elements, int64 | 640.0 | 255.3 | 2.51× faster |
| integer operator.not equal | 1,024 elements, int64 | 665.1 | 265.3 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,990.0 | 6,776.0 | 2.51× faster |
| result type | 3 elements | 184.3 | 73.5 | 2.51× faster |
| integer positive | 3 elements, int64 | 339.6 | 135.4 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,972.0 | 1,583.5 | 2.51× faster |
| integer negative | 3 elements, int64 | 344.6 | 137.3 | 2.51× faster |
| not equal | 3 elements | 393.2 | 156.6 | 2.51× faster |
| interp.unordered | 3 elements | 779.5 | 310.4 | 2.51× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,778.0 | 708.0 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 380.3 | 151.4 | 2.51× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 819.9 | 326.4 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,016.5 | 1,997.0 | 2.51× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,450.5 | 577.2 | 2.51× faster |
| count nonzero | 3 elements | 271.4 | 107.7 | 2.52× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,377.0 | 546.0 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,924.0 | 1,158.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,215.5 | 9,194.0 | 2.53× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.5 | 458.0 | 2.53× faster |
| integer maximum | 3 elements, int64 | 383.8 | 151.9 | 2.53× faster |
| log1p | 1,024 elements | 8,374.9 | 3,313.8 | 2.53× faster |
| Output reuse: rint | 8 × 3, float64 | 393.0 | 155.5 | 2.53× faster |
| bitwise or | 1,024 elements | 736.3 | 291.3 | 2.53× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.0 | 451.5 | 2.53× faster |
| copy | 1,024 elements | 681.5 | 269.4 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,457.5 | 576.0 | 2.53× faster |
| diagonal | 32 × 32 | 615.0 | 243.0 | 2.53× faster |
| Output reuse: sign | 8 × 3, float64 | 422.3 | 166.8 | 2.53× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,039.9 | 1,595.4 | 2.53× faster |
| logical not | 3 elements | 351.0 | 138.6 | 2.53× faster |
| tan | 3 elements | 374.9 | 148.0 | 2.53× faster |
| arcsin | 1,024 elements | 6,224.7 | 2,453.5 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,988.0 | 1,177.5 | 2.54× faster |
| operator.xor | 1,024 elements | 719.4 | 283.4 | 2.54× faster |
| operator.floordiv | 3 elements | 439.5 | 173.1 | 2.54× faster |
| operator.left shift | 3 elements | 409.0 | 161.0 | 2.54× faster |
| diagonal | 1 × 3 | 617.1 | 242.9 | 2.54× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,344.0 | 529.0 | 2.54× faster |
| Output reuse: floor | 8 × 3, float64 | 396.1 | 155.9 | 2.54× faster |
| logical and | 1,024 elements | 1,643.4 | 646.8 | 2.54× faster |
| minimum | 1,024 elements | 711.3 | 279.9 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,952.0 | 9,025.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,932.5 | 1,543.0 | 2.55× faster |
| arctan | 1,024 elements | 6,336.8 | 2,485.1 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,736.5 | 2,249.5 | 2.55× faster |
| integer minimum | 3 elements, int64 | 389.9 | 152.8 | 2.55× faster |
| operator.xor | 3 elements | 406.9 | 159.2 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 648.2 | 253.6 | 2.56× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 950.2 | 371.7 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,938.0 | 1,149.0 | 2.56× faster |
| less equal | 3 elements | 394.5 | 154.2 | 2.56× faster |
| integer greater | 3 elements, int64 | 392.9 | 153.5 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,282.5 | 501.0 | 2.56× faster |
| sign | 3 elements | 350.8 | 137.0 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 387.5 | 151.3 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 660.5 | 257.6 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,924.0 | 749.0 | 2.57× faster |
| squeeze | 1 × 3 | 283.7 | 110.4 | 2.57× faster |
| Output reuse: ceil | 8 × 3, float64 | 403.1 | 156.8 | 2.57× faster |
| bitwise and | 1,024 elements | 721.9 | 280.8 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,375.0 | 1,700.5 | 2.57× faster |
| equal | 3 elements | 396.0 | 153.9 | 2.57× faster |
| interp | 3 elements | 782.7 | 304.1 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,976.5 | 1,544.5 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,015.0 | 1,171.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 698.0 | 270.5 | 2.58× faster |
| integer abs | 3 elements, int64 | 340.0 | 131.6 | 2.58× faster |
| greater | 3 elements | 395.3 | 152.9 | 2.59× faster |
| minimum | 3 elements | 393.7 | 152.2 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,388.0 | 1,696.0 | 2.59× faster |
| integer operator.power | 3 elements, int64 | 398.5 | 154.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,423.0 | 1,707.0 | 2.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,919.6 | 3,441.9 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 882.5 | 340.5 | 2.59× faster |
| maximum | 3 elements | 391.0 | 150.7 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,995.0 | 6,921.5 | 2.60× faster |
| less | 3 elements | 396.1 | 152.3 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,381.5 | 1,682.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,297.5 | 1,648.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,012.0 | 8,818.5 | 2.61× faster |
| integer absolute | 3 elements, int64 | 343.6 | 131.6 | 2.61× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,431.0 | 548.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,928.0 | 1,504.0 | 2.61× faster |
| matmul | 1,024 elements | 860.8 | 329.3 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,136.0 | 1,198.0 | 2.62× faster |
| positive | 3 elements | 354.8 | 135.5 | 2.62× faster |
| greater equal | 3 elements | 395.5 | 150.9 | 2.62× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,844.4 | 1,464.7 | 2.62× faster |
| log2 | 1,024 elements | 7,458.2 | 2,841.2 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,065.5 | 6,494.5 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,034.0 | 6,474.0 | 2.63× faster |
| maximum | 1,024 elements | 713.8 | 271.2 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,832.0 | 2,207.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,473.5 | 2,071.5 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,449.5 | 2,062.0 | 2.64× faster |
| diff | 1,024 elements | 2,608.3 | 986.3 | 2.64× faster |
| integer operator.bitwise and | 3 elements, int64 | 416.0 | 157.3 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,076.0 | 1,163.0 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 873.0 | 330.0 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,283.5 | 9,555.0 | 2.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 394.2 | 148.7 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,941.0 | 9,385.0 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,374.0 | 517.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,480.5 | 2,061.5 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 428.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,727.0 | 8,542.0 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,871.0 | 1,452.5 | 2.67× faster |
| logical xor | 1,024 elements | 1,629.0 | 611.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,398.5 | 524.5 | 2.67× faster |
| Output reuse: abs | 8 × 3, float64 | 404.9 | 151.4 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,009.0 | 1,497.0 | 2.68× faster |
| frombuffer.offset | 3 elements | 491.4 | 183.2 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 407.6 | 151.9 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,339.5 | 499.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,463.0 | 2,035.0 | 2.68× faster |
| bitwise invert | 3 elements | 368.2 | 137.0 | 2.69× faster |
| integer operator.bitwise or | 3 elements, int64 | 422.9 | 157.3 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,603.5 | 1,712.0 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,734.5 | 6,966.5 | 2.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,099.5 | 780.5 | 2.69× faster |
| invert | 3 elements | 369.1 | 137.2 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 490.6 | 182.3 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 703.0 | 261.0 | 2.69× faster |
| Output reuse: negative | 8 × 3, float64 | 402.8 | 149.5 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,784.3 | 3,999.0 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 482.0 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,334.0 | 494.0 | 2.70× faster |
| mod | 3 elements | 400.3 | 148.2 | 2.70× faster |
| bitwise not | 3 elements | 369.7 | 136.8 | 2.70× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,023.5 | 748.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,572.5 | 2,058.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,339.0 | 494.0 | 2.71× faster |
| ravel multi index | 3 elements | 933.3 | 344.2 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.5 | 421.5 | 2.71× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,248.1 | 3,408.8 | 2.71× faster |
| remainder | 3 elements | 401.8 | 148.0 | 2.71× faster |
| column stack | 3 elements | 1,620.4 | 596.6 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,609.0 | 6,851.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,637.0 | 2,074.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,415.5 | 1,624.0 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,128.0 | 7,032.5 | 2.72× faster |
| reshape | 1,024 elements | 746.1 | 274.3 | 2.72× faster |
| Output reuse: sign | 512 × 3, float64 | 1,635.3 | 601.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,292.5 | 475.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 392.0 | 2.72× faster |
| Output reuse: positive | 8 × 3, float64 | 402.7 | 147.9 | 2.72× faster |
| Output reuse: fabs | 8 × 3, float64 | 411.0 | 150.7 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,712.5 | 2,093.0 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,553.5 | 2,032.5 | 2.73× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,862.0 | 5,438.5 | 2.73× faster |
| Output reuse: invert | 8 × 3, int64 | 405.0 | 148.2 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,243.0 | 1,185.5 | 2.74× faster |
| Output reuse: isnan | 8 × 3, float64 | 408.2 | 149.1 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.5 | 407.0 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,422.0 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,173.0 | 427.5 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,826.0 | 1,394.0 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,852.0 | 4,681.2 | 2.75× faster |
| sqrt | 3 elements | 338.4 | 123.2 | 2.75× faster |
| array equiv | 1,024 elements | 1,940.7 | 706.5 | 2.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,158.5 | 1,149.7 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.0 | 413.0 | 2.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,972.5 | 717.5 | 2.75× faster |
| dot | 1,024 elements | 646.3 | 234.4 | 2.76× faster |
| arccos | 1,024 elements | 6,367.8 | 2,307.9 | 2.76× faster |
| stack | 1,024 elements | 2,502.8 | 905.7 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,494.5 | 1,264.0 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,242.5 | 449.0 | 2.77× faster |
| integer operator.equal | 3 elements, int64 | 409.8 | 148.0 | 2.77× faster |
| integer operator.less equal | 3 elements, int64 | 410.7 | 148.3 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.5 | 390.5 | 2.77× faster |
| round.decimals | 3 elements | 2,410.4 | 870.3 | 2.77× faster |
| integer operator.not equal | 3 elements, int64 | 408.8 | 147.5 | 2.77× faster |
| Output reuse: hypot | 8 × 3, float64 | 828.5 | 298.8 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,525.0 | 1,269.5 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,283.0 | 462.0 | 2.78× faster |
| sort | 3 elements, non-monotonic | 796.5 | 286.8 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 410.2 | 147.6 | 2.78× faster |
| integer operator.greater equal | 3 elements, int64 | 410.5 | 147.6 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,337.5 | 480.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,434.5 | 8,417.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,414.5 | 1,226.0 | 2.79× faster |
| linspace: dtype=bool | 512 samples | 6,174.8 | 2,217.0 | 2.79× faster |
| integer operator.greater | 3 elements, int64 | 410.2 | 147.1 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,161.0 | 416.0 | 2.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,048.8 | 3,242.0 | 2.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,122.3 | 760.1 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 394.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,450.0 | 519.0 | 2.79× faster |
| linspace: dtype=float64 | 512 samples | 5,594.5 | 2,000.5 | 2.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,856.5 | 5,666.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,342.0 | 1,194.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,908.0 | 2,823.0 | 2.80× faster |
| integer divide | 3 elements, int64 | 818.8 | 292.2 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 395.0 | 2.80× faster |
| integer operator.negative | 3 elements, int64 | 363.3 | 129.6 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 408.9 | 145.8 | 2.80× faster |
| around.decimals | 3 elements | 2,382.3 | 848.6 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 346.9 | 123.5 | 2.81× faster |
| linspace: dtype=int64 | 512 samples | 6,886.8 | 2,448.9 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.5 | 383.0 | 2.81× faster |
| negative | 3 elements | 354.3 | 125.9 | 2.81× faster |
| arange | 3 elements | 375.7 | 133.5 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,617.0 | 1,284.5 | 2.82× faster |
| integer true divide | 3 elements, int64 | 823.2 | 292.1 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,034.0 | 4,620.5 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,257.5 | 1,509.0 | 2.82× faster |
| Arguments: unique equal nan | 512 elements | 10,940.2 | 3,877.0 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,866.5 | 4,559.0 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,288.5 | 456.5 | 2.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 414.2 | 146.7 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 350.2 | 123.9 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.0 | 405.0 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,086.0 | 6,750.5 | 2.83× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,022.3 | 361.3 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,574.5 | 2,323.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,781.0 | 2,748.0 | 2.83× faster |
| fliplr | 1,024 elements | 346.4 | 122.2 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,494.5 | 2,287.0 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,521.0 | 1,591.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,478.0 | 1,223.5 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,411.0 | 1,551.5 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,728.5 | 1,310.0 | 2.85× faster |
| arange | 1,024 elements | 685.5 | 240.6 | 2.85× faster |
| random.rand | 3 elements | 501.2 | 175.9 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,195.4 | 419.4 | 2.85× faster |
| absolute | 3 elements | 352.9 | 123.8 | 2.85× faster |
| fliplr | 3 elements | 348.7 | 122.2 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 1,547.5 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.5 | 398.0 | 2.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 990.9 | 347.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,355.0 | 473.5 | 2.86× faster |
| abs | 3 elements | 355.1 | 124.0 | 2.86× faster |
| diag | 3 elements | 1,016.7 | 354.9 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 393.5 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,377.5 | 1,524.0 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,582.6 | 3,334.4 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,367.5 | 1,518.0 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.5 | 462.5 | 2.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,696.9 | 4,409.8 | 2.88× faster |
| vecdot | 1,024 elements | 800.8 | 278.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,392.0 | 1,524.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,458.0 | 1,200.0 | 2.88× faster |
| integer operator.absolute | 3 elements, int64 | 360.3 | 125.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,436.0 | 1,537.5 | 2.89× faster |
| vstack | 3 elements | 1,843.5 | 638.9 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,749.5 | 2,338.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,562.5 | 1,579.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,728.0 | 2,329.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,271.5 | 440.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,270.5 | 439.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,828.5 | 5,115.0 | 2.90× faster |
| array equal | 1,024 elements | 1,670.8 | 576.3 | 2.90× faster |
| random.randint | 1,024 elements | 11,610.5 | 3,993.7 | 2.91× faster |
| Arguments: take clip | 8 × 3, float64 | 991.8 | 340.9 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,151.0 | 395.5 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,335.5 | 458.5 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,584.0 | 1,573.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,645.5 | 5,367.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,241.5 | 1,453.5 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.5 | 445.5 | 2.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,823.5 | 6,102.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,418.5 | 1,169.5 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,356.5 | 464.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 473.0 | 2.92× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,848.3 | 631.8 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.0 | 1,522.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 586.7 | 200.3 | 2.93× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,468.7 | 501.3 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,046.0 | 1,380.5 | 2.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,902.5 | 6,105.0 | 2.93× faster |
| integer operator.true divide | 3 elements, int64 | 840.6 | 286.6 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,301.0 | 2,144.0 | 2.94× faster |
| reshape | 3 elements | 745.7 | 253.7 | 2.94× faster |
| integer operator.positive | 3 elements, int64 | 379.6 | 128.9 | 2.94× faster |
| inner | 1,024 elements | 834.9 | 283.3 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.5 | 431.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 376.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,648.0 | 1,915.0 | 2.95× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,135.9 | 723.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,712.5 | 1,256.0 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,440.0 | 487.0 | 2.96× faster |
| operator.matmul | 1,024 elements | 891.8 | 301.5 | 2.96× faster |
| broadcast arrays | 3 elements | 1,051.4 | 355.3 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,120.0 | 1,053.5 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 378.0 | 2.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,575.5 | 1,206.5 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,842.5 | 5,006.5 | 2.96× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,664.5 | 1,236.0 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,510.5 | 1,521.0 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,514.0 | 1,521.5 | 2.97× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,504.3 | 843.3 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,368.5 | 460.5 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,756.5 | 1,263.0 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.5 | 449.0 | 2.97× faster |
| broadcast arrays | 1,024 elements | 1,056.0 | 355.0 | 2.97× faster |
| right shift | 1,024 elements | 835.1 | 280.5 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.5 | 380.0 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,371.0 | 460.0 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 382.7 | 128.4 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.0 | 430.5 | 2.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,409.0 | 472.0 | 2.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,889.5 | 1,300.0 | 2.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,491.5 | 2,168.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,052.0 | 1,686.5 | 3.00× faster |
| 3D vector unary plus | pre-existing rows | 384.8 | 128.4 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,168.4 | 722.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,459.0 | 1,485.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,741.5 | 1,245.0 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.5 | 444.0 | 3.01× faster |
| argmin | 1,024 elements | 1,120.3 | 372.0 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,401.0 | 465.0 | 3.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,927.0 | 1,300.5 | 3.02× faster |
| left shift | 1,024 elements | 712.7 | 235.9 | 3.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.0 | 1,520.5 | 3.02× faster |
| expm1 | 1,024 elements | 7,456.1 | 2,466.1 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.0 | 379.0 | 3.02× faster |
| eye | 2 × 2 | 1,020.4 | 337.2 | 3.03× faster |
| round.decimals | 1,024 elements | 3,813.3 | 1,259.5 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,904.0 | 1,288.5 | 3.03× faster |
| around.decimals | 1,024 elements | 3,786.4 | 1,248.8 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 391.3 | 128.9 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,776.5 | 1,242.0 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.5 | 446.0 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 664.4 | 218.3 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.0 | 447.5 | 3.04× faster |
| operator.left shift | 1,024 elements | 739.7 | 242.7 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.5 | 1,244.5 | 3.05× faster |
| linspace: retstep=True | 512 samples | 5,204.2 | 1,703.0 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,531.5 | 1,482.0 | 3.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,872.4 | 611.0 | 3.06× faster |
| bool | scalar 1,024 | 255.0 | 83.1 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,401.0 | 456.5 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.5 | 445.5 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,657.6 | 4,437.5 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,820.5 | 1,565.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,231.5 | 1,698.0 | 3.08× faster |
| Output reuse: radians | 512 × 3, float64 | 2,422.3 | 786.1 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,604.5 | 6,994.5 | 3.09× faster |
| diag | 32 elements | 1,377.4 | 445.9 | 3.09× faster |
| ptp | 1,024 elements | 2,425.8 | 785.2 | 3.09× faster |
| Array protocol: contains | 1,024 int64 elements | 1,760.3 | 569.7 | 3.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,291.9 | 417.2 | 3.10× faster |
| moveaxis | 16 × 64 | 2,068.8 | 667.9 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,199.0 | 1,031.5 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,673.0 | 1,506.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,038.5 | 1,301.5 | 3.10× faster |
| diff | 3 elements | 1,750.4 | 564.1 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.0 | 412.5 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,408.0 | 452.5 | 3.11× faster |
| Arguments: index range | 512 × 3, float64 | 26,933.0 | 8,653.7 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 418.5 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,849.0 | 1,236.0 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,474.0 | 6,895.5 | 3.11× faster |
| bool | scalar 3 | 255.8 | 82.1 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,942.0 | 1,265.0 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,213.0 | 5,832.5 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,117.0 | 1,318.0 | 3.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,560.5 | 1,139.5 | 3.12× faster |
| ix  | 1,024 elements | 1,901.8 | 606.7 | 3.13× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,577.6 | 821.6 | 3.14× faster |
| Arguments: searchsorted right | 512 elements | 947.2 | 301.9 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.0 | 405.5 | 3.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.5 | 410.0 | 3.14× faster |
| 3D vector negation | pre-existing rows | 371.1 | 118.1 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 665.5 | 211.6 | 3.15× faster |
| moveaxis | 1 × 3 | 2,066.3 | 656.4 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,870.2 | 593.8 | 3.15× faster |
| operator.right shift | 1,024 elements | 861.0 | 273.3 | 3.15× faster |
| Output reuse: round | 512 × 3, float64 | 1,398.9 | 444.0 | 3.15× faster |
| in-place floor divide | 3 elements | 958.0 | 304.0 | 3.15× faster |
| trace | 32 × 32 | 1,002.2 | 318.0 | 3.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,171.0 | 3.16× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,620.5 | 1,145.0 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,475.0 | 465.7 | 3.17× faster |
| full | 1,024 elements | 982.8 | 310.1 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,336.5 | 5,781.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,464.5 | 461.0 | 3.18× faster |
| ix  | 3 elements | 1,862.1 | 586.1 | 3.18× faster |
| deg2rad | 1,024 elements | 1,765.0 | 555.3 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,386.0 | 1,694.0 | 3.18× faster |
| isneginf | 1,024 elements | 1,853.1 | 582.1 | 3.18× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,467.6 | 460.4 | 3.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,348.5 | 423.0 | 3.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,385.5 | 434.5 | 3.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,816.5 | 1,196.5 | 3.19× faster |
| integer positive | 1,024 elements, int64 | 616.6 | 193.2 | 3.19× faster |
| integer not equal | 1,024 elements, int64 | 1,203.2 | 377.0 | 3.19× faster |
| Array method: prod | 3 elements | 642.6 | 201.1 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,076.0 | 1,588.0 | 3.20× faster |
| squared length | 1,024 elements | 729.8 | 228.1 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,424.0 | 444.5 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 666.0 | 207.8 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,978.5 | 1,240.5 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,834.5 | 1,195.0 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 656.9 | 204.6 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.0 | 1,701.0 | 3.21× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,374.5 | 427.5 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,070.5 | 1,266.0 | 3.22× faster |
| radians | 1,024 elements | 1,778.9 | 553.1 | 3.22× faster |
| array equiv | 3 elements | 1,523.2 | 473.5 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,962.0 | 1,231.5 | 3.22× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.2 | 116.0 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,379.0 | 428.0 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.5 | 411.5 | 3.22× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,081.8 | 334.8 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,359.5 | 420.5 | 3.23× faster |
| flatnonzero | 3 elements | 953.4 | 293.5 | 3.25× faster |
| cumsum | 1,024 elements | 3,797.4 | 1,168.7 | 3.25× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,083.8 | 333.3 | 3.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 803.5 | 247.0 | 3.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,136.0 | 656.6 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,424.5 | 1,666.5 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,719.0 | 1,449.5 | 3.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,473.2 | 452.4 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,963.5 | 1,216.0 | 3.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,861.3 | 877.7 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,507.5 | 1,382.0 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,533.5 | 1,386.0 | 3.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 434.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 383.8 | 117.2 | 3.27× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,059.5 | 323.5 | 3.28× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,617.0 | 1,103.0 | 3.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,580.5 | 5,665.5 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 406.0 | 3.28× faster |
| log10 | 1,024 elements | 9,379.0 | 2,856.0 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,093.5 | 1,550.5 | 3.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,014.7 | 917.5 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,829.0 | 1,469.0 | 3.29× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,103.0 | 335.4 | 3.29× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,413.8 | 429.8 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,138.5 | 1,258.0 | 3.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,440.0 | 437.5 | 3.29× faster |
| array equal | 3 elements | 1,269.0 | 384.3 | 3.30× faster |
| nanmax | 1,024 elements, finite/NaN | 2,963.4 | 893.9 | 3.32× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,406.8 | 424.3 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,929.6 | 581.9 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,694.5 | 510.7 | 3.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,087.0 | 1,230.5 | 3.32× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,095.0 | 1,834.0 | 3.32× faster |
| distance | 1,024 elements | 2,334.4 | 702.2 | 3.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,148.0 | 1,547.0 | 3.33× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,406.7 | 422.7 | 3.33× faster |
| full like | 1,024 elements | 1,158.0 | 347.3 | 3.33× faster |
| stack | 3 elements | 1,759.6 | 527.5 | 3.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,226.5 | 1,266.5 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,910.5 | 1,171.5 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,377.5 | 3,707.5 | 3.34× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,402.5 | 419.5 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,460.4 | 7,885.4 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,131.5 | 1,827.0 | 3.36× faster |
| in-place left shift | 1,024 elements | 1,194.5 | 355.5 | 3.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,037.0 | 1,499.0 | 3.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,378.5 | 410.0 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,812.3 | 538.8 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,355.5 | 3,373.0 | 3.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,443.0 | 428.5 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,520.5 | 3,420.0 | 3.37× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,208.5 | 358.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,815.5 | 1,130.0 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,815.0 | 1,426.0 | 3.38× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,166.0 | 2,119.6 | 3.38× faster |
| trace | 1 × 3 | 1,011.2 | 299.0 | 3.38× faster |
| Array method: sum | 1,024 elements | 824.8 | 242.9 | 3.40× faster |
| take | 3 elements | 861.3 | 253.6 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,741.5 | 1,393.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,462.0 | 3,660.5 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,871.0 | 1,429.0 | 3.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,511.2 | 442.8 | 3.41× faster |
| in-place power | 3 elements | 474.5 | 139.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,979.0 | 871.6 | 3.42× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,604.6 | 3,386.2 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,629.5 | 1,348.0 | 3.43× faster |
| integer operator.positive | 1,024 elements, int64 | 638.0 | 185.7 | 3.44× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,667.5 | 3,975.9 | 3.44× faster |
| where(condition): 2d | 512 × 2 | 5,466.2 | 1,589.3 | 3.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.5 | 399.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,367.0 | 3,595.0 | 3.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,114.0 | 614.5 | 3.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,213.3 | 933.6 | 3.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,459.7 | 714.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,371.5 | 1,267.0 | 3.45× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,232.5 | 357.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,474.0 | 3,323.0 | 3.45× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,036.5 | 6,085.5 | 3.46× faster |
| Arguments: fromiter count | 512 Python integers | 10,364.6 | 2,997.6 | 3.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 923.6 | 267.1 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,398.0 | 404.0 | 3.46× faster |
| cross | 1,024 × 3 | 22,673.3 | 6,552.2 | 3.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,385.5 | 399.5 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,494.0 | 3,601.5 | 3.47× faster |
| rollaxis | 16 × 64 | 608.8 | 175.0 | 3.48× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 818.5 | 235.0 | 3.48× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,073.0 | 308.0 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,175.0 | 5,500.5 | 3.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,023.5 | 6,308.0 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,168.0 | 334.5 | 3.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,929.5 | 6,276.5 | 3.49× faster |
| Output reuse: copysign | 8 × 3, float64 | 644.0 | 184.3 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,002.5 | 1,144.5 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,628.0 | 5,609.0 | 3.50× faster |
| rollaxis | 1 × 3 | 616.6 | 176.2 | 3.50× faster |
| eye | 32 × 32 | 1,493.7 | 426.6 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,515.5 | 432.5 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,414.5 | 403.5 | 3.51× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 746.0 | 212.6 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,513.0 | 6,121.0 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 908.9 | 258.3 | 3.52× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,420.0 | 403.1 | 3.52× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,199.5 | 340.5 | 3.52× faster |
| 2D vector addition | indexed row, tuple as left operand | 841.5 | 238.5 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,955.5 | 5,650.5 | 3.53× faster |
| Arguments: index range | 8 × 3, float64 | 2,130.1 | 602.9 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,610.0 | 3,283.0 | 3.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,390.0 | 392.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,170.0 | 1,738.0 | 3.55× faster |
| hstack | 1,024 elements | 1,918.4 | 540.1 | 3.55× faster |
| int64 | scalar 3 | 290.9 | 81.6 | 3.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,708.5 | 5,524.5 | 3.57× faster |
| isposinf | 1,024 elements | 2,293.7 | 640.9 | 3.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,977.5 | 1,390.5 | 3.58× faster |
| sin out | 512 elements | 4,038.4 | 1,127.2 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,777.0 | 7,750.5 | 3.58× faster |
| Output reuse: maximum | 8 × 3, float64 | 669.7 | 186.5 | 3.59× faster |
| nanmin | 1,024 elements, finite/NaN | 2,904.7 | 808.5 | 3.59× faster |
| linspace: endpoint=False | 512 samples | 4,602.3 | 1,280.6 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,483.0 | 3,184.5 | 3.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.0 | 1,017.4 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,526.0 | 699.5 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,197.1 | 885.1 | 3.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,685.9 | 1,018.2 | 3.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,297.7 | 910.4 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,200.5 | 3,643.5 | 3.62× faster |
| sin | 1,024 elements | 6,844.3 | 1,886.6 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,928.0 | 6,043.5 | 3.63× faster |
| Array method: any | 3 elements | 1,166.3 | 321.4 | 3.63× faster |
| Array method: max | 3 elements | 576.8 | 158.6 | 3.64× faster |
| logical or | 1,024 elements | 1,627.6 | 447.3 | 3.64× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,517.5 | 417.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,366.5 | 3,121.0 | 3.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,428.7 | 666.7 | 3.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,767.4 | 1,033.8 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.5 | 1,261.5 | 3.64× faster |
| Output reuse: minimum | 8 × 3, float64 | 683.5 | 187.5 | 3.65× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,394.5 | 382.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,787.5 | 3,232.5 | 3.65× faster |
| fromiter | 1,024 elements | 20,021.2 | 5,484.5 | 3.65× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.5 | 383.0 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,676.5 | 1,551.5 | 3.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,424.0 | 389.0 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,612.0 | 1,531.0 | 3.67× faster |
| Output reuse: cos | 512 × 3, float64 | 10,711.4 | 2,917.4 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,309.5 | 3,623.5 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.5 | 1,551.5 | 3.67× faster |
| Array method: min | 3 elements | 588.9 | 160.2 | 3.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,752.0 | 1,292.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,073.5 | 3,540.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,963.5 | 2,966.5 | 3.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,418.0 | 383.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,665.5 | 1,261.5 | 3.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,623.5 | 1,519.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,879.0 | 3,203.0 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,586.0 | 1,235.5 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,628.5 | 1,245.5 | 3.72× faster |
| Output reuse: positive | 512 × 3, float64 | 1,018.7 | 274.1 | 3.72× faster |
| int64 | scalar 1,024 | 301.7 | 81.0 | 3.72× faster |
| Array protocol: iter | 1,024 int64 elements | 28,845.3 | 7,742.5 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,657.0 | 1,249.0 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.0 | 1,234.5 | 3.73× faster |
| argwhere | 1,024 elements | 5,138.8 | 1,377.9 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.5 | 1,299.0 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,192.3 | 319.1 | 3.74× faster |
| integer less | 1,024 elements, int64 | 1,289.3 | 344.8 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,050.0 | 3,220.0 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,619.5 | 1,234.0 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,194.3 | 318.6 | 3.75× faster |
| cos | 1,024 elements | 7,596.1 | 2,026.3 | 3.75× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,572.5 | 419.3 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,746.5 | 1,530.5 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,655.0 | 1,239.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,947.5 | 1,314.0 | 3.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,955.9 | 519.1 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,371.5 | 1,690.5 | 3.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,227.7 | 591.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,795.5 | 1,272.0 | 3.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,202.9 | 318.5 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,989.0 | 2,904.0 | 3.78× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,815.0 | 5,763.5 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,327.0 | 3,520.5 | 3.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,787.5 | 1,262.5 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 919.4 | 242.1 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 834.2 | 219.2 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,666.1 | 2,532.4 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,819.1 | 999.1 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,750.0 | 1,240.0 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,207.0 | 315.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,748.5 | 1,239.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,849.0 | 2,824.0 | 3.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,923.5 | 5,186.0 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,033.0 | 3,131.0 | 3.84× faster |
| Output reuse: sin | 512 × 3, float64 | 10,418.0 | 2,707.7 | 3.85× faster |
| meshgrid | two 32-element vectors | 12,094.1 | 3,128.6 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,662.5 | 1,206.0 | 3.87× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,629.4 | 421.1 | 3.87× faster |
| Output reuse: equal | 8 × 3, float64 | 661.2 | 170.7 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,017.5 | 2,842.5 | 3.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 653.5 | 168.3 | 3.88× faster |
| around | 1,024 elements | 1,422.9 | 365.4 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,191.5 | 1,332.5 | 3.90× faster |
| Output reuse: less | 8 × 3, float64 | 659.1 | 169.1 | 3.90× faster |
| Output reuse: greater | 8 × 3, float64 | 657.0 | 168.5 | 3.90× faster |
| clip | 1,024 elements | 2,280.9 | 583.6 | 3.91× faster |
| Output reuse: sum | 512 × 3, float64 | 9,026.3 | 2,307.8 | 3.91× faster |
| rad2deg | 1,024 elements | 1,766.5 | 451.6 | 3.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 665.8 | 169.7 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,138.5 | 1,309.5 | 3.92× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,884.4 | 479.9 | 3.93× faster |
| intp | scalar 3 | 319.4 | 81.3 | 3.93× faster |
| identity | 2 × 2 | 1,401.5 | 356.7 | 3.93× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,510.0 | 384.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,645.5 | 3,214.5 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,017.0 | 1,021.0 | 3.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 873.2 | 221.9 | 3.94× faster |
| Output reuse: tan | 512 × 3, float64 | 11,118.0 | 2,824.0 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,055.0 | 1,029.5 | 3.94× faster |
| full | 3 elements | 681.4 | 172.6 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,952.0 | 2,774.0 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,841.0 | 1,479.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,950.5 | 2,770.0 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,211.5 | 1,063.5 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 871.4 | 219.9 | 3.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 867.0 | 218.7 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 880.0 | 221.6 | 3.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,186.0 | 1,053.0 | 3.98× faster |
| intp | scalar 1,024 | 320.5 | 80.6 | 3.98× faster |
| degrees | 1,024 elements | 1,772.6 | 445.6 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 865.6 | 217.5 | 3.98× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,156.9 | 290.1 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,020.5 | 1,258.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,569.0 | 3,142.5 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,302.5 | 325.5 | 4.00× faster |
| round | 1,024 elements | 1,306.9 | 326.5 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,423.0 | 355.5 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 882.1 | 220.3 | 4.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 668.1 | 166.8 | 4.01× faster |
| bincount | 1,024 elements | 1,304.1 | 325.5 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 887.7 | 221.2 | 4.01× faster |
| ones | 1,024 elements | 1,073.2 | 266.7 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 865.2 | 215.0 | 4.02× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,308.5 | 325.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,571.5 | 3,111.5 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 877.0 | 216.9 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,789.0 | 1,429.5 | 4.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,034.5 | 1,242.5 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,853.0 | 1,444.5 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,588.0 | 1,624.0 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,151.8 | 283.9 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,344.0 | 577.5 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 867.9 | 213.6 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 898.3 | 220.6 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,513.5 | 1,599.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,266.5 | 556.0 | 4.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,689.0 | 1,395.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,614.5 | 3,086.5 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,484.0 | 362.5 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,211.5 | 1,272.0 | 4.10× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,264.5 | 796.5 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 578.4 | 141.1 | 4.10× faster |
| full like | 3 elements | 875.7 | 213.5 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,085.5 | 1,483.0 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,333.5 | 1,786.5 | 4.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 902.4 | 219.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,385.5 | 1,309.5 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,332.5 | 567.0 | 4.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,568.0 | 1,353.5 | 4.11× faster |
| expand dims | 3 elements | 1,333.3 | 324.1 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,169.5 | 1,255.0 | 4.12× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,173.2 | 284.7 | 4.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,553.5 | 1,345.5 | 4.13× faster |
| unique: return index | 512 elements | 14,490.8 | 3,504.5 | 4.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,134.0 | 1,239.5 | 4.14× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,348.9 | 3,220.5 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 922.5 | 222.0 | 4.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,169.5 | 1,002.5 | 4.16× faster |
| where | 3 elements | 778.1 | 186.8 | 4.17× faster |
| outer | 1,024 elements | 12,966.2 | 3,107.0 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,481.0 | 353.0 | 4.20× faster |
| tan | 1,024 elements | 8,161.0 | 1,943.9 | 4.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,407.0 | 1,280.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,304.0 | 1,256.0 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 911.3 | 215.4 | 4.23× faster |
| expand dims | 1,024 elements | 1,372.1 | 324.3 | 4.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,351.0 | 319.0 | 4.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,741.5 | 410.5 | 4.24× faster |
| fabs | 1,024 elements | 1,793.7 | 422.6 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,774.0 | 888.0 | 4.25× faster |
| broadcast shapes | 3 elements | 1,171.0 | 275.5 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,021.0 | 6,351.5 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,229.0 | 522.5 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,605.5 | 845.0 | 4.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,065.8 | 484.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,285.0 | 1,237.5 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,555.5 | 597.0 | 4.28× faster |
| ravel multi index | 1,024 elements | 5,823.1 | 1,360.0 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.5 | 343.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,429.5 | 6,384.0 | 4.30× faster |
| amin | 1,024 elements | 1,501.1 | 349.3 | 4.30× faster |
| identity | 32 × 32 | 1,939.6 | 451.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,243.5 | 1,217.5 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,278.0 | 1,225.5 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,477.0 | 342.5 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,438.0 | 565.0 | 4.32× faster |
| repeat | 3 elements | 854.4 | 198.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,518.5 | 583.5 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 265.0 | 4.32× faster |
| amax | 1,024 elements | 1,504.9 | 347.6 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,576.0 | 595.0 | 4.33× faster |
| broadcast shapes | 1,024 elements | 1,183.4 | 273.2 | 4.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,991.1 | 690.4 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,356.0 | 1,693.5 | 4.34× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,448.0 | 333.0 | 4.35× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,737.4 | 398.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,640.0 | 605.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,428.0 | 1,244.5 | 4.36× faster |
| positive | 1,024 elements | 855.3 | 195.9 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.5 | 325.0 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,562.5 | 584.0 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,530.5 | 576.5 | 4.39× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 789.0 | 179.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,260.0 | 1,196.0 | 4.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,441.9 | 1,236.4 | 4.40× faster |
| Output reuse: right shift | 8 × 3, int64 | 754.5 | 171.4 | 4.40× faster |
| in-place bitwise and | 1,024 elements | 1,160.0 | 263.5 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 943.0 | 214.0 | 4.41× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,022.5 | 1,138.5 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,313.0 | 524.0 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,466.0 | 557.5 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,316.0 | 975.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,495.5 | 1,240.5 | 4.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,333.5 | 301.0 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.0 | 333.5 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.0 | 254.5 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.0 | 256.5 | 4.45× faster |
| integer less equal | 1,024 elements, int64 | 1,536.2 | 345.2 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,730.5 | 1,510.5 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,351.0 | 527.5 | 4.46× faster |
| determinant | 32 × 32 | 9,534.1 | 2,139.1 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,498.5 | 560.5 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,420.5 | 541.5 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.0 | 263.5 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,501.5 | 559.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,222.0 | 1,166.5 | 4.48× faster |
| linalg.det | 32 × 32 | 9,598.5 | 2,143.7 | 4.48× faster |
| integer pow | 1,024 elements, int64 | 2,468.9 | 551.2 | 4.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,834.7 | 631.5 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,241.0 | 499.0 | 4.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,828.6 | 629.8 | 4.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,633.0 | 1,031.5 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,590.0 | 576.5 | 4.49× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 322.5 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,437.5 | 319.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,643.5 | 587.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,338.5 | 1,186.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,358.0 | 1,190.0 | 4.50× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,850.1 | 410.8 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,569.5 | 570.5 | 4.50× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,857.9 | 412.4 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,454.0 | 1,210.0 | 4.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,690.0 | 1,039.5 | 4.51× faster |
| Output reuse: std | 512 × 3, float64 | 29,127.0 | 6,455.6 | 4.51× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 746.4 | 165.4 | 4.51× faster |
| Output reuse: left shift | 8 × 3, int64 | 755.0 | 167.1 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.5 | 257.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,503.5 | 1,217.5 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,711.5 | 1,263.5 | 4.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.5 | 256.0 | 4.52× faster |
| broadcast to | 3 elements | 2,087.1 | 461.5 | 4.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,129.9 | 2,680.8 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,699.0 | 596.0 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,469.5 | 545.0 | 4.53× faster |
| broadcast to | 1,024 elements | 2,109.1 | 464.5 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,887.0 | 1,295.0 | 4.55× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,475.5 | 324.5 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,787.0 | 1,052.5 | 4.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,492.3 | 766.5 | 4.56× faster |
| interp | 1,024 elements | 7,381.4 | 1,616.9 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,294.5 | 1,158.0 | 4.57× faster |
| in-place bitwise or | 1,024 elements | 1,166.5 | 255.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,185.0 | 1,133.0 | 4.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,503.5 | 328.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,645.5 | 578.0 | 4.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,414.1 | 527.4 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,301.5 | 1,154.5 | 4.59× faster |
| integer power | 1,024 elements, int64 | 2,410.0 | 524.8 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,659.0 | 579.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,534.5 | 1,204.5 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,478.0 | 539.0 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,621.0 | 570.0 | 4.60× faster |
| Array method: any | 1,024 elements | 1,448.8 | 314.9 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,510.5 | 545.0 | 4.61× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 755.3 | 163.9 | 4.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,320.5 | 503.5 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,626.0 | 1,220.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,782.0 | 603.5 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,319.5 | 503.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,609.0 | 565.0 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,291.5 | 279.5 | 4.62× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,521.3 | 544.8 | 4.63× faster |
| count nonzero | 1,024 elements | 789.6 | 170.6 | 4.63× faster |
| ones like | 1,024 elements | 1,371.9 | 296.4 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,649.0 | 1,219.5 | 4.63× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,025.1 | 868.9 | 4.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 757.4 | 163.5 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,353.0 | 507.0 | 4.64× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,492.2 | 2,043.7 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,484.5 | 534.5 | 4.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,482.7 | 747.7 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,456.0 | 1,171.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,224.5 | 477.0 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,375.0 | 509.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,171.5 | 251.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,612.0 | 559.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,868.0 | 828.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,362.0 | 291.0 | 4.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 951.5 | 202.8 | 4.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,807.0 | 811.0 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,498.5 | 532.0 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,402.0 | 510.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,968.0 | 1,267.0 | 4.71× faster |
| matmul | 3 elements | 756.0 | 160.3 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,643.0 | 558.0 | 4.74× faster |
| interp.unordered | 1,024 elements | 61,493.0 | 12,967.5 | 4.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,395.5 | 505.0 | 4.74× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,636.1 | 6,241.4 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,176.0 | 247.5 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,321.0 | 278.0 | 4.75× faster |
| vecdot | 3 elements | 725.3 | 152.3 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,242.0 | 1,100.5 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 706.6 | 148.2 | 4.77× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 915.5 | 192.0 | 4.77× faster |
| integer operator.power | 1,024 elements, int64 | 2,432.9 | 509.8 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,506.5 | 524.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,506.5 | 524.5 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,169.5 | 244.5 | 4.78× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 985.5 | 206.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,052.5 | 846.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,288.5 | 1,104.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,172.0 | 244.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,677.5 | 558.0 | 4.80× faster |
| Output reuse: stack | 512 × 3, float64 | 6,924.9 | 1,441.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,514.0 | 522.5 | 4.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,421.0 | 295.0 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 700.6 | 145.4 | 4.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,539.0 | 6,124.3 | 4.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,751.1 | 569.7 | 4.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 918.0 | 190.0 | 4.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,891.2 | 804.1 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,574.5 | 532.0 | 4.84× faster |
| 2D vector addition | existing row, tuple as left operand | 716.9 | 148.1 | 4.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,560.5 | 942.0 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 712.3 | 147.1 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,171.0 | 241.5 | 4.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 711.9 | 146.4 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,276.5 | 468.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,591.0 | 532.5 | 4.87× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,305.5 | 473.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,590.5 | 532.0 | 4.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,496.9 | 716.3 | 4.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,523.0 | 516.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,182.5 | 853.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,577.5 | 525.5 | 4.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,192.0 | 853.0 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,299.0 | 467.5 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,366.0 | 481.0 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,153.5 | 234.5 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,608.5 | 530.0 | 4.92× faster |
| 2D vector subtraction | existing row, tuple as right operand | 705.3 | 143.3 | 4.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,454.5 | 1,920.2 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,563.0 | 520.5 | 4.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,264.6 | 5,123.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,485.5 | 504.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,468.5 | 500.5 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,198.5 | 243.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,159.5 | 235.0 | 4.93× faster |
| Arguments: std correction | 512 × 3, float64 | 29,571.3 | 5,990.3 | 4.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,652.5 | 537.0 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,223.5 | 1,056.5 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,185.5 | 239.5 | 4.95× faster |
| Output reuse: mean | 512 × 3, float64 | 11,450.2 | 2,310.8 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,211.0 | 244.0 | 4.96× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,595.0 | 522.5 | 4.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,126.5 | 1,032.0 | 4.97× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,680.5 | 539.5 | 4.97× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.5 | 519.5 | 4.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,024.5 | 206.0 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 735.0 | 147.7 | 4.98× faster |
| 3D vector addition | existing row, tuple as right operand | 743.1 | 149.3 | 4.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,589.0 | 519.0 | 4.99× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 704.3 | 141.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 750.8 | 150.3 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 930.5 | 186.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,659.0 | 531.5 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,342.0 | 268.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 744.0 | 148.4 | 5.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 737.0 | 147.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,661.0 | 530.5 | 5.02× faster |
| Output reuse: var | 512 × 3, float64 | 28,453.3 | 5,670.8 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,531.0 | 504.0 | 5.02× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,249.5 | 248.5 | 5.03× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,596.5 | 515.5 | 5.04× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,458.0 | 488.0 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,553.0 | 506.5 | 5.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 745.2 | 147.8 | 5.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,256.5 | 249.0 | 5.05× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,486.5 | 492.5 | 5.05× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,649.0 | 524.5 | 5.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,552.5 | 505.0 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 753.2 | 149.0 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,474.5 | 489.5 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,468.5 | 488.0 | 5.06× faster |
| integer equal | 1,024 elements, int64 | 1,413.2 | 279.3 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,730.5 | 539.5 | 5.06× faster |
| split | 1,024 elements | 6,371.3 | 1,257.6 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 739.9 | 145.7 | 5.08× faster |
| array split | 1,024 elements | 5,816.6 | 1,145.3 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,738.5 | 539.0 | 5.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,279.1 | 1,038.7 | 5.08× faster |
| prod | 1,024 elements | 2,336.1 | 458.9 | 5.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,482.0 | 1,270.5 | 5.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,335.2 | 5,551.1 | 5.10× faster |
| outer | 3 elements | 1,801.3 | 352.5 | 5.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,533.5 | 494.5 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,736.5 | 533.5 | 5.13× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,564.5 | 499.5 | 5.13× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,570.0 | 500.5 | 5.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,766.1 | 1,703.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,595.5 | 504.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,586.5 | 502.0 | 5.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,617.8 | 700.6 | 5.16× faster |
| integer operator.matmul | 3 elements, int64 | 737.8 | 142.3 | 5.18× faster |
| flatnonzero | 1,024 elements | 3,446.0 | 664.6 | 5.19× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,640.0 | 509.0 | 5.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,345.0 | 837.5 | 5.19× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,667.0 | 514.0 | 5.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,629.5 | 506.5 | 5.19× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,479.5 | 477.5 | 5.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,209.3 | 1,001.6 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,797.0 | 537.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,685.5 | 516.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,661.5 | 511.0 | 5.21× faster |
| nonzero | 1,024 elements | 2,955.8 | 566.6 | 5.22× faster |
| Array method: mean | 1,024 elements | 2,287.3 | 438.4 | 5.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 743.8 | 142.5 | 5.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 471.0 | 5.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,603.5 | 498.0 | 5.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 494.0 | 5.23× faster |
| zeros like: dtype=bool | 8 elements | 1,055.7 | 201.7 | 5.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,813.5 | 918.5 | 5.24× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,831.5 | 5,500.1 | 5.24× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,737.0 | 902.5 | 5.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,731.3 | 901.0 | 5.25× faster |
| Arguments: var correction | 512 × 3, float64 | 28,599.5 | 5,431.7 | 5.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,340.0 | 1,014.0 | 5.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,417.5 | 1,218.5 | 5.27× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,261.5 | 428.6 | 5.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,480.5 | 1,416.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,979.5 | 1,127.5 | 5.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,587.0 | 487.5 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,147.0 | 1,155.5 | 5.32× faster |
| arctan2 | 1,024 elements | 16,649.6 | 3,129.7 | 5.32× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,054.7 | 760.7 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,471.0 | 463.5 | 5.33× faster |
| meshgrid | two 3-element vectors | 10,571.9 | 1,979.5 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,678.5 | 501.5 | 5.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,036.0 | 1,130.0 | 5.34× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,529.0 | 472.5 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,626.0 | 490.0 | 5.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,687.1 | 500.4 | 5.37× faster |
| searchsorted | 3 elements | 905.7 | 168.6 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,976.5 | 1,112.5 | 5.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,568.0 | 478.0 | 5.37× faster |
| array | 1,024 elements | 30,069.8 | 5,589.0 | 5.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,221.5 | 7,661.5 | 5.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,623.5 | 487.0 | 5.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,590.0 | 852.0 | 5.39× faster |
| array split | 3 elements | 5,014.3 | 930.2 | 5.39× faster |
| sinh | 1,024 elements | 13,914.7 | 2,568.9 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,656.5 | 488.0 | 5.44× faster |
| argsort | 3 elements, non-monotonic | 1,126.7 | 206.5 | 5.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,384.5 | 434.5 | 5.49× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,147.5 | 4,756.5 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,539.5 | 461.0 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 1,126.1 | 204.4 | 5.51× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,691.5 | 488.5 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 1,051.2 | 190.6 | 5.52× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,576.0 | 467.0 | 5.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,111.5 | 4,732.0 | 5.52× faster |
| zeros like: dtype=float | 8 elements | 1,063.4 | 192.6 | 5.52× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,498.5 | 450.5 | 5.55× faster |
| Array protocol: repr | 1,024 int64 elements | 30,275.7 | 5,450.6 | 5.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,439.7 | 978.3 | 5.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,608.5 | 469.0 | 5.56× faster |
| around | 3 elements | 975.6 | 174.7 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,499.5 | 446.5 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,952.5 | 883.5 | 5.61× faster |
| split | 3 elements | 5,748.8 | 1,025.5 | 5.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,013.0 | 889.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,465.0 | 436.0 | 5.65× faster |
| Array method: sum | 3 elements | 572.8 | 101.3 | 5.65× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,485.5 | 439.0 | 5.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,747.0 | 7,187.5 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,954.5 | 873.0 | 5.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,641.5 | 464.0 | 5.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,481.0 | 434.5 | 5.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,713.5 | 474.5 | 5.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,665.0 | 465.0 | 5.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,370.1 | 3,203.5 | 5.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,502.0 | 436.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,465.0 | 428.5 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,426.5 | 421.5 | 5.76× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,445.6 | 3,896.7 | 5.76× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,355.4 | 235.3 | 5.76× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,376.0 | 410.5 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,386.0 | 412.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,454.0 | 423.5 | 5.79× faster |
| zeros like: dtype=float | 512 elements | 1,285.7 | 221.8 | 5.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,989.5 | 860.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,502.0 | 431.0 | 5.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,865.0 | 837.0 | 5.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 422.0 | 5.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,874.0 | 836.5 | 5.83× faster |
| zeros like: dtype=int | 512 elements | 1,293.8 | 221.9 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,450.0 | 420.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,640.0 | 452.5 | 5.83× faster |
| Arguments: interp period | 8 elements | 9,524.3 | 1,630.6 | 5.84× faster |
| Array method: all | 3 elements | 1,033.6 | 176.8 | 5.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,051.5 | 864.0 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,411.5 | 412.0 | 5.85× faster |
| argmax | 3 elements | 895.1 | 152.5 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,690.0 | 798.5 | 5.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,813.5 | 479.0 | 5.87× faster |
| Output reuse: round | 8 × 3, float64 | 951.3 | 161.8 | 5.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,441.5 | 415.0 | 5.88× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,319.5 | 11,435.3 | 5.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,063.1 | 3,565.8 | 5.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,431.0 | 411.0 | 5.91× faster |
| operator.matmul | 3 elements | 766.2 | 129.2 | 5.93× faster |
| in-place left shift | 3 elements | 861.5 | 145.0 | 5.94× faster |
| in-place right shift | 3 elements | 869.0 | 146.0 | 5.95× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,815.0 | 472.5 | 5.96× faster |
| in-place bitwise and | 3 elements | 856.5 | 143.5 | 5.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,456.5 | 411.0 | 5.98× faster |
| interp.periodic | 3 elements | 9,164.1 | 1,532.7 | 5.98× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 548.0 | 5.99× faster |
| in-place bitwise xor | 3 elements | 863.5 | 144.0 | 6.00× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,969.7 | 827.6 | 6.00× faster |
| argmin | 3 elements | 896.6 | 149.2 | 6.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 398.5 | 6.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,510.5 | 417.5 | 6.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,653.5 | 439.5 | 6.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,539.8 | 1,411.5 | 6.05× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,557.0 | 421.5 | 6.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,957.6 | 3,289.4 | 6.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,604.5 | 428.9 | 6.07× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,894.3 | 476.5 | 6.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,489.5 | 409.5 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,892.0 | 803.5 | 6.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,237.1 | 11,196.1 | 6.09× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.5 | 402.5 | 6.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,296.5 | 1,355.5 | 6.12× faster |
| hstack | 3 elements | 1,199.3 | 195.7 | 6.13× faster |
| in-place bitwise or | 3 elements | 870.5 | 142.0 | 6.13× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,654.8 | 432.4 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,322.0 | 1,354.0 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,519.5 | 409.5 | 6.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,827.5 | 781.5 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,052.0 | 815.5 | 6.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,702.5 | 597.5 | 6.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,346.0 | 377.5 | 6.21× faster |
| inner | 3 elements | 731.9 | 117.0 | 6.26× faster |
| Array method: mean | 3 elements | 1,916.3 | 303.9 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,148.5 | 1,290.0 | 6.32× faster |
| sum | 1,024 elements | 1,599.9 | 252.8 | 6.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,647.5 | 1,049.5 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,735.0 | 589.0 | 6.34× faster |
| 2D vector cross product | pre-existing rows | 451.1 | 71.0 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,539.5 | 1,029.0 | 6.36× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,220.9 | 349.3 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,570.0 | 1,346.5 | 6.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,702.0 | 423.5 | 6.38× faster |
| isclose | 1,024 elements | 17,994.7 | 2,818.6 | 6.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,921.8 | 5,773.2 | 6.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,436.5 | 380.0 | 6.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,848.0 | 1,529.3 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,283.5 | 1,284.0 | 6.45× faster |
| ones like | 3 elements | 1,059.8 | 164.0 | 6.46× faster |
| Output reuse: take | 512 × 3, float64 | 3,618.3 | 558.6 | 6.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,419.0 | 1,299.5 | 6.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,421.0 | 1,299.5 | 6.48× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,626.4 | 405.2 | 6.48× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,654.6 | 9,488.4 | 6.50× faster |
| in-place mod | 3 elements | 921.5 | 141.0 | 6.54× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,097.2 | 778.9 | 6.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,281.0 | 1,261.0 | 6.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,210.0 | 939.8 | 6.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,188.0 | 630.6 | 6.64× faster |
| ptp | 3 elements | 2,015.8 | 302.8 | 6.66× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,779.5 | 9,429.6 | 6.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,960.5 | 1,939.2 | 6.68× faster |
| Output reuse: amin | 512 × 3, float64 | 19,041.7 | 2,840.4 | 6.70× faster |
| zeros like | 1,024 elements | 1,242.9 | 184.9 | 6.72× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,811.3 | 269.3 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,800.0 | 563.0 | 6.75× faster |
| std | 1,024 elements | 11,204.8 | 1,651.7 | 6.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,253.0 | 1,066.5 | 6.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,324.5 | 341.0 | 6.82× faster |
| random.uniform | 3 elements | 1,670.2 | 243.3 | 6.86× faster |
| round | 3 elements | 930.1 | 135.0 | 6.89× faster |
| Output reuse: all | 512 × 3, float64 | 8,518.4 | 1,234.7 | 6.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,156.5 | 1,037.0 | 6.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,644.2 | 526.3 | 6.92× faster |
| remainder | 1,024 elements | 8,093.8 | 1,167.9 | 6.93× faster |
| linspace | 1,024 elements | 5,283.7 | 756.7 | 6.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,867.2 | 266.7 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,523.0 | 358.5 | 7.04× faster |
| nansum | 1,024 elements, finite/NaN | 7,073.1 | 1,005.0 | 7.04× faster |
| cumsum | 3 elements | 1,278.5 | 180.9 | 7.07× faster |
| mod | 1,024 elements | 8,310.6 | 1,169.4 | 7.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,952.0 | 413.0 | 7.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,449.8 | 202.4 | 7.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,622.9 | 4,410.4 | 7.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,484.0 | 346.0 | 7.18× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,631.5 | 2,450.0 | 7.20× faster |
| ones | 3 elements | 819.5 | 113.8 | 7.20× faster |
| isneginf | 3 elements | 1,278.9 | 176.5 | 7.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,893.5 | 399.0 | 7.25× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,401.8 | 604.7 | 7.28× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,825.3 | 248.6 | 7.34× faster |
| tile | 1,024 elements | 3,155.1 | 427.2 | 7.39× faster |
| Arguments: unique options | 512 elements | 31,712.4 | 4,285.8 | 7.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,458.5 | 1,543.5 | 7.42× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,311.0 | 577.0 | 7.47× faster |
| allclose | 1,024 elements | 19,514.2 | 2,604.8 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,410.0 | 319.0 | 7.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,593.0 | 342.5 | 7.57× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,612.6 | 212.4 | 7.59× faster |
| Output reuse: prod | 8 × 3, float64 | 1,816.4 | 239.1 | 7.60× faster |
| Output reuse: amin | 8 × 3, float64 | 2,122.4 | 278.9 | 7.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,648.1 | 216.4 | 7.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,461.0 | 322.5 | 7.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,463.0 | 322.5 | 7.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,982.5 | 386.0 | 7.73× faster |
| clip | 3 elements | 1,740.3 | 225.2 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,696.0 | 348.0 | 7.75× faster |
| indices | 2 × 2 | 2,433.5 | 314.1 | 7.75× faster |
| 2D vector dot product | pre-existing rows | 548.0 | 70.3 | 7.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,555.2 | 199.5 | 7.80× faster |
| zeros like | 3 elements | 936.2 | 120.0 | 7.80× faster |
| 3D vector dot product | pre-existing rows | 552.2 | 70.1 | 7.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,395.7 | 557.8 | 7.88× faster |
| dot | 3 elements | 553.6 | 70.1 | 7.90× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,611.0 | 2,728.0 | 7.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,923.9 | 240.9 | 7.99× faster |
| Output reuse: amax | 512 × 3, float64 | 18,996.6 | 2,375.8 | 8.00× faster |
| mean | 1,024 elements | 2,595.1 | 324.4 | 8.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,868.3 | 2,483.6 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,760.0 | 345.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,394.0 | 295.5 | 8.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,629.0 | 324.0 | 8.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,869.8 | 596.5 | 8.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,663.5 | 326.0 | 8.17× faster |
| any | 3 elements | 1,787.3 | 218.7 | 8.17× faster |
| Output reuse: amax | 8 × 3, float64 | 2,150.8 | 263.0 | 8.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,578.5 | 314.0 | 8.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,890.0 | 2,419.6 | 8.22× faster |
| unique: return index | 8 elements | 4,708.7 | 572.2 | 8.23× faster |
| diagflat | 32 elements | 4,410.7 | 535.4 | 8.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,608.1 | 194.9 | 8.25× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,581.6 | 1,038.0 | 8.27× faster |
| operator.divmod | 1,024 elements | 10,141.4 | 1,220.4 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,439.6 | 172.9 | 8.33× faster |
| prod | 3 elements | 1,253.2 | 149.8 | 8.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,622.5 | 311.0 | 8.43× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,121.0 | 3,448.0 | 8.45× faster |
| integer divmod | 1,024 elements, int64 | 10,127.0 | 1,196.9 | 8.46× faster |
| linspace: dtype=int64 | 8 samples | 5,594.3 | 660.5 | 8.47× faster |
| Output reuse: any | 8 × 3, float64 | 1,988.8 | 234.1 | 8.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,439.0 | 287.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,507.5 | 294.0 | 8.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,274.6 | 149.2 | 8.54× faster |
| diagflat | 3 elements | 3,719.0 | 433.3 | 8.58× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,900.8 | 568.3 | 8.62× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,613.8 | 183.7 | 8.78× faster |
| determinant | 3 × 3 | 2,309.2 | 261.1 | 8.84× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,821.9 | 544.5 | 8.86× faster |
| linalg.det | 3 × 3 | 2,316.4 | 261.3 | 8.86× faster |
| Output reuse: prod | 512 × 3, float64 | 8,796.4 | 984.1 | 8.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,639.5 | 1,734.0 | 9.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,669.7 | 2,159.1 | 9.11× faster |
| squared length | 3 elements | 589.7 | 64.7 | 9.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,416.6 | 2,235.5 | 9.13× faster |
| cumprod | 3 elements | 1,269.0 | 138.6 | 9.16× faster |
| linspace: dtype=float64 | 8 samples | 4,881.8 | 531.8 | 9.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,815.1 | 2,141.0 | 9.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,068.0 | 3,026.5 | 9.27× faster |
| 3D vector squared length | pre-existing rows | 604.0 | 64.9 | 9.31× faster |
| 2D vector squared length | pre-existing rows | 605.4 | 65.0 | 9.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,258.5 | 1,638.0 | 9.32× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,296.0 | 1,641.5 | 9.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,896.1 | 523.3 | 9.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,283.5 | 1,615.5 | 9.46× faster |
| linspace: dtype=bool | 8 samples | 5,293.9 | 558.5 | 9.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,293.5 | 1,607.0 | 9.52× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,127.1 | 958.5 | 9.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,648.0 | 593.1 | 9.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,846.1 | 192.6 | 9.59× faster |
| isposinf | 3 elements | 1,645.3 | 169.6 | 9.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,950.5 | 2,759.5 | 9.77× faster |
| any | 1,024 elements | 2,165.2 | 218.1 | 9.93× faster |
| linspace: endpoint=False | 8 samples | 3,907.4 | 391.7 | 9.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,268.0 | 1,525.5 | 10.01× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,806.8 | 177.9 | 10.16× faster |
| linspace: retstep=True | 8 samples | 4,396.5 | 418.5 | 10.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,609.9 | 152.0 | 10.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,032.1 | 190.4 | 10.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,275.0 | 1,133.5 | 10.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,302.5 | 1,128.5 | 10.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,188.5 | 1,102.0 | 11.06× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,971.0 | 267.9 | 11.09× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,900.7 | 260.4 | 11.14× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,218.9 | 555.7 | 11.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,834.6 | 342.1 | 11.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,518.2 | 5,384.6 | 11.24× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,016.4 | 267.9 | 11.26× faster |
| unravel index | 1,024 elements | 15,460.8 | 1,366.8 | 11.31× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,852.9 | 340.3 | 11.32× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,510.8 | 5,344.1 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,257.0 | 1,069.0 | 11.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,419.4 | 5,335.0 | 11.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,118.5 | 1,132.5 | 11.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,266.9 | 5,407.0 | 11.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,626.0 | 5,392.7 | 11.80× faster |
| amax | 3 elements | 1,284.1 | 108.4 | 11.85× faster |
| sum | 3 elements | 1,317.6 | 111.1 | 11.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,910.7 | 5,371.3 | 11.90× faster |
| mean | 3 elements | 2,171.8 | 181.8 | 11.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,897.0 | 5,329.5 | 11.99× faster |
| amin | 3 elements | 1,306.4 | 108.4 | 12.05× faster |
| integer remainder | 1,024 elements, int64 | 8,428.2 | 697.6 | 12.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,077.0 | 1,081.0 | 12.10× faster |
| nansum | 3 elements, finite/NaN | 3,526.6 | 289.1 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,082.0 | 1,061.0 | 12.33× faster |
| integer mod | 1,024 elements, int64 | 8,431.2 | 680.2 | 12.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,253.0 | 1,065.5 | 12.44× faster |
| roll | 1,024 elements | 6,160.1 | 494.7 | 12.45× faster |
| argwhere | 3 elements | 1,887.4 | 148.0 | 12.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,737.8 | 21,268.5 | 12.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,437.3 | 653.1 | 12.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,663.9 | 1,201.5 | 13.04× faster |
| tile | 3 elements | 2,528.8 | 193.0 | 13.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,338.5 | 2,161.0 | 13.11× faster |
| Output reuse: any | 512 × 3, float64 | 7,533.6 | 568.9 | 13.24× faster |
| integer floor divide | 1,024 elements, int64 | 8,348.6 | 630.0 | 13.25× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,407.0 | 1,973.5 | 13.38× faster |
| 3D vector length (norm) | pre-existing rows | 1,065.9 | 78.8 | 13.53× faster |
| operator.floordiv | 1,024 elements | 8,377.4 | 617.7 | 13.56× faster |
| unique: axis=0, return counts | 512 × 2 | 194,825.0 | 14,337.3 | 13.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,247.1 | 5,299.5 | 13.63× faster |
| distance | 3 elements | 1,584.9 | 114.9 | 13.79× faster |
| linalg.norm | 3 elements | 1,084.4 | 78.4 | 13.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,005.8 | 4,548.2 | 13.85× faster |
| 3D vector distance | pre-existing rows | 1,604.9 | 114.9 | 13.97× faster |
| 2D vector length (norm) | pre-existing rows | 1,085.4 | 77.7 | 13.97× faster |
| 2D vector distance | pre-existing rows | 1,584.7 | 113.4 | 13.97× faster |
| 3D vector squared distance | pre-existing rows | 1,039.5 | 73.6 | 14.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,014.0 | 354.5 | 14.14× faster |
| squared distance | 3 elements | 1,039.4 | 73.2 | 14.20× faster |
| all | 3 elements | 1,749.4 | 123.1 | 14.21× faster |
| random.seed | seed value | 1,384.2 | 97.4 | 14.21× faster |
| Output reuse: mean | 8 × 3, float64 | 3,861.8 | 270.8 | 14.26× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,388.5 | 4,491.3 | 14.34× faster |
| 2D vector squared distance | pre-existing rows | 1,042.2 | 72.6 | 14.36× faster |
| unique: axis=0, return index | 512 × 2 | 204,814.0 | 14,244.8 | 14.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,965.8 | 200.6 | 14.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,796.0 | 1,940.0 | 14.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,751.5 | 1,931.0 | 14.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,610.0 | 776.0 | 14.96× faster |
| normalize | 3 elements | 1,815.8 | 121.3 | 14.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,395.4 | 4,563.1 | 14.99× faster |
| random.randint | 3 elements | 4,200.7 | 280.0 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,707.5 | 771.0 | 15.18× faster |
| 3D vector normalization | pre-existing rows | 1,860.4 | 121.6 | 15.30× faster |
| roll | 3 elements | 5,629.4 | 367.7 | 15.31× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,159.0 | 4,491.0 | 15.40× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,555.2 | 165.8 | 15.41× faster |
| 2D vector normalization | pre-existing rows | 1,849.8 | 120.0 | 15.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,614.5 | 14,722.5 | 15.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,855.0 | 306.0 | 15.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,860.5 | 242.0 | 15.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,780.0 | 736.5 | 15.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,675.1 | 3,851.1 | 16.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,942.0 | 739.5 | 16.15× faster |
| linspace | 3 elements | 4,178.6 | 255.5 | 16.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,413.5 | 757.0 | 16.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,386.0 | 746.0 | 16.60× faster |
| unique | 1,024 elements | 10,126.6 | 598.3 | 16.93× faster |
| Output reuse: std | 8 × 3, float64 | 10,142.3 | 594.0 | 17.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,151.5 | 243.0 | 17.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,555.7 | 3,596.0 | 17.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,767.5 | 3,608.2 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,556.5 | 731.5 | 17.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,986.5 | 232.0 | 17.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,517.3 | 842.4 | 17.23× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,162.0 | 183.2 | 17.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,632.5 | 728.0 | 17.35× faster |
| Output reuse: var | 8 × 3, float64 | 9,596.9 | 549.3 | 17.47× faster |
| Arguments: unique equal nan | 8 elements | 8,335.0 | 474.8 | 17.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,236.5 | 3,535.8 | 17.60× faster |
| unique: return counts | 8 elements | 8,991.0 | 499.3 | 18.01× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,719.5 | 262.0 | 18.01× faster |
| nanmax | 3 elements, finite/NaN | 2,506.1 | 135.5 | 18.50× faster |
| nanmin | 3 elements, finite/NaN | 2,544.6 | 135.1 | 18.83× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,274.0 | 2,998.1 | 19.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,724.0 | 534.0 | 20.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,312.0 | 1,185.0 | 20.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,252.0 | 538.5 | 20.90× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,925.0 | 1,153.5 | 21.61× faster |
| Array protocol: contains | 3 int64 elements | 1,466.1 | 67.8 | 21.62× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,313.3 | 476.6 | 21.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,871.5 | 497.5 | 21.85× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,929.3 | 820.1 | 21.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,206.0 | 511.5 | 21.91× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,692.0 | 471.6 | 22.67× faster |
| Arguments: unique options | 8 elements | 17,813.7 | 781.7 | 22.79× faster |
| Arguments: var correction | 8 × 3, float64 | 9,956.8 | 435.0 | 22.89× faster |
| Arguments: std correction | 8 × 3, float64 | 10,441.7 | 433.9 | 24.06× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,042.7 | 411.9 | 24.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,496.3 | 425.7 | 24.66× faster |
| unique | 3 elements | 6,948.0 | 274.5 | 25.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,267.0 | 484.5 | 25.32× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,502.0 | 493.0 | 25.36× faster |
| in-place mod | 1,024 elements | 9,079.0 | 344.5 | 26.35× faster |
| isclose | 3 elements | 13,581.0 | 509.1 | 26.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,345.3 | 2,122.4 | 27.02× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,944.5 | 513.0 | 27.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,956.5 | 504.0 | 27.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,655.4 | 2,080.4 | 27.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,722.1 | 2,033.6 | 28.88× faster |
| std | 3 elements | 9,436.6 | 290.5 | 32.48× faster |
| allclose | 3 elements | 15,410.5 | 350.7 | 43.94× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,034.2 | 889.7 | 47.25× faster |
| unique: axis=0, return index | 8 × 2 | 32,417.6 | 647.4 | 50.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,882.5 | 891.8 | 57.06× faster |
| unique: axis=0, return counts | 8 × 2 | 38,915.4 | 663.2 | 58.68× faster |
| 3D vector cross product | pre-existing rows | 14,660.5 | 127.2 | 115.26× faster |
| cross | 3 elements | 14,646.0 | 126.7 | 115.60× faster |
| Array protocol: repr | 3 int64 elements | 19,613.4 | 104.1 | 188.41× faster |
| coplanar | 4 points | 20,388.4 | 65.8 | 309.85× faster |
| coplanar | 1,024 points | 1,118,707.0 | 2,324.5 | 481.27× faster |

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
