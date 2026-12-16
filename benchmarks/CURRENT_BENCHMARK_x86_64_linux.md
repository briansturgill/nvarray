# nvarray full benchmark (x86_64, linux)

**2026-12-16 03:03 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.83× faster** · Average nvarray vs NumPy: **4.80× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.2 | 87.3 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 87.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.8 | 87.4 | 1.06× slower |
| minimum **NumPy wins** | 1,024 elements | 685.8 | 721.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 87.2 | 1.05× slower |
| unique **NumPy wins** | 1,024 elements | 10,348.2 | 10,860.7 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,685.0 | 18,445.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 47.2 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 46.9 | 46.9 | same speed |
| Output reuse: arctan | 8 × 3, float64 | 518.7 | 514.4 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 211.8 | 209.1 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,594.6 | 22,072.3 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,038.0 | 24,324.7 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,295.0 | 27,405.5 | 1.03× faster |
| divmod | 1,024 elements | 10,184.3 | 9,833.8 | 1.04× faster |
| pow | 1,024 elements | 16,903.1 | 16,315.6 | 1.04× faster |
| Output reuse: arcsin | 8 × 3, float64 | 532.9 | 514.1 | 1.04× faster |
| power | 1,024 elements | 16,904.0 | 16,307.4 | 1.04× faster |
| linalg.norm | 1,024 elements | 1,211.3 | 1,156.1 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,755.1 | 67,130.4 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,463.7 | 60,143.0 | 1.06× faster |
| integer negative | 1,024 elements, int64 | 538.0 | 508.9 | 1.06× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,585.6 | 16,613.1 | 1.06× faster |
| trunc | 1,024 elements | 636.9 | 599.6 | 1.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,767.7 | 3,543.2 | 1.06× faster |
| in-place mod | 1,024 elements | 9,038.0 | 8,442.5 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,761.7 | 12,770.2 | 1.08× faster |
| Array method: tolist | 3 elements | 124.9 | 115.9 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,694.0 | 20,008.5 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.4 | 129.2 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,707.1 | 2,486.2 | 1.09× faster |
| normalize | 1,024 elements | 2,736.4 | 2,508.9 | 1.09× faster |
| Output reuse: trunc | 512 × 3, float64 | 773.4 | 706.9 | 1.09× faster |
| multiply | 1,024 elements | 713.1 | 648.0 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 880.0 | 793.0 | 1.11× faster |
| mod | 1,024 elements | 8,059.9 | 7,254.6 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,419.6 | 7,559.5 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,464.6 | 7,564.8 | 1.12× faster |
| integer mod | 1,024 elements, int64 | 8,462.0 | 7,561.5 | 1.12× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,371.5 | 2,118.1 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 121.8 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.8 | 120.4 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 870.0 | 768.5 | 1.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 858.2 | 757.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 138.8 | 121.8 | 1.14× faster |
| square | 1,024 elements | 630.6 | 552.1 | 1.14× faster |
| integer operator.negative | 1,024 elements, int64 | 576.7 | 504.7 | 1.14× faster |
| power | 3 elements | 422.8 | 369.6 | 1.14× faster |
| floor divide | 1,024 elements | 9,021.0 | 7,871.8 | 1.15× faster |
| pow | 3 elements | 423.7 | 369.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 286.9 | 249.6 | 1.15× faster |
| Array method: transpose | 3 elements | 239.1 | 206.1 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.3 | 151.9 | 1.16× faster |
| fmin | 1,024 elements | 718.9 | 618.4 | 1.16× faster |
| remainder | 1,024 elements | 8,446.0 | 7,254.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 237.2 | 203.4 | 1.17× faster |
| fmin.different | 1,024 elements | 672.9 | 576.6 | 1.17× faster |
| fmax | 1,024 elements | 723.4 | 619.2 | 1.17× faster |
| maximum | 1,024 elements | 675.3 | 576.2 | 1.17× faster |
| in-place power | 1,024 elements | 759.5 | 644.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 143.9 | 122.0 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,589.6 | 1,347.2 | 1.18× faster |
| Array method: reshape | 1,024 elements | 208.6 | 176.5 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 409.1 | 344.3 | 1.19× faster |
| remainder | 3 elements | 400.7 | 334.2 | 1.20× faster |
| mod | 3 elements | 401.1 | 334.3 | 1.20× faster |
| Output reuse: signbit | 512 × 3, float64 | 612.6 | 509.5 | 1.20× faster |
| Array method: tobytes | 3 elements | 106.6 | 88.6 | 1.20× faster |
| trunc | 3 elements | 375.3 | 310.6 | 1.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,845.5 | 1,514.5 | 1.22× faster |
| square | 3 elements | 373.0 | 304.9 | 1.22× faster |
| isnan | 1,024 elements | 583.8 | 473.7 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.2 | 632.7 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,100.5 | 2,488.6 | 1.25× faster |
| logical xor | 1,024 elements | 1,611.7 | 1,289.4 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,250.0 | 2,587.5 | 1.26× faster |
| Array method: astype | 1,024 elements | 807.4 | 641.1 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.3 | 1,119.6 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,087.6 | 860.0 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,001.3 | 45,571.8 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,513.1 | 9,820.1 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,715.2 | 50,720.9 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,314.9 | 1,026.0 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,013.5 | 790.8 | 1.28× faster |
| logical not | 1,024 elements | 1,078.1 | 837.8 | 1.29× faster |
| around.decimals | 1,024 elements | 3,673.6 | 2,854.7 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,388.0 | 2,629.0 | 1.29× faster |
| round.decimals | 1,024 elements | 3,689.7 | 2,853.9 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,658.9 | 9,753.9 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,821.1 | 9,871.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 931.0 | 716.5 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,625.0 | 2,788.0 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,265.3 | 971.1 | 1.30× faster |
| Output reuse: square | 8 × 3, float64 | 394.8 | 301.9 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,679.0 | 2,811.5 | 1.31× faster |
| floor divide | 3 elements | 406.5 | 310.2 | 1.31× faster |
| Output reuse: floor | 512 × 3, float64 | 763.9 | 580.0 | 1.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 929.0 | 704.0 | 1.32× faster |
| signbit | 1,024 elements | 535.8 | 405.8 | 1.32× faster |
| Array method: prod | 1,024 elements | 1,689.9 | 1,279.0 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 395.4 | 298.5 | 1.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,486.5 | 3,385.0 | 1.33× faster |
| Output reuse: add | 512 × 3, float64 | 922.7 | 692.6 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 779.3 | 583.9 | 1.33× faster |
| Output reuse: divide | 512 × 3, float64 | 1,421.2 | 1,064.8 | 1.33× faster |
| Output reuse: ceil | 512 × 3, float64 | 778.0 | 580.3 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.7 | 115.8 | 1.34× faster |
| true divide | 1,024 elements | 956.7 | 711.3 | 1.35× faster |
| divide | 1,024 elements | 955.6 | 710.4 | 1.35× faster |
| sign | 1,024 elements | 1,202.0 | 892.6 | 1.35× faster |
| Array method: reshape | 3 elements | 207.9 | 154.1 | 1.35× faster |
| integer absolute | 1,024 elements, int64 | 606.8 | 446.7 | 1.36× faster |
| sqrt | 1,024 elements | 1,167.8 | 858.2 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.8 | 115.9 | 1.36× faster |
| integer abs | 1,024 elements, int64 | 608.5 | 446.5 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,108.0 | 2,989.5 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,314.5 | 6,044.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,442.2 | 1,047.4 | 1.38× faster |
| Output reuse: arccos | 8 × 3, float64 | 531.4 | 384.6 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,685.0 | 2,665.0 | 1.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 640.3 | 462.7 | 1.38× faster |
| integer multiply | 1,024 elements, int64 | 758.1 | 547.8 | 1.38× faster |
| Output reuse: floor divide | 8 × 3, float64 | 793.6 | 572.8 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 712.2 | 511.3 | 1.39× faster |
| isfinite | 1,024 elements | 606.6 | 431.3 | 1.41× faster |
| hypot | 1,024 elements | 9,092.7 | 6,457.1 | 1.41× faster |
| Output reuse: cos | 8 × 3, float64 | 531.1 | 376.6 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 718.5 | 1.42× faster |
| Output reuse: power | 8 × 3, float64 | 976.4 | 689.7 | 1.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,044.4 | 736.4 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 967.5 | 681.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,624.0 | 6,065.5 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,653.0 | 1,162.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 793.2 | 556.2 | 1.43× faster |
| frombuffer.writable | 1,024 elements | 236.9 | 165.6 | 1.43× faster |
| ceil | 1,024 elements | 617.0 | 429.9 | 1.44× faster |
| squeeze | 1 × 3 | 288.5 | 200.7 | 1.44× faster |
| frombuffer.writable | 3 elements | 237.9 | 165.3 | 1.44× faster |
| Output reuse: tan | 8 × 3, float64 | 552.3 | 382.7 | 1.44× faster |
| Output reuse: abs | 512 × 3, float64 | 785.5 | 544.1 | 1.44× faster |
| floor | 1,024 elements | 610.7 | 422.1 | 1.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 638.0 | 440.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,470.0 | 3,085.5 | 1.45× faster |
| Array method: ravel | 1,024 elements | 139.7 | 96.2 | 1.45× faster |
| Array method: ravel | 3 elements | 139.9 | 96.2 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,744.0 | 2,566.5 | 1.46× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,103.5 | 752.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,271.0 | 2,901.0 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 549.3 | 372.4 | 1.48× faster |
| atleast 1d | 1,024 elements | 243.0 | 164.5 | 1.48× faster |
| Output reuse: isinf | 512 × 3, float64 | 672.3 | 454.9 | 1.48× faster |
| atleast 1d | 3 elements | 243.7 | 164.6 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,835.5 | 2,588.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,643.0 | 3,124.5 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,287.0 | 866.0 | 1.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,664.0 | 17,218.1 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,639.7 | 17,186.8 | 1.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 773.0 | 518.1 | 1.49× faster |
| subtract | 1,024 elements | 703.9 | 471.4 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 673.5 | 451.0 | 1.49× faster |
| float64 | scalar 3 | 134.1 | 89.6 | 1.50× faster |
| integer maximum | 1,024 elements, int64 | 801.6 | 534.9 | 1.50× faster |
| sqrt out | 512 elements | 784.9 | 523.4 | 1.50× faster |
| float64 | scalar 1,024 | 135.4 | 90.2 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,407.0 | 936.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,018.9 | 677.6 | 1.50× faster |
| add | 1,024 elements | 738.8 | 490.6 | 1.51× faster |
| frombuffer | 3 elements | 247.7 | 163.8 | 1.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,153.6 | 17,289.4 | 1.51× faster |
| frombuffer | 1,024 elements | 247.8 | 163.4 | 1.52× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,813.3 | 2,505.6 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 471.2 | 308.3 | 1.53× faster |
| iterable | 3 elements | 128.7 | 84.1 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,365.5 | 1,544.7 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,036.0 | 2,635.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,268.0 | 5,381.0 | 1.54× faster |
| Output reuse: isfinite | 512 × 3, float64 | 690.1 | 449.0 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.6 | 302.0 | 1.55× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,485.6 | 1,608.1 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,114.0 | 2,658.5 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,389.9 | 1,544.0 | 1.55× faster |
| arange | 1,024 elements | 660.8 | 425.7 | 1.55× faster |
| iterable | 1,024 elements | 129.2 | 83.2 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,427.0 | 3,486.7 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,386.0 | 890.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,203.0 | 1,414.5 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,835.0 | 1,176.5 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,893.0 | 3,133.5 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 509.0 | 325.5 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,527.5 | 5,430.5 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,557.0 | 13,055.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,158.0 | 2,634.0 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,436.6 | 1,537.9 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 508.9 | 320.5 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 692.8 | 436.2 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,181.3 | 742.7 | 1.59× faster |
| zeros | 3 elements | 169.6 | 106.6 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,021.5 | 3,148.0 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 932.8 | 584.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 926.3 | 579.4 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.4 | 240.8 | 1.60× faster |
| isinf | 1,024 elements | 585.6 | 364.5 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,494.5 | 923.0 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 409.3 | 252.3 | 1.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,260.0 | 2,625.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,050.8 | 644.9 | 1.63× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,614.0 | 990.0 | 1.63× faster |
| empty | 3 elements | 167.5 | 102.5 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,527.5 | 934.5 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,356.0 | 829.0 | 1.64× faster |
| repeat | 1,024 elements | 2,868.9 | 1,753.2 | 1.64× faster |
| nvarray | 3 elements | 169.7 | 103.5 | 1.64× faster |
| where(condition): 1d | 8 elements | 370.8 | 225.9 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,592.0 | 12,545.0 | 1.64× faster |
| log | 1,024 elements | 6,071.5 | 3,694.6 | 1.64× faster |
| in-place floor divide | 1,024 elements | 1,970.5 | 1,199.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,401.4 | 2,068.8 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,254.5 | 13,520.5 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.0 | 808.5 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,728.5 | 4,077.0 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,418.5 | 2,065.0 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 872.9 | 526.2 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,336.0 | 13,457.0 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,812.0 | 5,292.5 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,791.0 | 4,076.5 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,358.5 | 814.5 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,336.0 | 801.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,281.0 | 768.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,142.0 | 10,242.5 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,338.0 | 799.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 954.0 | 568.5 | 1.68× faster |
| flip | 1,024 elements | 434.8 | 259.1 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,459.5 | 2,657.0 | 1.68× faster |
| flip | 3 elements | 434.3 | 258.1 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,077.0 | 13,105.0 | 1.68× faster |
| zeros | 1,024 elements | 315.7 | 187.1 | 1.69× faster |
| copysign | 1,024 elements | 1,248.4 | 738.4 | 1.69× faster |
| logical or | 1,024 elements | 1,612.5 | 952.3 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,086.0 | 5,363.5 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,331.0 | 785.5 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,677.5 | 11,009.0 | 1.70× faster |
| ndim | 3 elements | 182.8 | 107.7 | 1.70× faster |
| less equal | 1,024 elements | 581.5 | 342.4 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,030.0 | 12,969.5 | 1.70× faster |
| array | 3 elements | 319.1 | 187.7 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 735.7 | 432.3 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,597.5 | 938.5 | 1.70× faster |
| ndim | 1,024 elements | 182.5 | 107.2 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,952.5 | 5,257.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,997.5 | 12,323.5 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,134.3 | 1,252.4 | 1.70× faster |
| equal | 1,024 elements | 582.5 | 341.8 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 730.0 | 428.3 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,585.5 | 929.0 | 1.71× faster |
| nvarray | 1,024 elements | 293.9 | 172.2 | 1.71× faster |
| indices | 32 × 32 | 3,163.0 | 1,844.9 | 1.71× faster |
| random.rand | 1,024 elements | 6,223.4 | 3,626.3 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,437.5 | 11,319.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,914.5 | 1,696.0 | 1.72× faster |
| exp | 1,024 elements | 5,987.3 | 3,481.1 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,387.5 | 12,986.5 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,483.5 | 11,286.0 | 1.73× faster |
| integer add | 1,024 elements, int64 | 690.3 | 399.7 | 1.73× faster |
| copysign | 3 elements | 401.6 | 231.6 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,466.1 | 1,419.8 | 1.74× faster |
| var | 1,024 elements | 10,178.8 | 5,844.1 | 1.74× faster |
| diagonal | 32 × 32 | 617.0 | 353.9 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,665.2 | 4,965.2 | 1.75× faster |
| greater equal | 1,024 elements | 555.0 | 317.1 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,223.5 | 698.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,868.0 | 2,768.0 | 1.76× faster |
| diagonal | 1 × 3 | 624.9 | 355.3 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,911.5 | 2,789.0 | 1.76× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 951.5 | 540.0 | 1.76× faster |
| not equal | 1,024 elements | 554.9 | 313.8 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,958.0 | 9,563.0 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,465.5 | 825.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,186.0 | 10,786.5 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 795.0 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 935.9 | 524.3 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,212.0 | 678.5 | 1.79× faster |
| greater | 1,024 elements | 565.2 | 316.2 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 938.6 | 524.3 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,438.5 | 803.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,889.0 | 2,170.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,105.8 | 616.9 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,030.5 | 11,709.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 435.0 | 242.1 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,489.0 | 827.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,262.5 | 1,813.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,759.0 | 2,087.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.5 | 788.5 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 543.6 | 301.4 | 1.80× faster |
| bincount | 3 elements | 353.3 | 195.7 | 1.81× faster |
| size | 1,024 elements | 218.1 | 120.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,679.5 | 2,578.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,107.0 | 2,810.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.8 | 313.9 | 1.82× faster |
| fabs | 3 elements | 361.1 | 198.3 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,053.0 | 1,676.5 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 983.5 | 540.0 | 1.82× faster |
| size | 3 elements | 218.1 | 119.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,734.5 | 2,049.0 | 1.82× faster |
| fmax | 3 elements | 433.0 | 237.5 | 1.82× faster |
| empty | 1,024 elements | 217.4 | 119.2 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,485.5 | 12,327.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,770.5 | 4,796.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,619.5 | 2,523.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.5 | 783.0 | 1.83× faster |
| Array method: min | 1,024 elements | 738.4 | 403.3 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,833.0 | 9,191.5 | 1.83× faster |
| add | 3 elements | 391.4 | 213.7 | 1.83× faster |
| less | 1,024 elements | 582.0 | 317.6 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,440.0 | 2,422.5 | 1.83× faster |
| Array method: max | 1,024 elements | 739.1 | 401.6 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,746.0 | 11,805.0 | 1.84× faster |
| atleast 2d | 1,024 elements | 464.9 | 251.9 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,067.5 | 2,741.5 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,764.0 | 2,032.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,014.0 | 4,859.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,674.0 | 12,207.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,293.5 | 1,772.5 | 1.86× faster |
| bitwise xor | 1,024 elements | 685.3 | 368.8 | 1.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 694.0 | 373.0 | 1.86× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,042.0 | 560.0 | 1.86× faster |
| sinh | 3 elements | 397.1 | 213.4 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 595.3 | 319.8 | 1.86× faster |
| var | 3 elements | 8,576.5 | 4,605.7 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,447.5 | 9,369.5 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 450.2 | 241.5 | 1.86× faster |
| Output reuse: expm1 | 8 × 3, float64 | 556.5 | 298.5 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 456.9 | 245.0 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 720.2 | 386.0 | 1.87× faster |
| atleast 2d | 3 elements | 470.3 | 252.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 409.6 | 219.4 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 2,967.1 | 1,587.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,301.5 | 2,836.0 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,045.0 | 559.0 | 1.87× faster |
| Array method: all | 1,024 elements | 1,280.8 | 684.9 | 1.87× faster |
| rint | 1,024 elements | 621.9 | 332.4 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,897.5 | 2,617.0 | 1.87× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,966.0 | 1,049.8 | 1.87× faster |
| fmin | 3 elements | 445.8 | 237.9 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 520.1 | 277.0 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 685.9 | 365.3 | 1.88× faster |
| fromiter | 3 elements | 549.7 | 292.7 | 1.88× faster |
| Array method: copy | 3 elements | 243.1 | 129.4 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,317.5 | 700.5 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,123.5 | 596.5 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,116.0 | 592.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,129.0 | 598.5 | 1.89× faster |
| arcsinh | 3 elements | 412.4 | 218.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,239.0 | 9,128.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,313.5 | 9,689.0 | 1.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 388.8 | 205.5 | 1.89× faster |
| multiply | 3 elements | 380.1 | 200.8 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,933.0 | 2,075.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,015.0 | 2,645.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,438.0 | 2,868.0 | 1.90× faster |
| Array method: flatten | 3 elements | 248.1 | 130.8 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,121.0 | 2,697.0 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 706.5 | 372.0 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,144.5 | 2,180.0 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,827.5 | 2,012.5 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,333.5 | 701.0 | 1.90× faster |
| subtract | 3 elements | 380.6 | 199.9 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,257.5 | 2,234.5 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,103.5 | 579.0 | 1.91× faster |
| column stack | 1,024 elements | 2,731.3 | 1,432.8 | 1.91× faster |
| concatenate | 1,024 elements | 1,066.8 | 559.6 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,021.5 | 2,630.0 | 1.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 720.0 | 376.8 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,450.5 | 11,214.5 | 1.91× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,270.5 | 1,186.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,459.5 | 1,807.0 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,847.5 | 2,009.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,038.0 | 2,629.5 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,759.5 | 1,440.0 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 770.9 | 402.2 | 1.92× faster |
| negative | 1,024 elements | 573.6 | 299.1 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,623.0 | 2,927.0 | 1.92× faster |
| Output reuse: add | 8 × 3, float64 | 607.0 | 315.8 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,115.0 | 579.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,372.0 | 1,750.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,704.0 | 884.0 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,640.1 | 2,404.7 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,046.5 | 2,607.5 | 1.94× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,362.5 | 703.5 | 1.94× faster |
| degrees | 3 elements | 333.3 | 172.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,559.0 | 9,571.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,020.5 | 2,073.0 | 1.94× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.5 | 578.0 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,242.0 | 1,154.5 | 1.94× faster |
| empty like | 3 elements | 305.5 | 157.3 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,550.0 | 2,339.5 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.0 | 571.0 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,979.0 | 2,556.5 | 1.95× faster |
| searchsorted | 1,024 elements | 13,620.2 | 6,988.7 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,091.0 | 2,097.5 | 1.95× faster |
| rint | 3 elements | 361.3 | 185.1 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,140.0 | 584.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 652.4 | 334.2 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 679.8 | 348.0 | 1.95× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,352.0 | 691.5 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 285.9 | 146.2 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,169.0 | 2,643.0 | 1.96× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,491.0 | 762.0 | 1.96× faster |
| Output reuse: greater equal | 512 × 3, float64 | 820.2 | 419.0 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.5 | 565.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,155.0 | 2,630.5 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,539.0 | 2,826.0 | 1.96× faster |
| Output reuse: multiply | 8 × 3, float64 | 604.7 | 308.3 | 1.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 604.9 | 308.0 | 1.96× faster |
| log10 | 3 elements | 383.4 | 194.9 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,258.5 | 3,688.5 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 700.6 | 355.4 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,796.5 | 11,056.5 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 433.0 | 219.5 | 1.97× faster |
| bitwise and | 1,024 elements | 705.5 | 357.3 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,406.0 | 1,724.5 | 1.98× faster |
| Output reuse: log10 | 8 × 3, float64 | 598.0 | 302.7 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 701.6 | 355.1 | 1.98× faster |
| expm1 | 3 elements | 376.9 | 190.7 | 1.98× faster |
| prod | 1,024 elements | 2,354.6 | 1,190.2 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,025.5 | 2,540.0 | 1.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,931.0 | 1,481.0 | 1.98× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,172.0 | 2,108.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,221.0 | 1,625.0 | 1.98× faster |
| bitwise or | 1,024 elements | 705.0 | 355.5 | 1.98× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.0 | 580.0 | 1.98× faster |
| log1p | 3 elements | 385.2 | 194.1 | 1.98× faster |
| Output reuse: greater | 512 × 3, float64 | 827.0 | 415.8 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,311.5 | 659.0 | 1.99× faster |
| sin out | 8 elements | 435.1 | 218.4 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,383.5 | 694.3 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,290.5 | 647.5 | 1.99× faster |
| abs | 1,024 elements | 593.4 | 297.4 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 634.5 | 317.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,581.0 | 3,783.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,554.5 | 2,771.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,139.0 | 568.0 | 2.01× faster |
| deg2rad | 3 elements | 338.5 | 168.7 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,764.0 | 13,337.4 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,716.0 | 2,350.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,723.0 | 2,851.5 | 2.01× faster |
| log2 | 3 elements | 377.0 | 187.6 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,137.0 | 2,058.5 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,757.0 | 2,364.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,371.0 | 1,675.5 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 462.0 | 229.0 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 705.5 | 349.0 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 667.5 | 329.9 | 2.02× faster |
| integer less | 1,024 elements, int64 | 666.5 | 329.3 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,257.5 | 1,609.0 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,189.5 | 587.5 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,383.6 | 683.0 | 2.03× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,713.5 | 5,780.5 | 2.03× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 704.0 | 347.3 | 2.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,974.0 | 1,467.0 | 2.03× faster |
| log | 3 elements | 371.9 | 183.4 | 2.03× faster |
| operator.divmod | 3 elements | 959.9 | 473.2 | 2.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,047.0 | 516.0 | 2.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.5 | 528.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,429.5 | 1,689.5 | 2.03× faster |
| logical xor | 3 elements | 387.6 | 190.6 | 2.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,051.5 | 517.0 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,151.5 | 566.0 | 2.03× faster |
| radians | 3 elements | 340.3 | 167.1 | 2.04× faster |
| arcsin | 3 elements | 374.0 | 183.5 | 2.04× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,291.1 | 1,123.6 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,168.5 | 573.0 | 2.04× faster |
| rad2deg | 3 elements | 341.6 | 167.4 | 2.04× faster |
| empty like | 1,024 elements | 319.0 | 156.3 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,519.0 | 2,702.0 | 2.04× faster |
| 3D vector addition | pre-existing rows | 405.1 | 198.3 | 2.04× faster |
| absolute | 1,024 elements | 608.2 | 297.6 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 672.5 | 329.0 | 2.04× faster |
| 2D vector addition | pre-existing rows | 405.0 | 198.1 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,689.0 | 1,804.0 | 2.04× faster |
| arctan2 | 3 elements | 417.1 | 203.9 | 2.05× faster |
| cumprod | 1,024 elements | 5,182.6 | 2,533.2 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,870.0 | 1,402.5 | 2.05× faster |
| exp | 3 elements | 374.8 | 183.1 | 2.05× faster |
| integer greater equal | 1,024 elements, int64 | 672.0 | 328.2 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,774.5 | 2,820.0 | 2.05× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 454.0 | 221.5 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,808.0 | 1,857.0 | 2.05× faster |
| fmin.different | 3 elements | 406.4 | 198.1 | 2.05× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 463.0 | 225.5 | 2.05× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 459.0 | 223.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,348.0 | 1,630.0 | 2.05× faster |
| arctan | 3 elements | 374.6 | 182.2 | 2.06× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,173.5 | 570.5 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,025.5 | 498.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,334.5 | 11,802.5 | 2.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,505.7 | 6,062.2 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,939.5 | 3,360.5 | 2.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.0 | 577.5 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,576.0 | 2,688.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,763.5 | 12,408.5 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,602.0 | 771.0 | 2.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.0 | 574.0 | 2.08× faster |
| signbit | 3 elements | 365.1 | 175.3 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,202.0 | 577.0 | 2.08× faster |
| random.uniform | 1,024 elements | 7,784.8 | 3,734.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,357.5 | 2,567.5 | 2.09× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,233.0 | 1,548.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,538.0 | 2,173.5 | 2.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,202.0 | 575.0 | 2.09× faster |
| Array method: flatten | 1,024 elements | 417.5 | 199.7 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,179.0 | 1,520.5 | 2.09× faster |
| arange | 3 elements | 354.4 | 169.5 | 2.09× faster |
| interp.periodic | 1,024 elements | 38,241.5 | 18,284.0 | 2.09× faster |
| logical or | 3 elements | 391.0 | 186.9 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,410.0 | 8,798.5 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,609.0 | 768.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,509.5 | 1,672.5 | 2.10× faster |
| integer divmod | 3 elements, int64 | 939.6 | 447.4 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 460.0 | 219.0 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 553.5 | 263.3 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,247.0 | 593.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,357.5 | 2,546.5 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,208.0 | 1,524.0 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,268.0 | 1,552.5 | 2.10× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 533.1 | 253.1 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.5 | 578.5 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,190.0 | 564.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,881.5 | 8,956.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,928.0 | 12,298.0 | 2.11× faster |
| operator.xor | 1,024 elements | 763.9 | 362.0 | 2.11× faster |
| right shift | 1,024 elements | 749.4 | 355.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,911.0 | 1,852.5 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,946.5 | 2,342.5 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,037.5 | 490.5 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 692.1 | 327.1 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,053.0 | 497.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,169.0 | 1,497.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,167.5 | 551.5 | 2.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.3 | 193.7 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,009.0 | 10,817.0 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.5 | 572.5 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,759.0 | 1,766.0 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,960.5 | 11,719.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,443.5 | 2,086.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,259.5 | 1,527.5 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,105.5 | 8,483.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,427.0 | 2,073.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,349.5 | 2,037.0 | 2.14× faster |
| argmax | 1,024 elements | 1,087.8 | 509.1 | 2.14× faster |
| divide | 3 elements | 373.4 | 174.7 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,179.0 | 551.5 | 2.14× faster |
| 2D vector component-wise multiplication | pre-existing rows | 412.8 | 192.9 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,311.5 | 3,881.0 | 2.14× faster |
| integer operator.greater | 1,024 elements, int64 | 693.3 | 323.7 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,365.0 | 2,033.0 | 2.15× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,057.0 | 958.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 697.1 | 324.2 | 2.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 807.3 | 375.4 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,027.0 | 3,732.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,713.0 | 2,191.0 | 2.15× faster |
| 2D vector subtraction | pre-existing rows | 413.6 | 192.2 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,215.0 | 1,494.0 | 2.15× faster |
| Array method: copy | 1,024 elements | 421.9 | 195.9 | 2.15× faster |
| Array method: astype | 3 elements | 309.2 | 143.5 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 585.0 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,612.0 | 2,601.0 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,321.0 | 1,538.0 | 2.16× faster |
| true divide | 3 elements | 375.1 | 173.5 | 2.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,523.5 | 5,791.5 | 2.16× faster |
| take | 1,024 elements | 2,287.7 | 1,057.4 | 2.16× faster |
| where(condition): 1d | 512 elements | 1,445.8 | 667.8 | 2.17× faster |
| Output reuse: equal | 512 × 3, float64 | 811.8 | 374.9 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,548.0 | 1,637.5 | 2.17× faster |
| integer add | 3 elements, int64 | 395.8 | 182.6 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,407.5 | 1,571.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,646.5 | 2,142.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,901.5 | 8,239.5 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 554.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,603.5 | 2,117.5 | 2.17× faster |
| 3D vector subtraction | pre-existing rows | 420.3 | 193.2 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,205.5 | 554.0 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 707.3 | 324.9 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,954.5 | 1,356.0 | 2.18× faster |
| Output reuse: less | 512 × 3, float64 | 811.5 | 372.3 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,213.0 | 1,474.0 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,051.9 | 482.3 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,725.5 | 789.0 | 2.19× faster |
| bitwise invert | 1,024 elements | 569.6 | 260.4 | 2.19× faster |
| invert | 1,024 elements | 573.8 | 262.2 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,758.0 | 2,174.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,116.5 | 7,820.0 | 2.19× faster |
| Output reuse: vecdot | 8 × 3, float64 | 862.3 | 393.8 | 2.19× faster |
| integer subtract | 3 elements, int64 | 371.7 | 169.7 | 2.19× faster |
| arcsinh | 1,024 elements | 16,981.6 | 7,751.9 | 2.19× faster |
| integer equal | 1,024 elements, int64 | 596.1 | 272.1 | 2.19× faster |
| isinf | 3 elements | 378.6 | 172.7 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,195.5 | 545.0 | 2.19× faster |
| bitwise not | 1,024 elements | 568.4 | 259.0 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,983.5 | 902.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,813.5 | 1,278.5 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,406.3 | 2,452.9 | 2.20× faster |
| isfinite | 3 elements | 382.3 | 173.3 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,837.5 | 10,351.0 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,052.7 | 1,383.1 | 2.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 486.0 | 2.21× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.5 | 547.5 | 2.21× faster |
| Output reuse: not equal | 512 × 3, float64 | 823.8 | 372.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,331.5 | 8,291.0 | 2.21× faster |
| Output reuse: concatenate | 8 × 3, float64 | 848.2 | 383.2 | 2.21× faster |
| isnan | 3 elements | 387.6 | 175.1 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,743.5 | 1,689.5 | 2.22× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,906.6 | 4,018.6 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,973.0 | 10,814.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,854.0 | 2,186.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,885.0 | 2,200.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,113.0 | 22,565.0 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,401.5 | 631.0 | 2.22× faster |
| operator.right shift | 1,024 elements | 766.9 | 345.2 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,218.5 | 547.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,694.5 | 1,659.5 | 2.23× faster |
| where | 1,024 elements | 1,712.0 | 768.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 2,048.5 | 2.23× faster |
| integer remainder | 3 elements, int64 | 394.1 | 176.6 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,637.5 | 8,341.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,156.5 | 517.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,507.0 | 22,589.5 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,469.0 | 657.0 | 2.24× faster |
| Arguments: interp period | 512 elements | 16,584.6 | 7,415.8 | 2.24× faster |
| unravel index | 3 elements | 745.8 | 333.3 | 2.24× faster |
| copy | 3 elements | 445.0 | 198.8 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,602.0 | 2,055.0 | 2.24× faster |
| integer mod | 3 elements, int64 | 400.2 | 178.6 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 659.5 | 294.0 | 2.24× faster |
| Output reuse: sign | 8 × 3, float64 | 413.5 | 183.9 | 2.25× faster |
| integer floor divide | 3 elements, int64 | 400.3 | 177.9 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,249.0 | 555.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,974.0 | 875.5 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,233.0 | 546.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,643.5 | 2,053.0 | 2.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,056.0 | 7,965.5 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,077.0 | 1,798.5 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,295.0 | 1,452.5 | 2.27× faster |
| Output reuse: rint | 8 × 3, float64 | 383.2 | 168.9 | 2.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 705.0 | 2.27× faster |
| hypot | 3 elements | 386.3 | 170.1 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,202.0 | 528.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,325.5 | 582.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 664.0 | 291.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,807.0 | 2,109.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,493.0 | 1,971.0 | 2.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,185.0 | 2,269.7 | 2.28× faster |
| Arguments: take clip | 512 × 3, float64 | 2,490.2 | 1,088.8 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 620.3 | 271.1 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,354.0 | 590.5 | 2.29× faster |
| Output reuse: ceil | 8 × 3, float64 | 395.0 | 172.1 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,919.5 | 2,138.5 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,868.0 | 811.0 | 2.30× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,235.6 | 969.7 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,123.0 | 7,836.0 | 2.31× faster |
| ceil | 3 elements | 348.1 | 150.5 | 2.31× faster |
| floor | 3 elements | 349.7 | 150.9 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,562.5 | 1,968.0 | 2.32× faster |
| Output reuse: sqrt | 8 × 3, float64 | 383.6 | 165.4 | 2.32× faster |
| diff | 1,024 elements | 2,250.5 | 969.8 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,820.5 | 10,250.5 | 2.32× faster |
| Array protocol: pickle | 3 int64 elements | 4,238.7 | 1,823.9 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 733.5 | 315.5 | 2.32× faster |
| Output reuse: floor | 8 × 3, float64 | 395.4 | 170.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.0 | 1,442.5 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,086.5 | 1,756.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,353.0 | 581.0 | 2.33× faster |
| right shift | 3 elements | 375.5 | 161.2 | 2.33× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,092.9 | 468.8 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,768.5 | 2,045.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,796.5 | 1,199.0 | 2.33× faster |
| bitwise xor | 3 elements | 375.2 | 160.8 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,712.5 | 1,162.5 | 2.33× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,715.4 | 2,447.6 | 2.34× faster |
| integer multiply | 3 elements, int64 | 397.8 | 170.3 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,530.1 | 11,356.4 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,805.5 | 2,055.5 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 588.3 | 251.6 | 2.34× faster |
| concatenate | 3 elements | 615.7 | 263.1 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.5 | 448.5 | 2.34× faster |
| integer pow | 3 elements, int64 | 375.7 | 160.3 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,731.0 | 1,165.0 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,005.0 | 2,134.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 919.5 | 392.0 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.0 | 464.0 | 2.35× faster |
| integer power | 3 elements, int64 | 375.5 | 159.6 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,781.0 | 1,181.5 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,051.6 | 1,721.1 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,868.5 | 10,985.5 | 2.35× faster |
| copy | 1,024 elements | 659.2 | 279.2 | 2.36× faster |
| integer operator.equal | 1,024 elements, int64 | 626.0 | 265.1 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,086.0 | 10,600.0 | 2.37× faster |
| reshape | 1,024 elements | 643.0 | 271.6 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,059.5 | 2,136.0 | 2.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,445.5 | 1,032.0 | 2.37× faster |
| divmod | 3 elements | 918.2 | 387.2 | 2.37× faster |
| left shift | 3 elements | 380.3 | 160.2 | 2.37× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 868.4 | 365.7 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,086.5 | 457.5 | 2.37× faster |
| squared distance | 1,024 elements | 1,554.5 | 653.6 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 955.0 | 401.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 942.0 | 396.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,790.0 | 2,013.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,291.5 | 11,048.0 | 2.38× faster |
| Output reuse: abs | 8 × 3, float64 | 396.2 | 166.4 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,369.4 | 994.3 | 2.38× faster |
| tan | 3 elements | 351.7 | 147.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 938.5 | 393.5 | 2.39× faster |
| Output reuse: signbit | 8 × 3, float64 | 388.7 | 162.8 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 387.2 | 161.9 | 2.39× faster |
| Arguments: astype dtype | 8 × 3, float64 | 392.4 | 164.0 | 2.39× faster |
| bitwise or | 3 elements | 385.9 | 161.2 | 2.39× faster |
| sqrt out | 8 elements | 377.8 | 157.8 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,914.0 | 1,216.0 | 2.40× faster |
| Output reuse: hypot | 8 × 3, float64 | 772.3 | 322.2 | 2.40× faster |
| integer pow | 1,024 elements, int64 | 2,385.1 | 994.1 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,442.5 | 601.0 | 2.40× faster |
| left shift | 1,024 elements | 674.0 | 280.8 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 901.8 | 375.7 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,831.0 | 2,012.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 878.5 | 365.5 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.5 | 432.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 672.0 | 279.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.0 | 504.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,338.0 | 556.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 932.0 | 387.0 | 2.41× faster |
| sin | 3 elements | 353.5 | 146.6 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 399.6 | 165.7 | 2.41× faster |
| arctan | 1,024 elements | 6,202.7 | 2,571.5 | 2.41× faster |
| cos | 3 elements | 353.2 | 146.4 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,933.0 | 7,428.0 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,914.5 | 1,619.0 | 2.42× faster |
| maximum | 3 elements | 392.5 | 162.3 | 2.42× faster |
| Output reuse: positive | 8 × 3, float64 | 395.7 | 163.5 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 501.0 | 2.42× faster |
| logical and | 3 elements | 385.0 | 158.8 | 2.42× faster |
| shape | 3 elements | 203.1 | 83.7 | 2.43× faster |
| in-place right shift | 1,024 elements | 1,296.5 | 534.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.0 | 432.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,792.5 | 1,150.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,280.5 | 526.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,447.5 | 1,826.5 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,897.0 | 2,010.5 | 2.44× faster |
| integer operator.power | 1,024 elements, int64 | 2,400.4 | 985.4 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,911.0 | 1,195.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,917.5 | 1,197.5 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 946.0 | 388.0 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,047.5 | 429.5 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,431.5 | 2,634.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 739.0 | 302.5 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 417.9 | 171.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,106.5 | 3,316.0 | 2.44× faster |
| random.randint | 1,024 elements | 11,546.0 | 4,721.9 | 2.45× faster |
| 3D vector component-wise division | pre-existing rows | 397.6 | 162.6 | 2.45× faster |
| minimum | 3 elements | 397.6 | 162.6 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,919.0 | 10,593.0 | 2.45× faster |
| bitwise and | 3 elements | 392.0 | 160.2 | 2.45× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 429.0 | 2.45× faster |
| shape | 1,024 elements | 203.2 | 83.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,228.0 | 2,537.0 | 2.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,246.0 | 1,321.5 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 395.5 | 161.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,935.0 | 2,006.5 | 2.46× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,420.5 | 577.5 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,380.5 | 561.0 | 2.46× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,143.2 | 869.9 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,853.5 | 752.0 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 599.6 | 243.1 | 2.47× faster |
| unique: return counts | 512 elements | 12,317.2 | 4,993.8 | 2.47× faster |
| arccos | 3 elements | 346.2 | 140.3 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.8 | 162.8 | 2.47× faster |
| arcsin | 1,024 elements | 6,191.8 | 2,508.4 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 887.5 | 359.5 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,771.5 | 717.5 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 684.0 | 277.0 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 737.5 | 298.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,316.0 | 3,365.5 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,870.5 | 1,564.0 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 909.5 | 367.5 | 2.47× faster |
| Output reuse: fabs | 8 × 3, float64 | 408.6 | 165.1 | 2.47× faster |
| nonzero | 3 elements | 524.0 | 211.7 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,045.0 | 422.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 897.0 | 362.0 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 403.7 | 162.8 | 2.48× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,311.8 | 528.2 | 2.48× faster |
| logical and | 1,024 elements | 1,601.7 | 644.8 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,332.0 | 536.0 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,034.0 | 416.0 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,275.5 | 513.0 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,040.0 | 417.5 | 2.49× faster |
| transpose | 16 × 64 | 369.5 | 148.1 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,210.5 | 485.0 | 2.50× faster |
| isscalar | 3 elements | 674.3 | 270.1 | 2.50× faster |
| isscalar | 1,024 elements | 672.6 | 269.3 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 411.3 | 164.6 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,178.5 | 8,474.0 | 2.50× faster |
| operator.floordiv | 3 elements | 430.9 | 172.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 954.5 | 381.0 | 2.51× faster |
| interp.unordered | 3 elements | 802.1 | 320.1 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,935.0 | 3,166.5 | 2.51× faster |
| result type | 3 elements | 183.5 | 73.1 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,957.5 | 1,178.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 882.0 | 351.0 | 2.51× faster |
| log1p | 1,024 elements | 8,367.0 | 3,328.7 | 2.51× faster |
| result type | 1,024 elements | 183.5 | 73.0 | 2.51× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,864.0 | 741.3 | 2.51× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,210.5 | 1,275.5 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,080.0 | 1,222.0 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,336.0 | 529.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,282.5 | 508.0 | 2.52× faster |
| integer operator.add | 3 elements, int64 | 428.2 | 169.6 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,166.5 | 461.5 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 707.5 | 279.5 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,744.5 | 1,479.0 | 2.53× faster |
| Output reuse: isinf | 8 × 3, float64 | 404.2 | 159.6 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,336.0 | 527.5 | 2.53× faster |
| interp | 3 elements | 785.7 | 310.2 | 2.53× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,421.5 | 561.0 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.0 | 417.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,181.0 | 9,534.0 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,032.0 | 801.0 | 2.54× faster |
| integer operator.not equal | 1,024 elements, int64 | 672.5 | 265.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,310.5 | 2,092.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,046.5 | 1,199.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,312.0 | 2,087.0 | 2.55× faster |
| vstack | 1,024 elements | 2,457.5 | 965.3 | 2.55× faster |
| integer positive | 3 elements, int64 | 339.0 | 133.1 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,285.0 | 504.5 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,847.5 | 1,510.5 | 2.55× faster |
| integer less equal | 3 elements, int64 | 380.2 | 149.2 | 2.55× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,382.5 | 542.5 | 2.55× faster |
| bitwise not | 3 elements | 340.6 | 133.6 | 2.55× faster |
| integer not equal | 3 elements, int64 | 379.9 | 149.0 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.5 | 570.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,942.5 | 1,544.0 | 2.55× faster |
| integer less | 3 elements, int64 | 380.8 | 149.1 | 2.55× faster |
| integer negative | 3 elements, int64 | 345.4 | 135.2 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,318.5 | 1,689.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,296.5 | 2,071.0 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,416.0 | 553.5 | 2.56× faster |
| integer greater equal | 3 elements, int64 | 383.5 | 149.9 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,367.5 | 534.5 | 2.56× faster |
| transpose | 1 × 3 | 374.4 | 146.3 | 2.56× faster |
| integer greater | 3 elements, int64 | 381.9 | 149.1 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,239.0 | 2,045.0 | 2.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,451.5 | 565.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,237.5 | 1,261.0 | 2.57× faster |
| invert | 3 elements | 338.3 | 131.7 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 681.5 | 265.0 | 2.57× faster |
| integer equal | 3 elements, int64 | 380.9 | 148.1 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,305.5 | 507.0 | 2.57× faster |
| bitwise invert | 3 elements | 339.3 | 131.7 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,052.5 | 408.5 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,312.0 | 2,058.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,412.5 | 2,095.5 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,382.0 | 535.0 | 2.58× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,348.5 | 522.0 | 2.58× faster |
| integer operator.power | 3 elements, int64 | 397.7 | 153.9 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,476.5 | 2,119.0 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.0 | 455.5 | 2.59× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,288.0 | 498.0 | 2.59× faster |
| not equal | 3 elements | 392.0 | 151.5 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 540.0 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,383.0 | 534.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,703.5 | 9,534.5 | 2.59× faster |
| log2 | 1,024 elements | 7,404.2 | 2,856.6 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.5 | 522.0 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 531.5 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,376.5 | 530.5 | 2.59× faster |
| positive | 3 elements | 345.4 | 133.1 | 2.60× faster |
| operator.left shift | 1,024 elements | 717.9 | 276.5 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,277.0 | 491.5 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,149.0 | 442.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,776.5 | 1,836.5 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,046.0 | 402.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,469.5 | 2,100.5 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,033.5 | 396.5 | 2.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,956.0 | 2,666.0 | 2.61× faster |
| integer minimum | 3 elements, int64 | 381.0 | 146.0 | 2.61× faster |
| Output reuse: round | 8 × 3, float64 | 957.8 | 366.8 | 2.61× faster |
| less equal | 3 elements | 394.5 | 150.9 | 2.61× faster |
| operator.right shift | 3 elements | 406.3 | 155.3 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,943.5 | 6,476.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 391.4 | 149.5 | 2.62× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,203.5 | 3,514.2 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.5 | 441.0 | 2.62× faster |
| sign | 3 elements | 350.5 | 133.5 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.5 | 463.5 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,673.5 | 2,159.5 | 2.63× faster |
| integer operator.multiply | 3 elements, int64 | 425.5 | 161.9 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,357.5 | 2,038.0 | 2.63× faster |
| logical not | 3 elements | 350.2 | 133.2 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,665.5 | 2,154.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,309.0 | 9,614.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 686.0 | 260.5 | 2.63× faster |
| less | 3 elements | 395.8 | 150.2 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,959.5 | 9,469.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,083.5 | 2,686.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,814.5 | 9,025.5 | 2.64× faster |
| integer maximum | 3 elements, int64 | 384.2 | 145.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,805.0 | 9,014.5 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,047.0 | 396.0 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.0 | 485.0 | 2.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,016.5 | 6,432.0 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,773.0 | 7,094.0 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,147.0 | 433.0 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 440.5 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,149.0 | 1,565.0 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 689.0 | 259.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,227.0 | 1,214.0 | 2.66× faster |
| operator.left shift | 3 elements | 410.6 | 154.3 | 2.66× faster |
| integer absolute | 3 elements, int64 | 341.0 | 128.1 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,045.0 | 392.5 | 2.66× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,018.5 | 758.1 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.0 | 448.5 | 2.66× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.2 | 150.2 | 2.66× faster |
| greater equal | 3 elements | 401.0 | 150.3 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.5 | 395.0 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,803.4 | 4,041.9 | 2.67× faster |
| greater | 3 elements | 402.0 | 150.4 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 485.5 | 2.67× faster |
| in-place mod | 3 elements | 883.0 | 330.0 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,549.0 | 6,931.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,119.0 | 1,537.5 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.5 | 452.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,263.5 | 1,217.5 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,317.5 | 491.5 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,405.5 | 1,643.0 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,846.8 | 4,790.5 | 2.68× faster |
| reshape | 3 elements | 672.0 | 250.4 | 2.68× faster |
| integer abs | 3 elements, int64 | 344.8 | 128.2 | 2.69× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,161.8 | 431.9 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,272.0 | 2,331.0 | 2.69× faster |
| integer operator.bitwise or | 3 elements, int64 | 415.9 | 154.5 | 2.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,968.5 | 6,289.0 | 2.70× faster |
| frombuffer.offset | 3 elements | 477.1 | 176.8 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,052.5 | 390.0 | 2.70× faster |
| matmul | 1,024 elements | 889.7 | 329.5 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,156.0 | 7,086.5 | 2.70× faster |
| frombuffer.offset | 1,024 elements | 477.8 | 176.3 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,287.5 | 475.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.5 | 406.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,412.0 | 520.5 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 430.0 | 2.71× faster |
| operator.xor | 3 elements | 421.0 | 155.1 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,088.5 | 6,293.0 | 2.72× faster |
| dot | 1,024 elements | 640.4 | 235.7 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,431.5 | 1,258.5 | 2.73× faster |
| integer operator.bitwise and | 3 elements, int64 | 415.0 | 152.2 | 2.73× faster |
| count nonzero | 3 elements | 273.9 | 100.4 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,409.0 | 515.5 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.0 | 387.5 | 2.74× faster |
| operator.matmul | 1,024 elements | 811.1 | 296.0 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,252.0 | 455.5 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,503.5 | 1,637.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.5 | 442.5 | 2.75× faster |
| round.decimals | 3 elements | 2,352.5 | 854.9 | 2.75× faster |
| array equiv | 1,024 elements | 1,864.5 | 677.3 | 2.75× faster |
| array equal | 1,024 elements | 1,581.0 | 572.9 | 2.76× faster |
| Arguments: index range | 512 × 3, float64 | 27,093.8 | 9,771.1 | 2.77× faster |
| equal | 3 elements | 413.3 | 149.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,457.0 | 2,326.0 | 2.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,988.5 | 716.0 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.0 | 425.5 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,310.5 | 1,551.0 | 2.78× faster |
| Output reuse: sign | 512 × 3, float64 | 1,723.5 | 619.6 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,302.5 | 1,545.5 | 2.78× faster |
| arccos | 1,024 elements | 6,345.7 | 2,278.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,375.0 | 2,284.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,292.5 | 463.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,580.0 | 1,640.5 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.5 | 437.5 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,329.5 | 1,548.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,336.0 | 1,550.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,452.5 | 519.0 | 2.80× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,512.1 | 3,398.1 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,341.5 | 479.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,974.0 | 4,632.5 | 2.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,452.0 | 5,516.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 431.0 | 2.80× faster |
| sort | 3 elements, non-monotonic | 785.9 | 280.4 | 2.80× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,890.5 | 5,311.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,508.0 | 2,321.0 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 347.8 | 124.0 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,152.0 | 6,825.0 | 2.81× faster |
| around.decimals | 3 elements | 2,372.0 | 845.1 | 2.81× faster |
| sqrt | 3 elements | 333.8 | 118.9 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,314.5 | 1,533.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,396.5 | 496.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,392.5 | 1,554.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,136.5 | 4,646.5 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,044.0 | 1,076.5 | 2.83× faster |
| vecdot | 1,024 elements | 777.2 | 274.6 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,421.5 | 502.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,117.5 | 2,160.0 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,435.2 | 506.7 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 409.7 | 144.5 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,240.5 | 437.5 | 2.84× faster |
| ones | 1,024 elements | 1,077.0 | 379.5 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,332.5 | 469.5 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,667.0 | 1,996.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,467.5 | 1,220.5 | 2.84× faster |
| in-place bitwise and | 1,024 elements | 1,138.0 | 400.5 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,278.0 | 449.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,391.0 | 1,542.5 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.5 | 457.5 | 2.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,234.3 | 784.1 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,321.0 | 462.5 | 2.86× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,124.4 | 1,093.5 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.5 | 452.5 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 347.7 | 121.4 | 2.86× faster |
| inner | 1,024 elements | 820.0 | 286.2 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 364.4 | 127.1 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,405.5 | 1,535.5 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 411.1 | 143.2 | 2.87× faster |
| integer operator.invert | 3 elements, int64 | 359.1 | 125.0 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.0 | 432.5 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.5 | 1,596.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,707.0 | 1,985.0 | 2.88× faster |
| fliplr | 1,024 elements | 349.2 | 121.4 | 2.88× faster |
| fliplr | 3 elements | 350.4 | 121.8 | 2.88× faster |
| integer operator.less | 3 elements, int64 | 410.6 | 142.7 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,374.0 | 477.5 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 409.8 | 142.1 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,605.5 | 1,596.5 | 2.88× faster |
| diag | 3 elements | 1,012.0 | 350.3 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.0 | 446.5 | 2.89× faster |
| integer operator.greater | 3 elements, int64 | 411.0 | 141.9 | 2.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,125.5 | 1,079.0 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 410.3 | 141.6 | 2.90× faster |
| integer divide | 3 elements, int64 | 833.7 | 287.7 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.0 | 445.5 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 363.5 | 125.4 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,288.5 | 444.5 | 2.90× faster |
| integer true divide | 3 elements, int64 | 834.2 | 287.7 | 2.90× faster |
| column stack | 3 elements | 1,729.0 | 595.4 | 2.90× faster |
| linspace: endpoint=False | 512 samples | 4,487.2 | 1,545.2 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,209.5 | 1,447.0 | 2.91× faster |
| absolute | 3 elements | 354.1 | 121.7 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 365.2 | 125.4 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,579.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,664.0 | 1,258.0 | 2.91× faster |
| abs | 3 elements | 354.3 | 121.6 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,436.5 | 492.5 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 364.7 | 125.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.5 | 2,228.0 | 2.92× faster |
| in-place floor divide | 3 elements | 921.0 | 315.5 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,651.0 | 1,249.5 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,770.5 | 2,659.0 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,741.5 | 2,648.0 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 617.1 | 211.0 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,512.0 | 858.9 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,853.0 | 5,044.0 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,830.5 | 6,055.0 | 2.94× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,398.5 | 3,191.4 | 2.94× faster |
| argmin | 1,024 elements | 1,089.3 | 369.8 | 2.95× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.9 | 723.4 | 2.95× faster |
| vstack | 3 elements | 1,867.4 | 633.5 | 2.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.5 | 202.5 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 360.6 | 122.0 | 2.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,867.5 | 6,040.5 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,689.5 | 1,246.0 | 2.96× faster |
| Arguments: unique equal nan | 512 elements | 10,747.8 | 3,627.6 | 2.96× faster |
| ptp | 1,024 elements | 2,345.8 | 791.7 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,866.0 | 1,979.5 | 2.96× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 782.5 | 264.0 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,607.5 | 1,554.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,617.0 | 5,264.0 | 2.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,007.5 | 339.3 | 2.97× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,639.5 | 1,224.5 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,411.5 | 474.5 | 2.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,710.9 | 4,269.6 | 2.98× faster |
| expm1 | 1,024 elements | 7,433.9 | 2,495.7 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,910.0 | 1,984.0 | 2.98× faster |
| negative | 3 elements | 355.1 | 119.2 | 2.98× faster |
| array equiv | 3 elements | 1,474.2 | 494.8 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,323.0 | 1,447.5 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,325.5 | 443.5 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,301.0 | 1,438.0 | 2.99× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,934.2 | 4,987.4 | 2.99× faster |
| Output reuse: fmin | 8 × 3, float64 | 619.2 | 206.7 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,171.2 | 724.3 | 3.00× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 616.5 | 205.4 | 3.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,454.2 | 483.3 | 3.01× faster |
| Arguments: take clip | 8 × 3, float64 | 1,002.9 | 332.4 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,717.5 | 1,232.0 | 3.02× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,642.5 | 1,207.0 | 3.02× faster |
| linspace: dtype=bool | 512 samples | 6,086.1 | 2,016.3 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,787.0 | 1,253.5 | 3.02× faster |
| Output reuse: maximum | 8 × 3, float64 | 618.4 | 204.6 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,689.0 | 1,220.0 | 3.02× faster |
| integer positive | 1,024 elements, int64 | 583.0 | 192.5 | 3.03× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,321.0 | 435.5 | 3.03× faster |
| Output reuse: fmax | 8 × 3, float64 | 617.4 | 203.3 | 3.04× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,944.1 | 640.0 | 3.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,462.2 | 810.5 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,803.0 | 1,248.5 | 3.05× faster |
| operator.divmod | 1,024 elements | 10,105.6 | 3,315.1 | 3.05× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,629.9 | 4,462.8 | 3.05× faster |
| isneginf | 1,024 elements | 1,738.9 | 569.2 | 3.05× faster |
| random.rand | 3 elements | 535.3 | 175.1 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,106.5 | 361.9 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.5 | 414.0 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,001.0 | 327.0 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,454.0 | 7,003.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,307.5 | 426.5 | 3.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,615.5 | 7,046.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,558.5 | 1,482.5 | 3.07× faster |
| bool | scalar 1,024 | 255.6 | 83.0 | 3.08× faster |
| integer divmod | 1,024 elements, int64 | 10,101.9 | 3,280.2 | 3.08× faster |
| bool | scalar 3 | 255.7 | 82.9 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 419.5 | 3.08× faster |
| ravel multi index | 3 elements | 911.9 | 295.6 | 3.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,367.1 | 442.7 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,922.0 | 1,269.5 | 3.09× faster |
| integer floor divide | 1,024 elements, int64 | 8,352.0 | 2,697.9 | 3.10× faster |
| flatnonzero | 3 elements | 907.7 | 293.1 | 3.10× faster |
| linspace: dtype=int64 | 512 samples | 6,896.1 | 2,225.1 | 3.10× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,407.0 | 453.0 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 858.2 | 276.0 | 3.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,849.0 | 594.4 | 3.11× faster |
| Output reuse: minimum | 8 × 3, float64 | 621.3 | 199.6 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,539.0 | 1,457.5 | 3.11× faster |
| Output reuse: clip | 8 × 3, float64 | 1,831.8 | 586.6 | 3.12× faster |
| Array method: prod | 3 elements | 660.7 | 211.5 | 3.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,891.5 | 1,245.5 | 3.12× faster |
| operator.floordiv | 1,024 elements | 8,309.9 | 2,657.4 | 3.13× faster |
| linspace: dtype=float64 | 512 samples | 5,492.5 | 1,755.3 | 3.13× faster |
| moveaxis | 16 × 64 | 2,090.0 | 667.1 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,715.0 | 1,504.5 | 3.13× faster |
| diag | 32 elements | 1,391.8 | 442.9 | 3.14× faster |
| stack | 1,024 elements | 2,755.0 | 876.4 | 3.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,915.8 | 925.1 | 3.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,321.0 | 7,081.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,827.0 | 1,214.0 | 3.15× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 791.5 | 251.0 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,070.0 | 1,607.5 | 3.15× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,192.0 | 377.5 | 3.16× faster |
| Arguments: searchsorted right | 512 elements | 953.5 | 301.8 | 3.16× faster |
| squared length | 1,024 elements | 721.2 | 227.9 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,236.5 | 5,761.5 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,628.0 | 1,145.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 596.8 | 188.3 | 3.17× faster |
| moveaxis | 1 × 3 | 2,118.4 | 668.0 | 3.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,743.4 | 549.6 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,002.0 | 1,257.5 | 3.18× faster |
| Array method: sum | 1,024 elements | 789.9 | 248.2 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,855.0 | 1,210.0 | 3.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,396.9 | 8,284.1 | 3.19× faster |
| nanmin | 1,024 elements, finite/NaN | 2,812.9 | 882.4 | 3.19× faster |
| ix  | 1,024 elements | 1,890.7 | 593.0 | 3.19× faster |
| in-place power | 3 elements | 440.0 | 138.0 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,906.0 | 1,225.0 | 3.19× faster |
| broadcast arrays | 3 elements | 1,128.1 | 353.7 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,694.0 | 1,471.0 | 3.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,310.0 | 5,731.5 | 3.19× faster |
| broadcast arrays | 1,024 elements | 1,127.4 | 352.2 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,349.5 | 421.5 | 3.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,823.6 | 880.4 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,611.0 | 7,046.0 | 3.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,548.0 | 1,417.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,062.5 | 1,265.5 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,022.5 | 1,559.5 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,861.0 | 1,195.5 | 3.23× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,412.5 | 436.5 | 3.24× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,234.7 | 2,231.6 | 3.24× faster |
| trace | 1 × 3 | 1,018.1 | 313.9 | 3.24× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,358.6 | 418.8 | 3.24× faster |
| array equal | 3 elements | 1,238.0 | 381.6 | 3.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,017.5 | 313.5 | 3.25× faster |
| integer operator.positive | 1,024 elements, int64 | 608.0 | 187.2 | 3.25× faster |
| log10 | 1,024 elements | 9,338.9 | 2,869.1 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,042.5 | 1,240.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,337.0 | 409.5 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,341.0 | 410.5 | 3.27× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,206.0 | 369.0 | 3.27× faster |
| eye | 2 × 2 | 1,081.5 | 330.9 | 3.27× faster |
| in-place left shift | 1,024 elements | 1,173.5 | 359.0 | 3.27× faster |
| diff | 3 elements | 1,680.5 | 514.1 | 3.27× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 377.9 | 115.4 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.5 | 1,220.0 | 3.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,891.2 | 881.7 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,805.0 | 1,160.0 | 3.28× faster |
| ix  | 3 elements | 1,878.3 | 572.4 | 3.28× faster |
| all | 1,024 elements | 2,067.0 | 628.2 | 3.29× faster |
| full | 1,024 elements | 994.3 | 302.1 | 3.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,558.8 | 3,508.6 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,351.0 | 410.0 | 3.30× faster |
| trace | 32 × 32 | 1,015.8 | 308.2 | 3.30× faster |
| cumsum | 1,024 elements | 3,848.4 | 1,167.0 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,111.0 | 1,850.5 | 3.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,482.5 | 1,356.5 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,122.5 | 1,852.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,219.0 | 1,275.0 | 3.31× faster |
| full like | 1,024 elements | 1,141.5 | 344.6 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,787.0 | 1,442.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,553.5 | 3,477.0 | 3.32× faster |
| 2D vector negation | pre-existing rows | 373.6 | 112.3 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,733.0 | 1,122.0 | 3.33× faster |
| Array method: min | 3 elements | 531.7 | 159.6 | 3.33× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,506.8 | 452.2 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,615.4 | 4,072.3 | 3.34× faster |
| Output reuse: less | 8 × 3, float64 | 616.7 | 184.4 | 3.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,165.1 | 946.2 | 3.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,545.2 | 460.5 | 3.36× faster |
| Output reuse: equal | 8 × 3, float64 | 618.9 | 184.0 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,892.8 | 561.9 | 3.37× faster |
| Output reuse: less equal | 8 × 3, float64 | 619.4 | 183.6 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,172.0 | 347.0 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 897.8 | 265.7 | 3.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,544.9 | 456.6 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,127.0 | 1,219.5 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,958.0 | 1,169.5 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 709.6 | 209.1 | 3.39× faster |
| isposinf | 1,024 elements | 2,173.0 | 640.3 | 3.39× faster |
| Output reuse: not equal | 8 × 3, float64 | 628.5 | 185.1 | 3.40× faster |
| Output reuse: argmin | 8 × 3, float64 | 889.5 | 261.8 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,537.5 | 3,395.0 | 3.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,535.1 | 450.6 | 3.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,951.2 | 572.6 | 3.41× faster |
| in-place bitwise or | 1,024 elements | 1,135.0 | 333.0 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,440.0 | 5,404.0 | 3.41× faster |
| ones like | 1,024 elements | 1,426.2 | 417.8 | 3.41× faster |
| rollaxis | 16 × 64 | 610.7 | 178.4 | 3.42× faster |
| Output reuse: greater equal | 8 × 3, float64 | 620.1 | 181.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,140.0 | 624.0 | 3.43× faster |
| where(condition): 2d | 512 × 2 | 5,544.7 | 1,614.0 | 3.44× faster |
| nanmax | 1,024 elements, finite/NaN | 2,785.5 | 810.5 | 3.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,014.5 | 6,114.5 | 3.44× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,584.5 | 5,693.5 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 2,213.6 | 643.4 | 3.44× faster |
| Array method: max | 3 elements | 555.3 | 161.3 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,592.2 | 1,041.5 | 3.45× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,376.1 | 398.2 | 3.46× faster |
| Arguments: fromiter count | 512 Python integers | 10,349.9 | 2,992.7 | 3.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,349.5 | 1,835.0 | 3.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,851.9 | 534.7 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,355.0 | 391.0 | 3.47× faster |
| 3D vector negation | pre-existing rows | 391.4 | 112.8 | 3.47× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,383.0 | 398.5 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,763.5 | 3,670.5 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,634.0 | 3,623.0 | 3.49× faster |
| rollaxis | 1 × 3 | 618.9 | 177.1 | 3.49× faster |
| cross | 1,024 × 3 | 22,398.1 | 6,392.2 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,950.0 | 5,692.5 | 3.50× faster |
| Output reuse: greater | 8 × 3, float64 | 632.7 | 180.5 | 3.51× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,520.6 | 718.7 | 3.51× faster |
| take | 3 elements | 886.8 | 252.8 | 3.51× faster |
| hstack | 1,024 elements | 1,965.9 | 558.4 | 3.52× faster |
| Output reuse: positive | 512 × 3, float64 | 1,017.8 | 288.9 | 3.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,627.5 | 1,313.5 | 3.52× faster |
| Array method: any | 3 elements | 1,164.6 | 330.1 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,470.5 | 1,267.0 | 3.53× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,554.0 | 6,106.5 | 3.53× faster |
| Output reuse: cos | 512 × 3, float64 | 10,661.4 | 3,019.1 | 3.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,436.8 | 689.9 | 3.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,360.0 | 1,800.0 | 3.53× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,640.0 | 6,110.5 | 3.54× faster |
| distance | 1,024 elements | 2,475.6 | 698.9 | 3.54× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,374.2 | 387.3 | 3.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,785.5 | 7,801.5 | 3.56× faster |
| int64 | scalar 3 | 290.8 | 81.6 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,542.5 | 1,274.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,544.5 | 3,237.0 | 3.57× faster |
| sin out | 512 elements | 4,032.5 | 1,130.1 | 3.57× faster |
| int64 | scalar 1,024 | 290.9 | 81.5 | 3.57× faster |
| Output reuse: stack | 8 × 3, float64 | 2,344.6 | 655.9 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,351.5 | 3,174.5 | 3.58× faster |
| intp | scalar 1,024 | 290.9 | 81.3 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,753.0 | 3,284.5 | 3.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,921.0 | 6,124.5 | 3.58× faster |
| intp | scalar 3 | 290.8 | 81.2 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,680.0 | 3,531.5 | 3.59× faster |
| eye | 32 × 32 | 1,528.2 | 425.1 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,724.0 | 3,537.5 | 3.60× faster |
| linspace: retstep=True | 512 samples | 5,202.5 | 1,446.0 | 3.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,737.9 | 1,038.5 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,625.5 | 3,229.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,608.0 | 1,553.5 | 3.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,552.5 | 1,261.0 | 3.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,948.7 | 539.7 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,626.5 | 1,278.0 | 3.62× faster |
| fromiter | 1,024 elements | 19,904.1 | 5,497.5 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,582.2 | 987.8 | 3.63× faster |
| sin | 1,024 elements | 6,861.3 | 1,889.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,476.5 | 1,231.5 | 3.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,215.9 | 609.3 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.0 | 1,255.0 | 3.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,131.0 | 5,255.0 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,526.0 | 1,243.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,639.0 | 1,274.0 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,227.8 | 885.6 | 3.64× faster |
| Output reuse: sin | 512 × 3, float64 | 10,295.8 | 2,823.6 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,168.0 | 3,062.5 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 29,348.5 | 8,037.9 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,660.5 | 1,548.0 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,023.0 | 3,012.5 | 3.66× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,177.0 | 321.6 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,644.5 | 1,542.0 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,662.0 | 1,544.0 | 3.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,519.0 | 1,230.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,526.5 | 686.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,888.0 | 2,955.5 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.5 | 1,243.0 | 3.69× faster |
| in-place bitwise xor | 1,024 elements | 1,207.0 | 326.0 | 3.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,190.9 | 321.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,581.0 | 1,236.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,234.5 | 333.0 | 3.71× faster |
| Output reuse: tan | 512 × 3, float64 | 11,149.4 | 2,998.9 | 3.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,372.6 | 906.6 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,017.5 | 1,343.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,911.0 | 3,185.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,788.0 | 3,144.0 | 3.75× faster |
| argwhere | 1,024 elements | 5,169.4 | 1,377.0 | 3.75× faster |
| cos | 1,024 elements | 7,600.0 | 2,020.7 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,992.0 | 1,054.5 | 3.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,597.3 | 2,532.7 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,510.0 | 1,449.5 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,785.5 | 2,833.5 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,135.0 | 3,187.5 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,633.5 | 5,157.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,106.0 | 1,341.0 | 3.81× faster |
| bincount | 1,024 elements | 1,280.8 | 334.9 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,913.0 | 1,022.0 | 3.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,519.0 | 1,438.5 | 3.84× faster |
| tan | 1,024 elements | 8,107.4 | 2,110.3 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 933.5 | 242.8 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,707.5 | 2,784.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,390.5 | 3,481.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,123.5 | 1,070.5 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,907.5 | 1,013.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,188.0 | 3,159.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,660.5 | 1,465.5 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,578.5 | 3,513.5 | 3.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,753.4 | 971.1 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,918.5 | 2,824.0 | 3.87× faster |
| degrees | 1,024 elements | 1,748.3 | 451.3 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,807.0 | 3,562.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,809.5 | 3,561.0 | 3.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,688.6 | 434.4 | 3.89× faster |
| rad2deg | 1,024 elements | 1,752.4 | 449.8 | 3.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,208.0 | 310.0 | 3.90× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,549.0 | 397.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,756.0 | 1,474.5 | 3.90× faster |
| outer | 1,024 elements | 12,086.9 | 3,095.5 | 3.90× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,683.7 | 429.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,297.5 | 1,606.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,937.5 | 1,513.0 | 3.92× faster |
| Output reuse: var | 512 × 3, float64 | 28,188.8 | 7,168.5 | 3.93× faster |
| stack | 3 elements | 1,914.8 | 486.5 | 3.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,178.0 | 553.0 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 842.2 | 213.8 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,682.0 | 1,439.0 | 3.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,340.0 | 592.5 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,042.5 | 1,276.5 | 3.95× faster |
| expand dims | 3 elements | 1,282.4 | 324.6 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,440.1 | 616.7 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 857.8 | 216.7 | 3.96× faster |
| identity | 2 × 2 | 1,409.2 | 355.0 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,245.5 | 564.5 | 3.98× faster |
| expand dims | 1,024 elements | 1,293.0 | 325.0 | 3.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,254.0 | 565.0 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 861.2 | 215.7 | 3.99× faster |
| clip | 1,024 elements | 2,238.0 | 559.9 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 863.5 | 215.8 | 4.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 722.1 | 180.0 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,322.0 | 329.0 | 4.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,464.0 | 612.5 | 4.02× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,384.0 | 592.0 | 4.03× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,624.0 | 650.0 | 4.04× faster |
| broadcast to | 3 elements | 2,020.1 | 499.0 | 4.05× faster |
| meshgrid | two 32-element vectors | 11,288.0 | 2,787.4 | 4.05× faster |
| 2D vector addition | indexed row, tuple as right operand | 873.6 | 215.1 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 881.7 | 217.0 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 573.1 | 141.0 | 4.06× faster |
| deg2rad | 1,024 elements | 1,740.1 | 427.1 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,632.0 | 1,627.5 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 867.1 | 212.7 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 866.3 | 212.2 | 4.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,403.0 | 588.5 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,713.5 | 4,826.0 | 4.08× faster |
| radians | 1,024 elements | 1,749.8 | 427.7 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,155.0 | 525.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,580.0 | 628.5 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,185.9 | 288.2 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 884.1 | 214.8 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,139.5 | 3,191.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,386.0 | 579.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,419.5 | 587.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,137.3 | 275.9 | 4.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,832.5 | 686.2 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 614.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,318.5 | 558.5 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,327.0 | 560.5 | 4.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 725.3 | 174.7 | 4.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 863.2 | 207.9 | 4.15× faster |
| Output reuse: std | 512 × 3, float64 | 29,106.4 | 7,007.4 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 906.8 | 218.3 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,298.0 | 552.5 | 4.16× faster |
| full like | 3 elements | 883.6 | 212.4 | 4.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,550.0 | 612.0 | 4.17× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 823.5 | 197.5 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,165.5 | 3,154.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,534.5 | 607.0 | 4.18× faster |
| identity | 32 × 32 | 1,871.9 | 447.6 | 4.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,628.5 | 628.5 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 907.3 | 216.5 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,571.5 | 613.5 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,474.0 | 589.5 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,172.0 | 278.6 | 4.21× faster |
| broadcast to | 1,024 elements | 2,027.1 | 481.5 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,003.0 | 3,087.5 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,986.5 | 3,080.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,201.5 | 1,233.5 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,250.0 | 532.5 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 901.7 | 213.4 | 4.23× faster |
| amax | 1,024 elements | 1,470.9 | 348.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,497.5 | 590.5 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 918.2 | 217.0 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,431.5 | 574.5 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 904.2 | 213.4 | 4.24× faster |
| positive | 1,024 elements | 818.6 | 193.0 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,189.6 | 280.4 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,183.0 | 514.5 | 4.24× faster |
| fabs | 1,024 elements | 1,759.6 | 414.5 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 889.6 | 209.4 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 608.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,530.5 | 595.0 | 4.25× faster |
| amin | 1,024 elements | 1,496.8 | 351.8 | 4.25× faster |
| broadcast shapes | 3 elements | 1,173.2 | 275.5 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,519.5 | 589.0 | 4.28× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,489.1 | 6,865.9 | 4.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,535.0 | 589.0 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,501.0 | 580.0 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,361.0 | 315.5 | 4.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,418.0 | 560.5 | 4.31× faster |
| around | 1,024 elements | 1,380.7 | 319.3 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,389.5 | 552.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,432.5 | 1,255.5 | 4.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,983.0 | 5,771.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,501.0 | 576.5 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,401.0 | 552.5 | 4.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,658.0 | 1,531.5 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,169.5 | 498.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,239.0 | 513.5 | 4.36× faster |
| full | 3 elements | 735.5 | 168.5 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,232.5 | 511.0 | 4.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,075.5 | 1,389.0 | 4.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,372.0 | 313.0 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,425.1 | 1,693.4 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,373.5 | 540.5 | 4.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,787.2 | 634.6 | 4.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,208.0 | 502.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,498.5 | 568.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,661.5 | 1,057.5 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,246.0 | 509.5 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,337.5 | 530.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,375.5 | 538.5 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,468.5 | 559.5 | 4.41× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,832.8 | 415.0 | 4.42× faster |
| where | 3 elements | 782.1 | 176.8 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 542.5 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,354.0 | 532.0 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,320.7 | 750.2 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,510.0 | 566.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,540.0 | 572.0 | 4.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,751.1 | 394.3 | 4.44× faster |
| Array method: any | 1,024 elements | 1,446.6 | 324.9 | 4.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,853.5 | 640.1 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,223.0 | 1,169.0 | 4.47× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,471.5 | 553.0 | 4.47× faster |
| Arguments: std correction | 512 × 3, float64 | 29,361.2 | 6,568.9 | 4.47× faster |
| repeat | 3 elements | 871.6 | 194.8 | 4.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,861.0 | 415.9 | 4.47× faster |
| vecdot | 3 elements | 707.5 | 158.1 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,384.0 | 532.5 | 4.48× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,699.9 | 6,629.7 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,328.5 | 1,189.0 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,262.5 | 504.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,622.5 | 1,253.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,644.5 | 589.0 | 4.49× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 915.0 | 203.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,169.5 | 1,149.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,407.5 | 535.0 | 4.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,467.9 | 770.6 | 4.50× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,066.0 | 2,899.5 | 4.51× faster |
| Array protocol: repr | 1,024 int64 elements | 29,285.1 | 6,486.3 | 4.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,445.7 | 541.2 | 4.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,465.5 | 545.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,257.5 | 1,162.5 | 4.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,475.0 | 547.0 | 4.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,101.9 | 2,673.1 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,657.5 | 586.5 | 4.53× faster |
| determinant | 32 × 32 | 9,610.9 | 2,120.6 | 4.53× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,743.0 | 6,334.0 | 4.54× faster |
| round | 1,024 elements | 1,277.3 | 281.4 | 4.54× faster |
| interp | 1,024 elements | 7,378.0 | 1,624.4 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,576.5 | 1,227.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,360.5 | 519.5 | 4.54× faster |
| linalg.det | 32 × 32 | 9,637.6 | 2,120.4 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,322.0 | 1,390.5 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,432.0 | 534.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,028.0 | 5,932.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,121.5 | 465.5 | 4.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,443.5 | 536.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,630.0 | 576.5 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,184.0 | 259.5 | 4.56× faster |
| unique: return index | 512 elements | 14,807.0 | 3,244.9 | 4.56× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,345.5 | 294.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,601.0 | 1,223.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,262.0 | 494.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,242.0 | 489.5 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,429.5 | 530.0 | 4.58× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,785.5 | 6,271.5 | 4.59× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,364.0 | 515.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,429.0 | 528.5 | 4.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,042.5 | 879.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,809.0 | 827.5 | 4.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,951.3 | 1,074.4 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,628.0 | 1,004.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,346.0 | 292.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,464.5 | 1,183.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,189.0 | 1,123.0 | 4.62× faster |
| array | 1,024 elements | 30,393.1 | 6,577.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,453.5 | 529.5 | 4.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,481.5 | 535.5 | 4.63× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,975.6 | 1,073.6 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,643.0 | 570.0 | 4.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,993.8 | 429.8 | 4.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,514.0 | 1,403.5 | 4.64× faster |
| interp.unordered | 1,024 elements | 61,666.0 | 13,284.5 | 4.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,356.5 | 723.0 | 4.64× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,580.5 | 6,152.0 | 4.65× faster |
| Arguments: var correction | 512 × 3, float64 | 28,331.1 | 6,098.2 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,425.5 | 522.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,514.0 | 540.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,601.5 | 558.5 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,424.5 | 5,875.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,567.0 | 549.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,463.5 | 1,169.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,374.5 | 507.5 | 4.68× faster |
| array split | 1,024 elements | 5,746.1 | 1,223.4 | 4.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,410.0 | 300.0 | 4.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,621.1 | 6,084.0 | 4.70× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,473.4 | 2,013.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.5 | 548.5 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,361.0 | 501.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,191.5 | 465.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,980.0 | 1,056.5 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,182.5 | 463.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,392.5 | 507.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,596.0 | 550.0 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,199.5 | 254.0 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,158.5 | 456.5 | 4.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,931.5 | 831.0 | 4.73× faster |
| 2D vector addition | existing row, tuple as right operand | 681.3 | 144.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,536.5 | 536.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,134.0 | 5,518.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,478.5 | 523.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,189.5 | 5,524.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,482.0 | 523.5 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,198.0 | 252.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 685.8 | 144.2 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,534.0 | 532.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,309.0 | 1,112.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,314.5 | 1,112.5 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 699.2 | 145.8 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,642.0 | 550.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,346.0 | 488.5 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 684.9 | 142.6 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,403.5 | 499.5 | 4.81× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,009.0 | 2,079.7 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 683.1 | 141.9 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,238.5 | 465.0 | 4.81× faster |
| split | 1,024 elements | 6,313.3 | 1,310.4 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 695.3 | 144.3 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,336.5 | 1,107.0 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,326.5 | 275.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,538.0 | 526.0 | 4.83× faster |
| Output reuse: sum | 512 × 3, float64 | 8,774.9 | 1,818.4 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,265.5 | 262.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,425.0 | 502.0 | 4.83× faster |
| count nonzero | 1,024 elements | 791.7 | 163.8 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,588.0 | 535.0 | 4.84× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,025.6 | 830.6 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,435.5 | 502.5 | 4.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,839.9 | 792.1 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,197.5 | 247.0 | 4.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,384.5 | 285.5 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,630.5 | 1,161.0 | 4.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,467.4 | 714.0 | 4.86× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 986.0 | 203.0 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,124.0 | 849.0 | 4.86× faster |
| outer | 3 elements | 1,676.6 | 345.1 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,667.5 | 549.0 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 689.8 | 141.5 | 4.87× faster |
| 3D vector addition | existing row, tuple as left operand | 719.2 | 147.3 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,192.0 | 244.0 | 4.89× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,423.0 | 495.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,569.0 | 525.0 | 4.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 940.5 | 192.0 | 4.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,104.5 | 1,042.0 | 4.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,235.8 | 252.0 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,614.5 | 533.0 | 4.91× faster |
| 3D vector addition | existing row, tuple as right operand | 713.6 | 145.3 | 4.91× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,259.1 | 1,884.8 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,719.0 | 1,164.0 | 4.91× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 950.5 | 193.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,489.5 | 505.0 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,772.8 | 562.3 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,226.0 | 247.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,602.0 | 525.0 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,187.5 | 239.0 | 4.97× faster |
| matmul | 3 elements | 795.0 | 160.0 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 720.7 | 144.9 | 4.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,091.0 | 1,022.5 | 4.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,473.0 | 496.5 | 4.98× faster |
| meshgrid | two 3-element vectors | 10,293.2 | 2,065.9 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,171.0 | 235.0 | 4.98× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 686.2 | 137.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,496.0 | 500.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,851.0 | 969.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,490.0 | 497.5 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,518.0 | 503.0 | 5.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,193.0 | 238.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 717.1 | 143.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,358.0 | 469.5 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 721.3 | 143.6 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,511.5 | 500.0 | 5.02× faster |
| nonzero | 1,024 elements | 2,925.8 | 582.2 | 5.03× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,519.0 | 499.5 | 5.04× faster |
| Output reuse: stack | 512 × 3, float64 | 7,187.8 | 1,424.6 | 5.05× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 969.0 | 192.0 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,619.5 | 519.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,522.0 | 499.0 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,610.5 | 516.0 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 721.4 | 142.4 | 5.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,821.3 | 5,096.8 | 5.07× faster |
| split | 3 elements | 5,551.0 | 1,093.5 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,439.0 | 480.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,529.5 | 497.5 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,451.0 | 481.0 | 5.10× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,715.7 | 1,705.0 | 5.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 740.5 | 144.7 | 5.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,449.5 | 478.5 | 5.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,275.0 | 249.0 | 5.12× faster |
| Array method: mean | 1,024 elements | 2,263.8 | 441.6 | 5.13× faster |
| flatnonzero | 1,024 elements | 3,422.4 | 667.1 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,561.0 | 499.0 | 5.13× faster |
| searchsorted | 3 elements | 910.0 | 177.2 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,299.0 | 1,613.5 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,295.5 | 1,612.5 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,945.5 | 1,148.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,596.5 | 500.0 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,482.0 | 285.0 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,523.5 | 484.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,811.0 | 1,112.5 | 5.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,749.0 | 908.5 | 5.23× faster |
| array split | 3 elements | 5,049.4 | 964.1 | 5.24× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,236.3 | 426.3 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,906.0 | 934.0 | 5.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,550.7 | 1,056.3 | 5.25× faster |
| linspace | 1,024 elements | 5,277.6 | 1,002.2 | 5.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,447.5 | 464.0 | 5.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 731.5 | 138.5 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,665.5 | 1,639.5 | 5.29× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,021.5 | 193.0 | 5.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,264.0 | 7,769.5 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,539.0 | 478.0 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,873.0 | 1,105.5 | 5.31× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,463.0 | 462.5 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,216.5 | 416.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,965.5 | 1,118.5 | 5.33× faster |
| arctan2 | 1,024 elements | 16,732.5 | 3,129.1 | 5.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,640.5 | 493.0 | 5.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,805.5 | 896.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,600.5 | 857.5 | 5.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,369.0 | 441.5 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,551.5 | 475.5 | 5.37× faster |
| sinh | 1,024 elements | 13,926.9 | 2,591.2 | 5.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,404.5 | 446.5 | 5.39× faster |
| Array method: sum | 3 elements | 554.4 | 102.9 | 5.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,985.3 | 736.9 | 5.41× faster |
| integer operator.matmul | 3 elements, int64 | 756.4 | 139.6 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,415.5 | 445.0 | 5.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,686.5 | 861.4 | 5.44× faster |
| zeros like: dtype=float | 8 elements | 1,039.4 | 190.8 | 5.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,374.5 | 4,474.0 | 5.45× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,697.8 | 495.1 | 5.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,523.5 | 463.0 | 5.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,649.0 | 851.5 | 5.46× faster |
| zeros like: dtype=bool | 8 elements | 1,095.7 | 199.7 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,361.5 | 430.0 | 5.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,445.0 | 443.5 | 5.51× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,393.0 | 433.5 | 5.52× faster |
| zeros like: dtype=int | 8 elements | 1,044.4 | 189.0 | 5.53× faster |
| zeros like: dtype=bool | 512 elements | 1,111.6 | 200.7 | 5.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,877.0 | 880.5 | 5.54× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,462.5 | 443.5 | 5.55× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,062.5 | 191.0 | 5.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,730.5 | 850.0 | 5.57× faster |
| around | 3 elements | 976.9 | 174.4 | 5.60× faster |
| in-place left shift | 3 elements | 906.5 | 161.5 | 5.61× faster |
| zeros like: dtype=float | 512 elements | 1,239.1 | 220.5 | 5.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,881.0 | 868.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,293.0 | 407.0 | 5.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,847.0 | 7,248.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,272.0 | 403.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,445.5 | 433.0 | 5.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,924.8 | 868.7 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,434.0 | 429.0 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,150.7 | 202.4 | 5.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,624.0 | 458.0 | 5.73× faster |
| interp.periodic | 3 elements | 9,227.8 | 1,605.4 | 5.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,071.2 | 3,653.0 | 5.77× faster |
| Arguments: interp period | 8 elements | 9,394.9 | 1,628.4 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,325.0 | 402.5 | 5.78× faster |
| zeros like: dtype=int | 512 elements | 1,254.0 | 216.6 | 5.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,551.5 | 1,638.5 | 5.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,191.9 | 545.6 | 5.85× faster |
| argmax | 3 elements | 884.0 | 150.9 | 5.86× faster |
| operator.matmul | 3 elements | 743.7 | 126.9 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,765.0 | 813.0 | 5.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,478.1 | 11,462.9 | 5.89× faster |
| Array method: all | 3 elements | 1,010.8 | 171.6 | 5.89× faster |
| argmin | 3 elements | 892.2 | 150.4 | 5.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,664.5 | 786.0 | 5.93× faster |
| Output reuse: mean | 512 × 3, float64 | 10,988.1 | 1,844.7 | 5.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,511.8 | 1,419.9 | 5.99× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,574.6 | 428.7 | 6.01× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,483.3 | 11,381.5 | 6.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,596.4 | 429.6 | 6.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.5 | 471.3 | 6.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,067.8 | 671.6 | 6.06× faster |
| sum | 1,024 elements | 1,581.7 | 259.3 | 6.10× faster |
| isclose | 1,024 elements | 17,160.5 | 2,795.5 | 6.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,365.0 | 384.0 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,680.5 | 597.0 | 6.16× faster |
| hstack | 3 elements | 1,197.0 | 193.7 | 6.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,161.3 | 349.0 | 6.19× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,148.1 | 3,250.7 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,763.0 | 606.5 | 6.20× faster |
| in-place bitwise or | 3 elements | 864.5 | 139.0 | 6.22× faster |
| 2D vector cross product | pre-existing rows | 439.5 | 70.6 | 6.23× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,243.8 | 2,908.6 | 6.27× faster |
| inner | 3 elements | 742.0 | 118.0 | 6.29× faster |
| Array method: mean | 3 elements | 1,876.7 | 297.8 | 6.30× faster |
| in-place bitwise and | 3 elements | 879.5 | 139.0 | 6.33× faster |
| in-place right shift | 3 elements | 901.0 | 142.0 | 6.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,858.9 | 9,698.9 | 6.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,570.1 | 401.6 | 6.40× faster |
| ptp | 3 elements | 1,958.1 | 305.7 | 6.41× faster |
| Output reuse: take | 512 × 3, float64 | 3,612.8 | 562.9 | 6.42× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,788.0 | 3,541.3 | 6.43× faster |
| std | 1,024 elements | 10,853.1 | 1,675.4 | 6.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,864.5 | 595.5 | 6.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,773.0 | 5,649.7 | 6.51× faster |
| in-place bitwise xor | 3 elements | 907.0 | 139.0 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,249.5 | 342.5 | 6.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,205.5 | 942.4 | 6.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,985.7 | 9,562.9 | 6.59× faster |
| tile | 1,024 elements | 2,791.4 | 423.3 | 6.59× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,110.6 | 1,375.3 | 6.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,273.7 | 644.4 | 6.63× faster |
| ones like | 3 elements | 1,099.4 | 165.1 | 6.66× faster |
| ravel multi index | 1,024 elements | 5,673.7 | 849.9 | 6.68× faster |
| zeros like | 1,024 elements | 1,203.5 | 179.4 | 6.71× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,823.1 | 271.5 | 6.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,067.5 | 754.3 | 6.72× faster |
| Output reuse: all | 512 × 3, float64 | 8,357.6 | 1,236.1 | 6.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,444.5 | 359.0 | 6.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,828.3 | 265.6 | 6.88× faster |
| round | 3 elements | 920.7 | 133.0 | 6.92× faster |
| Output reuse: amin | 512 × 3, float64 | 18,805.5 | 2,707.3 | 6.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,384.5 | 339.5 | 7.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,612.1 | 228.2 | 7.06× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,269.2 | 603.5 | 7.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,291.5 | 1,593.5 | 7.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,290.1 | 604.2 | 7.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,999.5 | 422.0 | 7.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,658.0 | 232.9 | 7.12× faster |
| ones | 3 elements | 775.5 | 107.7 | 7.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,761.6 | 244.6 | 7.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,931.5 | 407.0 | 7.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,460.0 | 201.8 | 7.23× faster |
| isneginf | 3 elements | 1,228.9 | 169.6 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,376.5 | 327.0 | 7.27× faster |
| indices | 2 × 2 | 2,286.7 | 314.1 | 7.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,486.0 | 339.5 | 7.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,644.5 | 360.5 | 7.34× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,535.4 | 207.3 | 7.41× faster |
| nansum | 1,024 elements, finite/NaN | 7,443.9 | 1,004.5 | 7.41× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,609.3 | 485.5 | 7.43× faster |
| cumsum | 3 elements | 1,354.0 | 181.9 | 7.44× faster |
| Output reuse: prod | 8 × 3, float64 | 1,799.8 | 241.4 | 7.46× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,846.0 | 381.5 | 7.46× faster |
| random.uniform | 3 elements | 1,615.8 | 216.2 | 7.47× faster |
| Output reuse: all | 8 × 3, float64 | 1,821.9 | 241.6 | 7.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,455.5 | 325.5 | 7.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,609.0 | 345.5 | 7.55× faster |
| 3D vector dot product | pre-existing rows | 520.5 | 68.9 | 7.55× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,233.6 | 163.2 | 7.56× faster |
| Output reuse: amin | 8 × 3, float64 | 2,058.2 | 272.2 | 7.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,399.5 | 317.0 | 7.57× faster |
| clip | 3 elements | 1,706.0 | 224.8 | 7.59× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,311.5 | 4,255.3 | 7.59× faster |
| Arguments: unique options | 512 elements | 31,384.0 | 4,128.0 | 7.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,563.0 | 337.0 | 7.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,558.2 | 204.5 | 7.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,372.0 | 310.5 | 7.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,751.0 | 3,501.0 | 7.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,490.5 | 325.5 | 7.65× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,712.8 | 1,658.2 | 7.67× faster |
| unique: return index | 8 elements | 4,824.2 | 629.2 | 7.67× faster |
| Output reuse: any | 8 × 3, float64 | 1,809.2 | 235.6 | 7.68× faster |
| prod | 3 elements | 1,251.8 | 160.3 | 7.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,261.5 | 288.0 | 7.85× faster |
| dot | 3 elements | 541.1 | 68.9 | 7.85× faster |
| diagflat | 32 elements | 4,166.1 | 527.7 | 7.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,468.0 | 312.5 | 7.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 289.5 | 7.92× faster |
| mean | 1,024 elements | 2,593.0 | 324.8 | 7.98× faster |
| 2D vector dot product | pre-existing rows | 545.4 | 68.3 | 7.99× faster |
| zeros like | 3 elements | 931.1 | 116.2 | 8.01× faster |
| Output reuse: amax | 8 × 3, float64 | 2,101.1 | 262.0 | 8.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,776.4 | 589.7 | 8.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,390.5 | 292.0 | 8.19× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,512.6 | 1,038.9 | 8.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,559.0 | 1,861.0 | 8.36× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,764.9 | 566.2 | 8.42× faster |
| Output reuse: amax | 512 × 3, float64 | 18,806.6 | 2,229.6 | 8.43× faster |
| diagflat | 3 elements | 3,636.9 | 429.3 | 8.47× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,469.3 | 173.3 | 8.48× faster |
| linspace: dtype=int64 | 8 samples | 5,640.2 | 661.9 | 8.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,812.6 | 2,321.5 | 8.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,820.0 | 563.2 | 8.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,248.0 | 1,779.0 | 8.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.5 | 439.0 | 8.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,425.5 | 279.5 | 8.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,882.5 | 443.0 | 8.76× faster |
| any | 3 elements | 1,896.0 | 215.0 | 8.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,840.5 | 3,214.5 | 8.97× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,690.4 | 188.2 | 8.98× faster |
| determinant | 3 × 3 | 2,374.6 | 264.3 | 8.98× faster |
| linalg.det | 3 × 3 | 2,380.8 | 264.7 | 8.99× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,723.8 | 524.7 | 9.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,714.8 | 2,292.1 | 9.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,039.5 | 2,210.3 | 9.07× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,680.8 | 2,169.7 | 9.07× faster |
| isposinf | 3 elements | 1,552.2 | 170.4 | 9.11× faster |
| 3D vector squared length | pre-existing rows | 589.8 | 64.6 | 9.13× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,690.3 | 619.1 | 9.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,429.3 | 2,220.1 | 9.20× faster |
| 2D vector squared length | pre-existing rows | 589.9 | 64.1 | 9.20× faster |
| linspace: dtype=float64 | 8 samples | 4,759.0 | 515.7 | 9.23× faster |
| squared length | 3 elements | 591.0 | 63.2 | 9.35× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,870.4 | 198.2 | 9.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,170.0 | 441.0 | 9.46× faster |
| cumprod | 3 elements | 1,297.7 | 137.0 | 9.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,587.7 | 165.6 | 9.59× faster |
| Output reuse: prod | 512 × 3, float64 | 8,509.7 | 881.5 | 9.65× faster |
| linspace: dtype=bool | 8 samples | 5,273.0 | 541.9 | 9.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,749.6 | 179.2 | 9.76× faster |
| linspace: endpoint=False | 8 samples | 3,870.8 | 387.8 | 9.98× faster |
| any | 1,024 elements | 2,183.9 | 214.8 | 10.17× faster |
| Output reuse: any | 512 × 3, float64 | 7,510.9 | 734.1 | 10.23× faster |
| allclose | 1,024 elements | 19,134.7 | 1,864.9 | 10.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,851.5 | 265.5 | 10.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,065.5 | 192.2 | 10.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,856.5 | 265.2 | 10.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,366.5 | 1,421.5 | 10.81× faster |
| linspace: retstep=True | 8 samples | 4,523.7 | 418.2 | 10.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,312.5 | 1,391.0 | 11.01× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,855.2 | 346.2 | 11.14× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,275.3 | 563.3 | 11.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,845.5 | 344.7 | 11.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,902.5 | 256.3 | 11.32× faster |
| amin | 3 elements | 1,266.9 | 110.6 | 11.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,986.0 | 2,526.5 | 11.47× faster |
| amax | 3 elements | 1,261.4 | 109.7 | 11.50× faster |
| sum | 3 elements | 1,283.6 | 111.3 | 11.53× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,040.5 | 2,323.0 | 11.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,393.0 | 1,058.5 | 11.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,539.0 | 1,054.0 | 11.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,553.5 | 466.5 | 11.90× faster |
| tile | 3 elements | 2,302.5 | 192.1 | 11.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,087.0 | 1,073.5 | 12.19× faster |
| mean | 3 elements | 2,241.4 | 183.1 | 12.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,393.5 | 1,006.0 | 12.32× faster |
| nansum | 3 elements, finite/NaN | 3,617.7 | 292.0 | 12.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,771.0 | 1,066.0 | 12.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,505.5 | 4,671.7 | 12.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,333.4 | 20,926.1 | 12.97× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,611.2 | 4,653.6 | 13.02× faster |
| linalg.norm | 3 elements | 1,035.7 | 79.1 | 13.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,612.0 | 1,037.5 | 13.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,156.7 | 4,800.6 | 13.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,838.9 | 1,203.3 | 13.16× faster |
| argwhere | 3 elements | 1,908.9 | 145.0 | 13.16× faster |
| 3D vector length (norm) | pre-existing rows | 1,049.8 | 79.2 | 13.26× faster |
| roll | 1,024 elements | 6,558.9 | 493.5 | 13.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,460.9 | 4,607.6 | 13.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,044.5 | 4,711.6 | 13.38× faster |
| unique: axis=0, return counts | 512 × 2 | 195,475.0 | 14,601.0 | 13.39× faster |
| 2D vector length (norm) | pre-existing rows | 1,047.9 | 78.2 | 13.40× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,213.2 | 4,703.4 | 13.44× faster |
| random.seed | seed value | 1,382.6 | 102.3 | 13.52× faster |
| all | 3 elements | 1,671.6 | 123.4 | 13.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,601.8 | 4,670.1 | 13.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,489.0 | 986.0 | 13.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,352.1 | 4,700.1 | 13.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,870.0 | 354.0 | 13.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,930.7 | 212.6 | 13.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,068.5 | 1,091.5 | 13.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,272.0 | 1,097.5 | 13.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,527.5 | 972.0 | 13.92× faster |
| distance | 3 elements | 1,547.6 | 111.0 | 13.94× faster |
| Output reuse: mean | 8 × 3, float64 | 3,772.6 | 270.5 | 13.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,530.0 | 322.5 | 14.05× faster |
| unique: axis=0, return index | 512 × 2 | 205,035.0 | 14,427.4 | 14.21× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 66,114.7 | 4,643.4 | 14.24× faster |
| 2D vector squared distance | pre-existing rows | 1,008.1 | 70.7 | 14.26× faster |
| 3D vector squared distance | pre-existing rows | 1,023.1 | 71.3 | 14.35× faster |
| 3D vector distance | pre-existing rows | 1,594.1 | 110.7 | 14.40× faster |
| 2D vector distance | pre-existing rows | 1,585.0 | 109.9 | 14.42× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,483.3 | 4,806.3 | 14.46× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,043.7 | 4,749.6 | 14.54× faster |
| squared distance | 3 elements | 1,050.2 | 71.5 | 14.69× faster |
| unravel index | 1,024 elements | 15,373.8 | 1,036.2 | 14.84× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,563.2 | 168.7 | 15.19× faster |
| random.randint | 3 elements | 4,242.5 | 278.2 | 15.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,603.7 | 14,868.6 | 15.37× faster |
| normalize | 3 elements | 1,821.8 | 118.2 | 15.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,794.5 | 755.5 | 15.61× faster |
| 3D vector normalization | pre-existing rows | 1,863.1 | 118.3 | 15.75× faster |
| roll | 3 elements | 5,735.6 | 362.3 | 15.83× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,007.0 | 4,585.2 | 16.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,629.5 | 719.0 | 16.17× faster |
| 2D vector normalization | pre-existing rows | 1,891.6 | 116.6 | 16.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,327.0 | 758.0 | 16.26× faster |
| linspace | 3 elements | 4,113.6 | 251.7 | 16.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,146.5 | 733.5 | 16.56× faster |
| Output reuse: var | 8 × 3, float64 | 9,551.7 | 566.0 | 16.88× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,156.3 | 185.8 | 16.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,970.7 | 3,583.2 | 17.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,249.3 | 835.2 | 17.06× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,240.8 | 3,548.3 | 17.26× faster |
| nanmin | 3 elements, finite/NaN | 2,418.1 | 138.9 | 17.41× faster |
| unique: return counts | 8 elements | 8,805.7 | 502.3 | 17.53× faster |
| nanmax | 3 elements, finite/NaN | 2,414.7 | 137.2 | 17.60× faster |
| Output reuse: std | 8 × 3, float64 | 10,233.7 | 580.8 | 17.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,082.0 | 740.0 | 17.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,010.2 | 3,506.7 | 17.68× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,664.5 | 263.5 | 17.70× faster |
| Arguments: unique equal nan | 8 elements | 8,397.6 | 468.4 | 17.93× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,844.2 | 3,465.6 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,959.0 | 708.5 | 18.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,987.0 | 710.0 | 18.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,901.0 | 698.5 | 18.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,445.1 | 858.6 | 20.32× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,934.3 | 485.9 | 20.45× faster |
| Arguments: unique options | 8 elements | 17,281.8 | 843.1 | 20.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,739.5 | 518.0 | 20.73× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,811.5 | 614.0 | 20.87× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,880.3 | 2,821.7 | 20.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,343.5 | 541.5 | 20.95× faster |
| Array protocol: contains | 3 int64 elements | 1,432.8 | 66.6 | 21.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,623.0 | 490.5 | 21.66× faster |
| Arguments: var correction | 8 × 3, float64 | 9,779.1 | 441.1 | 22.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,373.5 | 467.0 | 22.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,733.0 | 570.0 | 22.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,188.5 | 498.5 | 22.44× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,766.2 | 419.1 | 23.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,159.2 | 429.1 | 23.68× faster |
| Arguments: std correction | 8 × 3, float64 | 10,298.1 | 433.2 | 23.77× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,200.5 | 570.5 | 24.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,261.5 | 567.0 | 25.15× faster |
| isclose | 3 elements | 13,517.3 | 497.5 | 27.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,341.0 | 2,063.6 | 27.79× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,128.5 | 2,041.7 | 28.47× faster |
| unique | 3 elements | 7,656.0 | 267.7 | 28.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,495.4 | 1,949.8 | 30.51× faster |
| std | 3 elements | 9,120.0 | 288.2 | 31.64× faster |
| allclose | 3 elements | 15,260.4 | 350.1 | 43.59× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,879.4 | 932.3 | 44.92× faster |
| unique: axis=0, return index | 8 × 2 | 32,028.9 | 663.8 | 48.25× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,482.6 | 907.5 | 55.63× faster |
| unique: axis=0, return counts | 8 × 2 | 38,394.7 | 677.7 | 56.65× faster |
| cross | 3 elements | 14,662.1 | 124.9 | 117.39× faster |
| 3D vector cross product | pre-existing rows | 14,650.6 | 124.7 | 117.49× faster |
| Array protocol: repr | 3 int64 elements | 19,048.5 | 104.5 | 182.28× faster |
| coplanar | 4 points | 20,366.5 | 67.8 | 300.39× faster |
| coplanar | 1,024 points | 1,181,031.4 | 1,704.7 | 692.81× faster |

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
