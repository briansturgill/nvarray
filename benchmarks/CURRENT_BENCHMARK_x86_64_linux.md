# nvarray full benchmark (x86_64, linux)

**2026-12-16 06:49 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.09× faster** · Average nvarray vs NumPy: **5.00× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.4 | 86.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.2 | 87.9 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.7 | 85.9 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.1 | 87.2 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 48.2 | 1.03× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 140.8 | 143.5 | 1.02× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 139.0 | 140.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.1 | 1.00× slower |
| divmod **NumPy wins** | 1,024 elements | 10,191.5 | 10,200.0 | 1.00× slower |
| Arguments: bincount weights | 512 elements | 1,044.8 | 1,038.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,070.3 | 24,901.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 216.3 | 207.8 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,996.0 | 66,850.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,944.6 | 59,769.8 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,761.5 | 21,372.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,927.1 | 12,894.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,702.6 | 2,495.7 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,581.4 | 15,871.3 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.2 | 120.7 | 1.12× faster |
| Array method: tolist | 3 elements | 129.1 | 114.7 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 125.9 | 1.13× faster |
| Array method: transpose | 3 elements | 233.8 | 205.1 | 1.14× faster |
| floor divide | 1,024 elements | 8,979.1 | 7,858.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 235.7 | 205.5 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.0 | 152.8 | 1.15× faster |
| Array method: reshape | 1,024 elements | 207.2 | 179.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 288.0 | 249.3 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 139.9 | 120.8 | 1.16× faster |
| integer subtract | 1,024 elements, int64 | 663.6 | 551.0 | 1.20× faster |
| isnan | 1,024 elements | 579.6 | 480.9 | 1.21× faster |
| square | 1,024 elements | 668.6 | 554.6 | 1.21× faster |
| trunc | 3 elements | 387.0 | 315.1 | 1.23× faster |
| integer maximum | 1,024 elements, int64 | 712.4 | 578.9 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.9 | 1,272.2 | 1.25× faster |
| Array method: tobytes | 3 elements | 109.0 | 87.5 | 1.25× faster |
| integer minimum | 1,024 elements, int64 | 717.4 | 574.6 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,170.5 | 2,518.4 | 1.26× faster |
| square | 3 elements | 385.8 | 305.8 | 1.26× faster |
| logical not | 1,024 elements | 1,076.1 | 850.1 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,328.5 | 45,943.8 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,597.3 | 9,887.9 | 1.27× faster |
| floor divide | 3 elements | 399.2 | 313.0 | 1.28× faster |
| integer operator.subtract | 1,024 elements, int64 | 692.4 | 541.7 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,359.3 | 51,055.5 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 895.0 | 695.5 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 406.5 | 314.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,558.0 | 1,187.0 | 1.31× faster |
| divide | 1,024 elements | 943.4 | 715.7 | 1.32× faster |
| true divide | 1,024 elements | 945.9 | 715.8 | 1.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 947.0 | 716.5 | 1.32× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,093.5 | 824.5 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,501.7 | 9,414.4 | 1.33× faster |
| integer true divide | 1,024 elements, int64 | 2,379.2 | 1,790.7 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,391.2 | 1,790.2 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 754.3 | 564.6 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.5 | 116.9 | 1.34× faster |
| sqrt | 1,024 elements | 1,151.1 | 859.3 | 1.34× faster |
| Array method: reshape | 3 elements | 210.2 | 156.9 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 384.8 | 287.0 | 1.34× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,389.0 | 1,779.1 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 389.0 | 288.4 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.9 | 116.3 | 1.35× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 965.0 | 709.5 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 762.9 | 559.9 | 1.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,507.4 | 9,094.7 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,441.7 | 1,047.1 | 1.38× faster |
| Array method: ravel | 3 elements | 139.5 | 100.5 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 524.4 | 373.9 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.7 | 449.5 | 1.40× faster |
| hypot | 1,024 elements | 9,093.9 | 6,479.1 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.3 | 98.4 | 1.41× faster |
| Output reuse: square | 512 × 3, float64 | 766.5 | 545.3 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,126.0 | 2,223.0 | 1.41× faster |
| indices | 32 × 32 | 3,160.2 | 2,240.7 | 1.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,981.0 | 3,526.0 | 1.41× faster |
| Output reuse: multiply | 512 × 3, float64 | 946.7 | 669.1 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,246.5 | 880.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,907.0 | 3,460.0 | 1.42× faster |
| ceil | 1,024 elements | 601.1 | 423.4 | 1.42× faster |
| isfinite | 1,024 elements | 617.6 | 434.8 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 719.8 | 505.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,217.5 | 2,246.0 | 1.43× faster |
| Output reuse: abs | 512 × 3, float64 | 768.6 | 530.5 | 1.45× faster |
| array | 3 elements | 336.8 | 232.3 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 541.0 | 372.2 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,306.6 | 893.8 | 1.46× faster |
| floor | 1,024 elements | 623.5 | 424.8 | 1.47× faster |
| float64 | scalar 3 | 134.4 | 91.1 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,389.0 | 939.0 | 1.48× faster |
| sqrt out | 512 elements | 777.9 | 525.1 | 1.48× faster |
| float64 | scalar 1,024 | 134.1 | 90.1 | 1.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 833.4 | 558.5 | 1.49× faster |
| normalize | 1,024 elements | 2,573.7 | 1,717.4 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,034.2 | 685.5 | 1.51× faster |
| iterable | 3 elements | 126.4 | 83.4 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 543.5 | 358.5 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 824.1 | 543.5 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 660.1 | 434.8 | 1.52× faster |
| zeros | 1,024 elements | 284.5 | 186.6 | 1.52× faster |
| in-place floor divide | 1,024 elements | 1,958.0 | 1,281.5 | 1.53× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,135.5 | 1,397.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,357.8 | 3,497.8 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,061.5 | 3,293.0 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 947.2 | 609.7 | 1.55× faster |
| iterable | 1,024 elements | 128.8 | 82.9 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,279.7 | 2,107.3 | 1.56× faster |
| integer add | 1,024 elements, int64 | 624.4 | 400.1 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 572.6 | 366.9 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,830.5 | 1,168.5 | 1.57× faster |
| nvarray | 3 elements | 169.0 | 107.7 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,528.5 | 3,516.5 | 1.57× faster |
| zeros | 3 elements | 170.5 | 108.4 | 1.57× faster |
| less equal | 1,024 elements | 540.9 | 343.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.4 | 245.9 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,042.5 | 656.2 | 1.59× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 860.5 | 538.5 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 856.0 | 535.5 | 1.60× faster |
| Output reuse: isfinite | 512 × 3, float64 | 695.1 | 434.1 | 1.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,554.5 | 3,467.5 | 1.60× faster |
| add | 3 elements | 369.5 | 230.4 | 1.60× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,233.0 | 766.2 | 1.61× faster |
| Output reuse: remainder | 8 × 3, float64 | 805.2 | 500.0 | 1.61× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,617.8 | 2,230.0 | 1.62× faster |
| empty | 1,024 elements | 197.8 | 121.9 | 1.62× faster |
| equal | 1,024 elements | 558.8 | 344.0 | 1.62× faster |
| subtract | 1,024 elements | 762.1 | 467.3 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 522.7 | 320.2 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,351.5 | 3,275.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,485.5 | 3,349.0 | 1.64× faster |
| empty | 3 elements | 167.9 | 102.4 | 1.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,206.8 | 735.7 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,124.7 | 1,290.8 | 1.65× faster |
| integer negative | 1,024 elements, int64 | 546.1 | 330.8 | 1.65× faster |
| log | 1,024 elements | 6,104.9 | 3,684.0 | 1.66× faster |
| isinf | 1,024 elements | 609.2 | 367.0 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,834.4 | 5,283.8 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,147.0 | 10,206.5 | 1.68× faster |
| rint | 1,024 elements | 633.8 | 376.2 | 1.68× faster |
| Output reuse: add | 512 × 3, float64 | 950.0 | 563.0 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 768.9 | 454.1 | 1.69× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,443.4 | 848.6 | 1.70× faster |
| ndim | 1,024 elements | 181.1 | 106.3 | 1.70× faster |
| ndim | 3 elements | 181.2 | 106.3 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 522.5 | 306.1 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,304.6 | 1,349.8 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 959.5 | 561.5 | 1.71× faster |
| multiply | 3 elements | 369.5 | 215.8 | 1.71× faster |
| in-place power | 1,024 elements | 802.0 | 468.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,555.5 | 906.5 | 1.72× faster |
| trunc | 1,024 elements | 656.5 | 381.7 | 1.72× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.4 | 328.0 | 1.72× faster |
| Array method: astype | 1,024 elements | 817.7 | 471.5 | 1.73× faster |
| Output reuse: invert | 512 × 3, int64 | 721.5 | 414.4 | 1.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,278.0 | 1,879.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,587.5 | 909.0 | 1.75× faster |
| empty like | 3 elements | 278.7 | 159.5 | 1.75× faster |
| not equal | 1,024 elements | 550.6 | 314.9 | 1.75× faster |
| var | 3 elements | 8,466.8 | 4,835.6 | 1.75× faster |
| bincount | 3 elements | 355.1 | 202.5 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,651.5 | 4,922.5 | 1.76× faster |
| less | 1,024 elements | 552.8 | 314.4 | 1.76× faster |
| exp | 1,024 elements | 6,063.7 | 3,446.7 | 1.76× faster |
| Output reuse: rint | 512 × 3, float64 | 769.8 | 437.2 | 1.76× faster |
| negative | 1,024 elements | 535.6 | 304.1 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 450.5 | 255.3 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,625.0 | 920.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,470.0 | 832.0 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,804.9 | 1,587.4 | 1.77× faster |
| subtract | 3 elements | 368.3 | 208.2 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,921.5 | 9,561.5 | 1.77× faster |
| var | 1,024 elements | 10,156.1 | 5,730.8 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 2,526.7 | 1,425.1 | 1.77× faster |
| Array method: min | 1,024 elements | 740.2 | 417.0 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 595.8 | 334.5 | 1.78× faster |
| greater | 1,024 elements | 560.0 | 314.3 | 1.78× faster |
| greater equal | 1,024 elements | 562.5 | 315.0 | 1.79× faster |
| integer operator.negative | 1,024 elements, int64 | 576.8 | 323.0 | 1.79× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,226.5 | 685.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,361.1 | 759.6 | 1.79× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,147.6 | 1,196.6 | 1.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,383.5 | 770.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,799.5 | 2,114.5 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,534.1 | 2,520.0 | 1.80× faster |
| frombuffer.writable | 1,024 elements | 234.5 | 130.3 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.5 | 773.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,118.5 | 2,839.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,647.0 | 910.5 | 1.81× faster |
| fromiter | 3 elements | 540.8 | 298.9 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,515.0 | 837.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,454.5 | 802.5 | 1.81× faster |
| size | 3 elements | 219.4 | 120.9 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.6 | 208.8 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 512.7 | 281.6 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,210.0 | 664.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,368.0 | 750.0 | 1.82× faster |
| fabs | 3 elements | 378.0 | 207.2 | 1.82× faster |
| concatenate | 1,024 elements | 1,045.4 | 572.5 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 758.1 | 414.3 | 1.83× faster |
| integer operator.add | 1,024 elements, int64 | 718.4 | 392.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,113.5 | 2,792.0 | 1.83× faster |
| random.rand | 1,024 elements | 6,206.3 | 3,382.8 | 1.83× faster |
| signbit | 1,024 elements | 562.5 | 306.4 | 1.84× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 964.0 | 525.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 456.3 | 248.4 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.5 | 766.5 | 1.84× faster |
| where | 1,024 elements | 1,705.2 | 925.1 | 1.84× faster |
| frombuffer.writable | 3 elements | 236.9 | 128.3 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,407.0 | 9,422.0 | 1.85× faster |
| size | 1,024 elements | 222.1 | 120.2 | 1.85× faster |
| Array method: copy | 3 elements | 241.9 | 130.8 | 1.85× faster |
| 3D vector addition | pre-existing rows | 399.7 | 216.0 | 1.85× faster |
| Array method: max | 1,024 elements | 738.1 | 397.8 | 1.86× faster |
| 2D vector addition | pre-existing rows | 398.8 | 214.7 | 1.86× faster |
| Array method: flatten | 3 elements | 247.4 | 132.7 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 468.9 | 251.2 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 759.0 | 1.87× faster |
| abs | 1,024 elements | 576.7 | 307.8 | 1.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,388.3 | 13,515.2 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,186.0 | 1,163.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 530.2 | 282.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 621.5 | 330.5 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,093.5 | 581.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,512.5 | 803.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 476.8 | 253.1 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,322.0 | 701.0 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,177.0 | 1,153.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,522.0 | 805.5 | 1.89× faster |
| where(condition): 1d | 512 elements | 1,449.3 | 767.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,285.0 | 679.0 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 554.4 | 292.7 | 1.89× faster |
| nvarray | 1,024 elements | 327.9 | 173.1 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,008.5 | 530.5 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,134.9 | 596.3 | 1.90× faster |
| logical xor | 3 elements | 370.0 | 193.9 | 1.91× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.5 | 286.8 | 1.91× faster |
| sinh | 3 elements | 409.4 | 214.1 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,540.0 | 802.5 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,564.0 | 814.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,253.0 | 4,816.5 | 1.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,781.9 | 13,417.1 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.1 | 407.4 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,247.0 | 648.0 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,201.9 | 13,608.3 | 1.93× faster |
| expm1 | 3 elements | 389.9 | 202.2 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,071.5 | 555.5 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,451.5 | 752.5 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,839.0 | 1,985.5 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 284.8 | 147.2 | 1.93× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,061.5 | 548.5 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,369.5 | 706.5 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.5 | 206.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,148.5 | 10,381.5 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,319.0 | 679.5 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,483.5 | 763.5 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,938.5 | 1,510.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,236.5 | 4,744.0 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.2 | 205.0 | 1.95× faster |
| interp.periodic | 1,024 elements | 37,748.4 | 19,347.3 | 1.95× faster |
| integer less | 1,024 elements, int64 | 649.7 | 332.8 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.0 | 757.5 | 1.95× faster |
| left shift | 1,024 elements | 659.2 | 337.5 | 1.95× faster |
| arcsinh | 3 elements | 419.5 | 214.6 | 1.95× faster |
| integer add | 3 elements, int64 | 364.6 | 186.5 | 1.95× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.5 | 757.5 | 1.96× faster |
| Array method: all | 1,024 elements | 1,327.4 | 678.1 | 1.96× faster |
| Arguments: fromiter count | 8 Python integers | 717.0 | 365.8 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,906.0 | 1,991.0 | 1.96× faster |
| absolute | 1,024 elements | 606.3 | 308.9 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,399.5 | 710.7 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 651.3 | 330.3 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,575.5 | 798.5 | 1.97× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,359.0 | 688.5 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,738.5 | 2,400.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 395.0 | 200.0 | 1.97× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,380.1 | 697.5 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,734.5 | 876.5 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,108.0 | 559.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,697.5 | 2,369.5 | 1.98× faster |
| log | 3 elements | 387.5 | 194.9 | 1.99× faster |
| Arguments: tobytes order | 512 × 3, float64 | 946.9 | 476.2 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 396.9 | 199.4 | 1.99× faster |
| fmin | 1,024 elements | 759.4 | 380.8 | 1.99× faster |
| logical or | 3 elements | 381.8 | 191.4 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,657.0 | 10,856.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,936.5 | 1,471.5 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 396.2 | 198.0 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,426.0 | 2,710.2 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,103.5 | 2,049.5 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 755.2 | 376.8 | 2.00× faster |
| operator.divmod | 3 elements | 998.4 | 497.8 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 664.8 | 331.4 | 2.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 804.8 | 401.1 | 2.01× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 536.2 | 266.9 | 2.01× faster |
| divide | 3 elements | 357.2 | 177.7 | 2.01× faster |
| true divide | 3 elements | 357.2 | 177.7 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,155.0 | 2,062.5 | 2.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,996.5 | 990.5 | 2.02× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 992.0 | 492.0 | 2.02× faster |
| Output reuse: arcsin | 8 × 3, float64 | 575.8 | 285.5 | 2.02× faster |
| Output reuse: greater | 512 × 3, float64 | 809.0 | 401.1 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,990.5 | 1,482.0 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 665.0 | 329.5 | 2.02× faster |
| log1p | 3 elements | 393.8 | 195.0 | 2.02× faster |
| rint | 3 elements | 373.9 | 185.1 | 2.02× faster |
| deg2rad | 3 elements | 330.5 | 163.6 | 2.02× faster |
| radians | 3 elements | 330.3 | 163.5 | 2.02× faster |
| Output reuse: log10 | 8 × 3, float64 | 614.9 | 304.2 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,414.0 | 698.5 | 2.02× faster |
| column stack | 1,024 elements | 2,682.4 | 1,324.7 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 320.5 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,454.5 | 2,195.5 | 2.03× faster |
| integer multiply | 3 elements, int64 | 365.1 | 179.9 | 2.03× faster |
| log10 | 3 elements | 395.0 | 194.6 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,791.5 | 1,373.0 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 640.0 | 314.0 | 2.04× faster |
| log2 | 3 elements | 390.9 | 191.5 | 2.04× faster |
| cumprod | 1,024 elements | 5,184.7 | 2,539.8 | 2.04× faster |
| Output reuse: radians | 8 × 3, float64 | 403.3 | 197.5 | 2.04× faster |
| fmax | 1,024 elements | 766.2 | 375.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,456.5 | 1,688.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,983.0 | 1,456.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,934.5 | 1,431.5 | 2.05× faster |
| integer remainder | 3 elements, int64 | 385.6 | 188.0 | 2.05× faster |
| integer mod | 3 elements, int64 | 385.5 | 187.9 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,399.5 | 1,654.5 | 2.05× faster |
| integer divmod | 3 elements, int64 | 946.1 | 459.7 | 2.06× faster |
| sin out | 8 elements | 453.5 | 220.0 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 796.7 | 386.0 | 2.06× faster |
| Output reuse: divide | 8 × 3, float64 | 626.3 | 303.3 | 2.06× faster |
| invert | 1,024 elements | 555.8 | 268.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,028.5 | 1,464.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,963.0 | 10,612.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,355.0 | 1,621.0 | 2.07× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,844.8 | 891.1 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,239.0 | 1,564.0 | 2.07× faster |
| empty like | 1,024 elements | 328.8 | 158.2 | 2.08× faster |
| integer operator.greater | 1,024 elements, int64 | 680.6 | 326.9 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,158.0 | 556.0 | 2.08× faster |
| arcsin | 3 elements | 384.2 | 184.4 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,557.0 | 1,706.5 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,145.5 | 549.5 | 2.08× faster |
| Array method: astype | 3 elements | 308.9 | 148.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,801.0 | 1,820.5 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,345.5 | 10,221.0 | 2.09× faster |
| take | 1,024 elements | 2,280.5 | 1,090.8 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,789.0 | 854.5 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,993.0 | 1,905.5 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,357.5 | 647.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,621.5 | 2,201.5 | 2.10× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.2 | 165.6 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,163.5 | 552.5 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 862.5 | 409.5 | 2.11× faster |
| integer subtract | 3 elements, int64 | 363.2 | 172.2 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,499.0 | 2,132.0 | 2.11× faster |
| copy | 3 elements | 426.8 | 202.1 | 2.11× faster |
| where(condition): 1d | 8 elements | 372.4 | 176.1 | 2.11× faster |
| signbit | 3 elements | 376.9 | 178.2 | 2.12× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,343.2 | 5,834.2 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 579.1 | 273.7 | 2.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 691.1 | 326.3 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,898.0 | 1,840.1 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,173.0 | 1,497.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 365.1 | 172.1 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 414.0 | 195.0 | 2.12× faster |
| right shift | 3 elements | 366.6 | 172.6 | 2.12× faster |
| arctan | 3 elements | 391.5 | 184.3 | 2.12× faster |
| integer power | 3 elements, int64 | 365.6 | 172.1 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,106.0 | 1,928.5 | 2.13× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,073.3 | 504.1 | 2.13× faster |
| Arguments: transpose axes | 8 × 3, float64 | 468.4 | 219.9 | 2.13× faster |
| rad2deg | 3 elements | 331.1 | 155.4 | 2.13× faster |
| Arguments: take clip | 512 × 3, float64 | 2,417.6 | 1,133.0 | 2.13× faster |
| frombuffer | 1,024 elements | 250.1 | 117.2 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,221.5 | 1,509.5 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,228.0 | 1,511.5 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,317.0 | 616.5 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 858.0 | 401.5 | 2.14× faster |
| frombuffer | 3 elements | 252.6 | 118.1 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 695.3 | 325.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,629.0 | 2,163.0 | 2.14× faster |
| Output reuse: add | 8 × 3, float64 | 639.8 | 298.8 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.7 | 219.8 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 386.8 | 180.5 | 2.14× faster |
| degrees | 3 elements | 330.6 | 154.2 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 419.0 | 195.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,557.5 | 2,121.0 | 2.15× faster |
| exp | 3 elements | 388.2 | 180.6 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 704.8 | 327.2 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 802.5 | 372.5 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,644.5 | 8,642.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,281.5 | 9,399.5 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,255.0 | 4,289.0 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,376.5 | 637.5 | 2.16× faster |
| Output reuse: multiply | 8 × 3, float64 | 628.0 | 290.8 | 2.16× faster |
| bitwise not | 1,024 elements | 577.5 | 267.1 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,810.5 | 2,221.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 854.5 | 394.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,872.5 | 2,249.5 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.0 | 539.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,746.5 | 8,629.5 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,289.5 | 1,513.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,322.5 | 1,528.0 | 2.17× faster |
| Arguments: interp period | 512 elements | 16,515.7 | 7,592.9 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,183.0 | 4,216.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,894.5 | 869.5 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.5 | 548.5 | 2.18× faster |
| bitwise invert | 1,024 elements | 579.6 | 265.7 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,282.0 | 1,504.0 | 2.18× faster |
| Output reuse: subtract | 8 × 3, float64 | 638.4 | 292.4 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,911.0 | 10,035.0 | 2.18× faster |
| fmin.different | 1,024 elements | 712.3 | 326.1 | 2.18× faster |
| isnan | 3 elements | 393.7 | 180.1 | 2.19× faster |
| pow | 1,024 elements | 17,096.3 | 7,819.3 | 2.19× faster |
| power | 1,024 elements | 17,095.7 | 7,812.8 | 2.19× faster |
| left shift | 3 elements | 373.3 | 170.3 | 2.19× faster |
| floor | 3 elements | 338.5 | 154.0 | 2.20× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,055.2 | 480.0 | 2.20× faster |
| hypot | 3 elements | 376.0 | 171.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,854.0 | 2,205.5 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,301.0 | 590.5 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.5 | 542.5 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,331.5 | 603.5 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,079.5 | 1,394.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,224.5 | 1,458.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,997.5 | 9,494.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,797.5 | 1,717.0 | 2.21× faster |
| searchsorted | 1,024 elements | 13,624.6 | 6,152.9 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 794.0 | 358.5 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,187.0 | 1,889.5 | 2.22× faster |
| concatenate | 3 elements | 587.7 | 265.1 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,849.5 | 9,855.5 | 2.22× faster |
| argmax | 1,024 elements | 1,127.6 | 508.2 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 575.9 | 259.5 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,249.0 | 1,914.0 | 2.22× faster |
| Array method: copy | 1,024 elements | 419.4 | 188.9 | 2.22× faster |
| integer not equal | 1,024 elements, int64 | 608.0 | 273.8 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,888.5 | 2,199.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,126.0 | 22,547.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,799.5 | 2,156.5 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,798.5 | 808.0 | 2.23× faster |
| Array method: flatten | 1,024 elements | 434.0 | 194.9 | 2.23× faster |
| isfinite | 3 elements | 393.5 | 176.7 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,101.5 | 8,126.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,865.0 | 2,183.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,443.0 | 22,623.5 | 2.23× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,925.9 | 5,348.7 | 2.23× faster |
| bitwise or | 3 elements | 363.7 | 162.8 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 799.6 | 357.9 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 789.5 | 353.0 | 2.24× faster |
| ceil | 3 elements | 341.1 | 152.5 | 2.24× faster |
| Output reuse: less | 512 × 3, float64 | 801.7 | 358.3 | 2.24× faster |
| arctan2 | 3 elements | 458.7 | 204.9 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,886.5 | 1,735.0 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 406.8 | 181.6 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 803.8 | 358.8 | 2.24× faster |
| bitwise and | 3 elements | 363.5 | 162.2 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,707.5 | 1,208.0 | 2.24× faster |
| random.uniform | 1,024 elements | 7,826.9 | 3,492.1 | 2.24× faster |
| Output reuse: equal | 512 × 3, float64 | 799.9 | 356.7 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,788.5 | 1,242.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 837.5 | 373.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,263.0 | 562.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,114.0 | 8,060.0 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,134.2 | 1,839.5 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,626.0 | 1,611.0 | 2.25× faster |
| arcsin | 1,024 elements | 6,199.5 | 2,753.1 | 2.25× faster |
| bitwise xor | 3 elements | 367.1 | 162.9 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 559.8 | 248.1 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,422.5 | 1,515.0 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,356.0 | 1,925.5 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,067.5 | 1,797.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 824.0 | 364.0 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.5 | 550.5 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,848.5 | 1,257.5 | 2.27× faster |
| diff | 1,024 elements | 2,232.0 | 984.6 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.5 | 552.5 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,239.0 | 545.5 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,254.0 | 552.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,280.0 | 1,443.0 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 595.8 | 262.1 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.5 | 1,539.0 | 2.27× faster |
| integer absolute | 1,024 elements, int64 | 596.5 | 262.2 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,208.5 | 1,406.5 | 2.28× faster |
| unique: return counts | 512 elements | 12,318.8 | 5,399.7 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.5 | 559.5 | 2.28× faster |
| integer operator.multiply | 1,024 elements, int64 | 834.9 | 365.4 | 2.28× faster |
| isinf | 3 elements | 398.1 | 174.1 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.0 | 543.5 | 2.29× faster |
| reshape | 1,024 elements | 633.6 | 276.4 | 2.29× faster |
| nonzero | 3 elements | 508.4 | 221.7 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.5 | 551.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,763.0 | 767.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,538.0 | 5,454.5 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,869.0 | 1,247.5 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.0 | 537.0 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 396.3 | 172.2 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,306.5 | 567.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 877.0 | 380.0 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,259.5 | 545.5 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,929.5 | 834.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,289.5 | 1,854.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,835.5 | 2.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,245.7 | 1,400.7 | 2.32× faster |
| bitwise and | 1,024 elements | 663.6 | 286.3 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 394.8 | 170.3 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,795.0 | 1,205.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,339.5 | 7,469.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,391.5 | 7,060.5 | 2.32× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 715.1 | 308.0 | 2.32× faster |
| arcsinh | 1,024 elements | 17,924.6 | 7,720.0 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 564.5 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,560.5 | 1,961.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.5 | 548.5 | 2.33× faster |
| bitwise xor | 1,024 elements | 669.4 | 287.0 | 2.33× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,392.6 | 4,024.6 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,274.5 | 546.0 | 2.33× faster |
| atleast 1d | 1,024 elements | 242.5 | 103.8 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,846.0 | 1,217.5 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.0 | 554.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,492.9 | 11,323.9 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 423.5 | 181.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.0 | 540.5 | 2.34× faster |
| sqrt out | 8 elements | 373.3 | 159.3 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.5 | 548.5 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,615.5 | 688.5 | 2.35× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,121.6 | 2,182.7 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,105.0 | 1,748.5 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,237.0 | 526.5 | 2.35× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,211.5 | 515.5 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 408.4 | 173.6 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,861.5 | 8,010.5 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 386.4 | 164.1 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,263.5 | 536.5 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,167.5 | 8,126.5 | 2.36× faster |
| add | 1,024 elements | 750.4 | 318.0 | 2.36× faster |
| cos | 3 elements | 342.4 | 145.1 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,655.5 | 1,972.0 | 2.36× faster |
| atleast 1d | 3 elements | 243.5 | 103.1 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,176.0 | 1,344.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,318.5 | 10,704.0 | 2.37× faster |
| copy | 1,024 elements | 648.1 | 273.7 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,228.0 | 518.5 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,871.5 | 1,212.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,837.0 | 1,197.0 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,685.5 | 2,398.0 | 2.37× faster |
| bitwise or | 1,024 elements | 667.5 | 281.5 | 2.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 418.0 | 176.0 | 2.38× faster |
| arccos | 3 elements | 338.5 | 142.4 | 2.38× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 655.0 | 275.5 | 2.38× faster |
| operator.floordiv | 3 elements | 413.1 | 173.7 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,908.0 | 1,222.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,858.0 | 2,040.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,191.5 | 10,578.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,803.0 | 7,892.5 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 434.5 | 182.0 | 2.39× faster |
| divmod | 3 elements | 938.6 | 393.1 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 386.8 | 161.9 | 2.39× faster |
| integer operator.not equal | 1,024 elements, int64 | 637.1 | 266.2 | 2.39× faster |
| atleast 2d | 1,024 elements | 469.5 | 196.1 | 2.39× faster |
| sin | 3 elements | 355.1 | 148.3 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,948.0 | 1,648.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,273.5 | 531.5 | 2.40× faster |
| atleast 2d | 3 elements | 468.5 | 195.4 | 2.40× faster |
| Output reuse: sign | 8 × 3, float64 | 404.5 | 168.7 | 2.40× faster |
| operator.right shift | 3 elements | 395.4 | 164.9 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,075.0 | 1,698.0 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 393.5 | 163.9 | 2.40× faster |
| operator.xor | 1,024 elements | 667.4 | 277.9 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,784.0 | 7,403.5 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 551.5 | 2.40× faster |
| integer operator.equal | 1,024 elements, int64 | 640.8 | 266.5 | 2.40× faster |
| unravel index | 3 elements | 776.6 | 322.9 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,909.5 | 2,041.0 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 461.0 | 2.41× faster |
| squared distance | 1,024 elements | 1,597.1 | 663.8 | 2.41× faster |
| logical and | 3 elements | 381.4 | 158.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,517.5 | 7,684.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 859.5 | 356.5 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,912.5 | 1,207.0 | 2.41× faster |
| transpose | 16 × 64 | 364.1 | 150.8 | 2.41× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,103.0 | 456.7 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,316.5 | 545.0 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 645.5 | 267.0 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 633.5 | 261.5 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,229.5 | 3,394.5 | 2.42× faster |
| right shift | 1,024 elements | 757.9 | 312.6 | 2.42× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 797.0 | 328.7 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,887.5 | 1,603.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 532.5 | 2.43× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.9 | 159.8 | 2.43× faster |
| integer operator.power | 3 elements, int64 | 386.4 | 159.1 | 2.43× faster |
| integer equal | 3 elements, int64 | 366.4 | 150.8 | 2.43× faster |
| where(condition): 2d | 512 × 2 | 5,485.5 | 2,256.8 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,265.5 | 520.5 | 2.43× faster |
| shape | 3 elements | 202.6 | 83.2 | 2.44× faster |
| integer not equal | 3 elements, int64 | 365.9 | 150.1 | 2.44× faster |
| shape | 1,024 elements | 203.1 | 83.3 | 2.44× faster |
| vstack | 1,024 elements | 2,383.7 | 977.6 | 2.44× faster |
| copysign | 3 elements | 414.2 | 169.8 | 2.44× faster |
| integer greater | 3 elements, int64 | 368.1 | 150.9 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 381.7 | 156.4 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,323.5 | 3,409.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,256.5 | 514.5 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,286.0 | 935.5 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 526.5 | 2.44× faster |
| isscalar | 1,024 elements | 688.4 | 281.6 | 2.44× faster |
| bitwise not | 3 elements | 333.5 | 136.4 | 2.45× faster |
| invert | 3 elements | 333.3 | 136.1 | 2.45× faster |
| pow | 3 elements | 411.7 | 168.0 | 2.45× faster |
| integer less | 3 elements, int64 | 367.0 | 149.7 | 2.45× faster |
| power | 3 elements | 411.2 | 167.7 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,091.1 | 852.3 | 2.45× faster |
| integer positive | 3 elements, int64 | 332.1 | 135.3 | 2.45× faster |
| bitwise invert | 3 elements | 334.1 | 136.1 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 919.5 | 374.5 | 2.46× faster |
| transpose | 1 × 3 | 367.0 | 149.3 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,062.5 | 7,347.5 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 387.0 | 157.3 | 2.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,829.5 | 1,556.5 | 2.46× faster |
| log1p | 1,024 elements | 8,396.2 | 3,411.8 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,076.0 | 6,934.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,653.0 | 7,574.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,416.0 | 7,879.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,028.5 | 7,314.0 | 2.46× faster |
| isscalar | 3 elements | 687.1 | 278.7 | 2.47× faster |
| integer minimum | 3 elements, int64 | 373.2 | 151.0 | 2.47× faster |
| positive | 3 elements | 334.4 | 135.2 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,291.5 | 521.5 | 2.48× faster |
| in-place right shift | 1,024 elements | 1,326.5 | 535.5 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,280.5 | 516.0 | 2.48× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,383.0 | 556.5 | 2.49× faster |
| integer less equal | 3 elements, int64 | 374.9 | 150.7 | 2.49× faster |
| less equal | 3 elements | 377.4 | 151.7 | 2.49× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.5 | 151.3 | 2.49× faster |
| copysign | 1,024 elements | 1,264.4 | 508.1 | 2.49× faster |
| greater | 3 elements | 378.5 | 152.1 | 2.49× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,314.0 | 528.0 | 2.49× faster |
| not equal | 3 elements | 376.8 | 151.4 | 2.49× faster |
| where(condition): 2d | 8 × 2 | 665.3 | 267.3 | 2.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,018.5 | 1,614.5 | 2.49× faster |
| equal | 3 elements | 378.5 | 151.9 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,203.0 | 10,113.5 | 2.49× faster |
| result type | 1,024 elements | 184.2 | 73.9 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 635.4 | 254.8 | 2.49× faster |
| integer maximum | 3 elements, int64 | 372.6 | 149.4 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,341.5 | 537.5 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,381.5 | 10,166.0 | 2.50× faster |
| result type | 3 elements | 183.3 | 73.4 | 2.50× faster |
| operator.left shift | 3 elements | 401.4 | 160.6 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,313.0 | 1,725.0 | 2.50× faster |
| less | 3 elements | 379.2 | 151.6 | 2.50× faster |
| integer greater equal | 3 elements, int64 | 374.6 | 149.7 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,984.0 | 9,967.0 | 2.51× faster |
| greater equal | 3 elements | 378.4 | 150.9 | 2.51× faster |
| matmul | 1,024 elements | 837.4 | 333.7 | 2.51× faster |
| sign | 3 elements | 341.8 | 136.2 | 2.51× faster |
| minimum | 3 elements | 382.0 | 152.2 | 2.51× faster |
| integer abs | 3 elements, int64 | 330.8 | 131.8 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.1 | 157.2 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,831.0 | 1,522.5 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,942.5 | 6,733.0 | 2.52× faster |
| logical and | 1,024 elements | 1,602.4 | 636.7 | 2.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,786.0 | 709.5 | 2.52× faster |
| integer absolute | 3 elements, int64 | 331.8 | 131.7 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,733.0 | 1,481.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,283.5 | 2,095.5 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,506.7 | 993.8 | 2.52× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,432.0 | 2,153.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,531.0 | 2,192.0 | 2.52× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.5 | 450.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,029.0 | 7,519.5 | 2.53× faster |
| diagonal | 32 × 32 | 614.1 | 242.6 | 2.53× faster |
| diagonal | 1 × 3 | 613.6 | 242.4 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,888.7 | 745.3 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,042.5 | 1,988.0 | 2.54× faster |
| multiply | 1,024 elements | 747.2 | 294.3 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,381.0 | 543.0 | 2.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,044.0 | 6,701.5 | 2.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.0 | 149.4 | 2.54× faster |
| interp.unordered | 3 elements | 795.4 | 312.6 | 2.54× faster |
| reshape | 3 elements | 651.0 | 255.7 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,543.5 | 2,176.5 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 938.3 | 368.3 | 2.55× faster |
| maximum | 3 elements | 380.9 | 149.5 | 2.55× faster |
| operator.xor | 3 elements | 399.5 | 156.8 | 2.55× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,149.0 | 8,298.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.5 | 333.5 | 2.55× faster |
| integer negative | 3 elements, int64 | 352.2 | 138.1 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,312.0 | 9,140.5 | 2.55× faster |
| frombuffer.offset | 1,024 elements | 476.7 | 186.8 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,077.5 | 1,988.5 | 2.55× faster |
| Output reuse: rint | 8 × 3, float64 | 396.0 | 155.0 | 2.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,059.5 | 804.5 | 2.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 660.0 | 257.5 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,888.8 | 3,463.3 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,292.5 | 503.5 | 2.57× faster |
| integer operator.bitwise or | 3 elements, int64 | 401.2 | 156.2 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,371.5 | 2,089.0 | 2.57× faster |
| logical xor | 1,024 elements | 1,588.9 | 617.7 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.5 | 503.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,185.5 | 1,236.5 | 2.58× faster |
| flip | 1,024 elements | 412.7 | 160.0 | 2.58× faster |
| logical not | 3 elements | 356.3 | 138.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,270.5 | 491.5 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,927.0 | 1,518.5 | 2.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,318.5 | 9,778.0 | 2.59× faster |
| Output reuse: abs | 8 × 3, float64 | 390.2 | 150.5 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,476.5 | 9,825.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,161.5 | 1,219.0 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,039.5 | 6,954.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,643.0 | 1,404.0 | 2.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,093.2 | 1,191.2 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,326.0 | 510.5 | 2.60× faster |
| Output reuse: invert | 8 × 3, int64 | 380.6 | 146.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,128.0 | 434.0 | 2.60× faster |
| frombuffer.offset | 3 elements | 480.7 | 184.9 | 2.60× faster |
| interp | 3 elements | 797.8 | 306.8 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 876.5 | 337.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.0 | 405.5 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 708.5 | 272.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,851.5 | 9,534.0 | 2.61× faster |
| Output reuse: positive | 8 × 3, float64 | 387.5 | 148.6 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,398.5 | 2,068.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,562.0 | 9,399.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,901.5 | 8,763.5 | 2.61× faster |
| log2 | 1,024 elements | 7,465.0 | 2,856.5 | 2.61× faster |
| abs | 3 elements | 343.7 | 131.4 | 2.62× faster |
| tan | 3 elements | 389.1 | 148.7 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,271.0 | 1,250.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,192.5 | 1,218.0 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.9 | 149.8 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,404.0 | 2,060.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,881.5 | 1,859.5 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,345.5 | 1,273.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,003.5 | 1,903.5 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 499.0 | 2.63× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,975.7 | 751.0 | 2.63× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,432.8 | 3,584.4 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,494.0 | 2,087.5 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,158.0 | 6,515.5 | 2.63× faster |
| maximum | 1,024 elements | 705.3 | 267.7 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.5 | 496.5 | 2.64× faster |
| dot | 1,024 elements | 618.3 | 234.4 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,892.0 | 9,435.0 | 2.64× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,355.0 | 513.5 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 523.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,779.0 | 8,615.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,420.0 | 9,227.0 | 2.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,191.5 | 6,495.0 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 406.5 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,455.5 | 549.5 | 2.65× faster |
| minimum | 1,024 elements | 712.0 | 268.8 | 2.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,913.5 | 1,476.3 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,748.5 | 1,413.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,421.0 | 8,823.5 | 2.65× faster |
| absolute | 3 elements | 343.5 | 129.4 | 2.65× faster |
| fmin | 3 elements | 447.9 | 168.7 | 2.66× faster |
| around.decimals | 3 elements | 2,341.5 | 881.3 | 2.66× faster |
| fmax | 3 elements | 447.4 | 168.3 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,292.5 | 1,238.5 | 2.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,853.5 | 4,081.4 | 2.66× faster |
| mod | 3 elements | 388.8 | 146.2 | 2.66× faster |
| operator.right shift | 1,024 elements | 806.5 | 303.2 | 2.66× faster |
| squeeze | 1 × 3 | 284.9 | 107.1 | 2.66× faster |
| remainder | 3 elements | 388.5 | 145.9 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 715.0 | 268.5 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.5 | 409.0 | 2.66× faster |
| arange | 3 elements | 354.2 | 132.8 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,473.5 | 2,427.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.5 | 396.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,681.5 | 4,747.5 | 2.67× faster |
| flip | 3 elements | 412.5 | 154.4 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.0 | 400.5 | 2.67× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,023.5 | 7,090.0 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,394.5 | 1,637.0 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,948.5 | 7,053.5 | 2.69× faster |
| array equal | 1,024 elements | 1,602.9 | 596.3 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.0 | 1,708.5 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.5 | 483.0 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,848.2 | 4,775.3 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 399.4 | 148.4 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,379.5 | 1,255.5 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.5 | 413.5 | 2.69× faster |
| sqrt | 3 elements | 326.6 | 121.2 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 407.0 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.5 | 402.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,325.5 | 490.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,585.5 | 1,693.0 | 2.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 806.0 | 297.4 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 412.2 | 152.0 | 2.71× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.1 | 147.9 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,653.0 | 6,877.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 408.5 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,333.0 | 491.0 | 2.71× faster |
| integer operator.less | 3 elements, int64 | 394.5 | 145.3 | 2.72× faster |
| round.decimals | 3 elements | 2,370.1 | 872.3 | 2.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,440.5 | 530.0 | 2.72× faster |
| Output reuse: negative | 8 × 3, float64 | 409.0 | 150.3 | 2.72× faster |
| integer operator.greater | 3 elements, int64 | 396.0 | 145.5 | 2.72× faster |
| Output reuse: isinf | 8 × 3, float64 | 398.3 | 146.2 | 2.72× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 697.5 | 256.0 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 395.9 | 145.3 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,464.5 | 1,638.0 | 2.73× faster |
| count nonzero | 3 elements | 270.5 | 99.2 | 2.73× faster |
| integer operator.not equal | 3 elements, int64 | 394.9 | 144.8 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,311.5 | 480.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.0 | 1,674.0 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 343.2 | 125.5 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,372.0 | 2,327.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,469.0 | 2,361.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 719.5 | 262.5 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,559.0 | 1,298.0 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 400.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.5 | 1,382.5 | 2.75× faster |
| integer operator.invert | 3 elements, int64 | 353.4 | 128.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,410.0 | 2,327.5 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,477.5 | 1,622.5 | 2.76× faster |
| negative | 3 elements | 343.9 | 124.4 | 2.76× faster |
| integer operator.positive | 3 elements, int64 | 352.2 | 127.3 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.5 | 396.5 | 2.77× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,880.1 | 5,372.5 | 2.77× faster |
| integer operator.greater equal | 3 elements, int64 | 404.2 | 145.8 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 396.5 | 2.77× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,015.1 | 366.0 | 2.77× faster |
| integer positive | 1,024 elements, int64 | 575.3 | 207.4 | 2.77× faster |
| arccos | 1,024 elements | 6,355.7 | 2,290.7 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,218.0 | 1,159.1 | 2.78× faster |
| array equiv | 1,024 elements | 1,961.8 | 706.3 | 2.78× faster |
| argwhere | 1,024 elements | 5,196.2 | 1,870.7 | 2.78× faster |
| 2D vector unary plus | pre-existing rows | 354.6 | 127.4 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,377.5 | 494.5 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 343.2 | 123.2 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,406.0 | 504.5 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 355.1 | 127.4 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,370.5 | 1,208.5 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 671.5 | 240.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,722.5 | 8,136.0 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.0 | 394.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,501.5 | 8,050.0 | 2.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 682.5 | 243.5 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 734.5 | 262.0 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 732.0 | 261.0 | 2.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,428.0 | 5,494.5 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,909.0 | 1,391.5 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 739.0 | 263.0 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,163.5 | 6,801.0 | 2.82× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,955.0 | 693.5 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,064.0 | 377.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,402.5 | 5,455.0 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,204.4 | 780.7 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,807.5 | 8,423.0 | 2.83× faster |
| arange | 1,024 elements | 669.2 | 236.7 | 2.83× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,176.0 | 415.4 | 2.83× faster |
| around.decimals | 1,024 elements | 3,658.4 | 1,292.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,333.0 | 1,529.5 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 352.3 | 124.3 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,061.5 | 1,077.5 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 425.5 | 2.84× faster |
| random.rand | 3 elements | 497.7 | 175.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.0 | 429.0 | 2.85× faster |
| round.decimals | 1,024 elements | 3,663.7 | 1,285.7 | 2.85× faster |
| linspace: dtype=bool | 512 samples | 5,950.6 | 2,086.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,344.5 | 1,522.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,669.5 | 1,285.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,377.0 | 1,531.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,646.5 | 1,275.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,109.5 | 2,829.5 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,627.3 | 3,358.5 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,525.0 | 1,577.5 | 2.87× faster |
| fliplr | 1,024 elements | 349.9 | 121.9 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.0 | 428.5 | 2.87× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 730.0 | 254.0 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.5 | 419.0 | 2.87× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,191.1 | 2,499.3 | 2.88× faster |
| Output reuse: sign | 512 × 3, float64 | 1,620.7 | 563.2 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,144.0 | 1,092.5 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,919.0 | 5,184.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,297.0 | 1,493.0 | 2.88× faster |
| integer divide | 3 elements, int64 | 832.5 | 289.2 | 2.88× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,477.9 | 513.2 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,345.0 | 2,895.0 | 2.88× faster |
| linspace: dtype=float64 | 512 samples | 5,429.8 | 1,882.0 | 2.89× faster |
| integer true divide | 3 elements, int64 | 831.5 | 288.2 | 2.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,375.0 | 476.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,401.0 | 485.5 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,367.5 | 1,513.0 | 2.89× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,041.2 | 360.3 | 2.89× faster |
| Arguments: unique equal nan | 512 elements | 11,155.1 | 3,858.5 | 2.89× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,492.0 | 1,206.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.5 | 413.5 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,421.0 | 1,526.0 | 2.90× faster |
| column stack | 3 elements | 1,649.6 | 569.0 | 2.90× faster |
| diag | 3 elements | 1,023.2 | 352.4 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,548.0 | 1,221.5 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,440.0 | 495.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.5 | 1,520.0 | 2.91× faster |
| fliplr | 3 elements | 354.7 | 121.9 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.5 | 372.0 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 372.7 | 128.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,984.5 | 5,133.5 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,184.0 | 1,432.5 | 2.92× faster |
| squared length | 1,024 elements | 662.0 | 226.6 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,575.0 | 1,566.0 | 2.92× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,952.6 | 668.3 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,393.0 | 1,502.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,417.0 | 1,510.5 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,537.5 | 1,893.5 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.5 | 451.5 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,228.5 | 420.0 | 2.92× faster |
| argmin | 1,024 elements | 1,122.9 | 382.9 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,457.0 | 1,519.5 | 2.93× faster |
| vstack | 3 elements | 1,857.6 | 633.1 | 2.93× faster |
| linspace: dtype=int64 | 512 samples | 6,633.5 | 2,260.2 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,331.5 | 453.5 | 2.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,621.5 | 2,255.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,789.0 | 1,289.5 | 2.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 991.3 | 337.3 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,957.5 | 6,100.0 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.5 | 423.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 849.7 | 288.3 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 411.5 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,222.0 | 414.5 | 2.95× faster |
| random.randint | 1,024 elements | 11,449.2 | 3,883.5 | 2.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,250.0 | 423.7 | 2.95× faster |
| sign | 1,024 elements | 1,193.5 | 404.2 | 2.95× faster |
| eye | 2 × 2 | 994.2 | 336.7 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,837.5 | 4,347.5 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.5 | 407.5 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,336.5 | 451.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.5 | 368.0 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 432.7 | 146.1 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,371.5 | 463.0 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,391.5 | 469.5 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,824.1 | 615.4 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,426.0 | 480.5 | 2.97× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,281.0 | 431.5 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 406.0 | 2.97× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 730.0 | 245.5 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 441.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 430.0 | 2.98× faster |
| array equal | 3 elements | 1,191.7 | 399.5 | 2.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,435.0 | 2,157.0 | 2.98× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,007.0 | 1,343.0 | 2.98× faster |
| vecdot | 1,024 elements | 804.7 | 269.7 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,782.5 | 1,938.0 | 2.98× faster |
| operator.matmul | 1,024 elements | 887.9 | 297.2 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,559.5 | 1,525.0 | 2.99× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,721.5 | 1,913.5 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 362.5 | 2.99× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,161.2 | 721.9 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,938.5 | 1,315.5 | 2.99× faster |
| inner | 1,024 elements | 855.7 | 285.5 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,129.0 | 6,048.5 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,164.6 | 721.1 | 3.00× faster |
| ptp | 1,024 elements | 2,391.1 | 796.4 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 600.2 | 199.8 | 3.00× faster |
| broadcast arrays | 1,024 elements | 1,053.0 | 350.1 | 3.01× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,586.0 | 1,191.5 | 3.01× faster |
| diag | 32 elements | 1,337.2 | 444.1 | 3.01× faster |
| in-place floor divide | 3 elements | 904.5 | 300.0 | 3.02× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,552.4 | 846.5 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,610.5 | 1,528.0 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,703.5 | 1,226.5 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.5 | 378.5 | 3.02× faster |
| Array method: prod | 3 elements | 625.9 | 207.1 | 3.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.0 | 1,791.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,410.5 | 466.5 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.0 | 428.5 | 3.02× faster |
| array equiv | 3 elements | 1,505.3 | 497.6 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.5 | 405.0 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,722.0 | 1,229.0 | 3.03× faster |
| flatnonzero | 3 elements | 898.3 | 296.6 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.5 | 423.0 | 3.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,606.5 | 7,124.5 | 3.03× faster |
| expm1 | 1,024 elements | 7,483.6 | 2,466.5 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,385.5 | 1,773.0 | 3.04× faster |
| Arguments: index range | 512 × 3, float64 | 26,843.8 | 8,831.5 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,733.0 | 1,226.5 | 3.04× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,463.7 | 480.9 | 3.04× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,094.5 | 359.1 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,630.5 | 1,518.0 | 3.05× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 656.2 | 215.1 | 3.05× faster |
| broadcast arrays | 3 elements | 1,070.5 | 350.3 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,725.5 | 1,218.5 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 997.5 | 325.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,352.5 | 441.0 | 3.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,283.5 | 418.5 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,754.5 | 1,223.5 | 3.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,020.5 | 1,309.0 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,658.0 | 4,443.5 | 3.07× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,318.0 | 428.5 | 3.08× faster |
| bool | scalar 3 | 255.9 | 83.1 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,933.5 | 1,277.0 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,458.0 | 6,966.0 | 3.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,538.8 | 823.3 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,020.5 | 1,301.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 1,013.1 | 327.8 | 3.09× faster |
| Arguments: searchsorted right | 512 elements | 944.2 | 305.5 | 3.09× faster |
| Output reuse: fmin | 8 × 3, float64 | 653.5 | 211.4 | 3.09× faster |
| integer operator.true divide | 3 elements, int64 | 857.8 | 277.1 | 3.10× faster |
| isneginf | 1,024 elements | 1,793.0 | 578.1 | 3.10× faster |
| bool | scalar 1,024 | 255.4 | 82.3 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,941.0 | 1,591.0 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.5 | 423.5 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,092.0 | 1,638.5 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,975.5 | 1,278.5 | 3.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,962.5 | 1,274.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,529.5 | 1,455.0 | 3.11× faster |
| nanmax | 1,024 elements, finite/NaN | 2,777.3 | 891.4 | 3.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 652.2 | 208.9 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 416.0 | 3.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,798.0 | 1,216.0 | 3.12× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 656.4 | 210.1 | 3.12× faster |
| distance | 1,024 elements | 2,283.3 | 730.8 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,297.0 | 414.5 | 3.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,899.4 | 606.4 | 3.13× faster |
| Output reuse: round | 512 × 3, float64 | 1,403.1 | 447.4 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,655.0 | 1,480.5 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,404.0 | 446.5 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,810.0 | 1,528.0 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,371.0 | 435.0 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,094.5 | 1,615.5 | 3.15× faster |
| Arguments: index range | 8 × 3, float64 | 2,061.8 | 653.7 | 3.15× faster |
| Array method: prod | 1,024 elements | 1,666.2 | 527.2 | 3.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.5 | 1,190.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,912.0 | 1,233.0 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 678.7 | 213.9 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,766.5 | 1,186.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,398.0 | 1,699.5 | 3.18× faster |
| stack | 1,024 elements | 2,674.8 | 840.9 | 3.18× faster |
| 2D vector negation | pre-existing rows | 363.5 | 114.2 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,046.5 | 1,271.0 | 3.18× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,592.8 | 500.0 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 406.0 | 3.19× faster |
| trace | 32 × 32 | 987.8 | 309.9 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,939.0 | 1,235.5 | 3.19× faster |
| 3D vector negation | pre-existing rows | 363.8 | 114.1 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.5 | 412.5 | 3.19× faster |
| fmin.different | 3 elements | 403.0 | 126.2 | 3.19× faster |
| Array method: sum | 1,024 elements | 789.4 | 247.1 | 3.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,406.5 | 1,377.5 | 3.20× faster |
| ix  | 1,024 elements | 1,937.0 | 605.5 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,412.5 | 5,754.5 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,263.0 | 394.5 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,087.0 | 339.5 | 3.20× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.8 | 116.6 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,892.0 | 1,214.0 | 3.21× faster |
| diff | 3 elements | 1,675.8 | 521.9 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,382.0 | 5,722.5 | 3.21× faster |
| operator.left shift | 1,024 elements | 712.6 | 221.4 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,598.1 | 496.5 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 398.0 | 3.22× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,043.9 | 323.7 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,056.0 | 1,257.5 | 3.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,381.0 | 428.0 | 3.23× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 998.0 | 309.0 | 3.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,230.5 | 999.0 | 3.23× faster |
| ix  | 3 elements | 1,906.4 | 589.2 | 3.24× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,382.8 | 426.8 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,647.5 | 1,122.5 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,358.0 | 417.5 | 3.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,365.4 | 8,104.3 | 3.25× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,395.1 | 427.9 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,371.5 | 420.5 | 3.26× faster |
| integer operator.positive | 1,024 elements, int64 | 623.4 | 191.1 | 3.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,251.5 | 1,303.0 | 3.26× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,563.5 | 5,681.5 | 3.27× faster |
| Array protocol: contains | 1,024 int64 elements | 1,793.5 | 547.6 | 3.28× faster |
| log10 | 1,024 elements | 9,368.8 | 2,860.1 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,545.5 | 1,387.0 | 3.28× faster |
| all | 1,024 elements | 2,057.9 | 627.9 | 3.28× faster |
| Output reuse: stack | 8 × 3, float64 | 2,173.8 | 662.6 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,346.5 | 409.5 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,924.9 | 585.1 | 3.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,513.1 | 459.6 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,909.0 | 1,187.0 | 3.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,070.5 | 1,842.5 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,968.5 | 1,200.5 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,098.0 | 1,239.5 | 3.31× faster |
| moveaxis | 1 × 3 | 2,079.8 | 628.4 | 3.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,555.3 | 469.9 | 3.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,166.5 | 1,861.0 | 3.31× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,564.0 | 3,479.2 | 3.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,166.0 | 1,251.0 | 3.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,556.9 | 467.1 | 3.33× faster |
| cumsum | 1,024 elements | 3,918.1 | 1,175.4 | 3.33× faster |
| in-place left shift | 1,024 elements | 1,159.5 | 347.5 | 3.34× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,070.7 | 917.1 | 3.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,805.5 | 538.7 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,672.0 | 4,078.9 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,342.5 | 400.0 | 3.36× faster |
| moveaxis | 16 × 64 | 2,138.2 | 636.2 | 3.36× faster |
| linspace: retstep=True | 512 samples | 5,086.7 | 1,505.6 | 3.38× faster |
| trace | 1 × 3 | 982.4 | 290.6 | 3.38× faster |
| full like | 1,024 elements | 1,174.9 | 347.3 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,173.5 | 346.5 | 3.39× faster |
| in-place power | 3 elements | 468.0 | 138.0 | 3.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,754.5 | 1,401.5 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,977.0 | 877.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,858.0 | 1,136.5 | 3.39× faster |
| take | 3 elements | 864.5 | 254.6 | 3.40× faster |
| full | 1,024 elements | 1,028.3 | 302.8 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,654.5 | 1,075.9 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,230.5 | 362.0 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,955.0 | 869.3 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,079.5 | 611.5 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,821.5 | 1,415.0 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,523.0 | 3,673.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,247.0 | 952.0 | 3.41× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,240.5 | 363.5 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,870.5 | 1,427.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,768.0 | 3,447.5 | 3.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 633.0 | 185.2 | 3.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,811.0 | 1,407.0 | 3.42× faster |
| nanmin | 1,024 elements, finite/NaN | 2,772.4 | 807.2 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,743.0 | 3,708.5 | 3.44× faster |
| isposinf | 1,024 elements | 2,208.8 | 641.6 | 3.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,054.5 | 6,115.0 | 3.44× faster |
| cross | 1,024 × 3 | 23,017.3 | 6,683.7 | 3.44× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,433.5 | 416.0 | 3.45× faster |
| eye | 32 × 32 | 1,509.9 | 435.8 | 3.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,808.5 | 5,715.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,784.5 | 3,397.5 | 3.47× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,420.5 | 409.0 | 3.47× faster |
| Arguments: fromiter count | 512 Python integers | 10,289.5 | 2,959.1 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,267.5 | 5,536.0 | 3.48× faster |
| Array method: min | 3 elements | 563.8 | 161.9 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 908.2 | 260.5 | 3.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,846.0 | 1,389.0 | 3.49× faster |
| sin out | 512 elements | 4,099.8 | 1,174.7 | 3.49× faster |
| Output reuse: minimum | 8 × 3, float64 | 651.1 | 186.3 | 3.49× faster |
| Output reuse: maximum | 8 × 3, float64 | 652.3 | 186.6 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,707.5 | 3,634.5 | 3.50× faster |
| hstack | 1,024 elements | 1,881.4 | 537.5 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,117.5 | 319.0 | 3.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,210.9 | 915.0 | 3.51× faster |
| rollaxis | 16 × 64 | 618.8 | 176.3 | 3.51× faster |
| Output reuse: argmax | 8 × 3, float64 | 911.8 | 259.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,614.5 | 3,580.5 | 3.52× faster |
| Array method: max | 3 elements | 560.3 | 158.9 | 3.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,656.5 | 1,320.5 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,936.5 | 5,648.0 | 3.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,878.1 | 1,097.7 | 3.53× faster |
| Array method: any | 3 elements | 1,168.4 | 330.7 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,694.0 | 3,307.5 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,553.0 | 6,079.0 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,730.0 | 5,551.0 | 3.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,587.0 | 7,755.5 | 3.56× faster |
| intp | scalar 3 | 290.4 | 81.6 | 3.56× faster |
| sin | 1,024 elements | 6,835.8 | 1,919.8 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,864.5 | 523.4 | 3.56× faster |
| logical or | 1,024 elements | 1,599.9 | 448.9 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,782.0 | 3,302.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,469.5 | 3,214.0 | 3.57× faster |
| rollaxis | 1 × 3 | 626.0 | 175.4 | 3.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,572.4 | 719.0 | 3.58× faster |
| int64 | scalar 3 | 290.5 | 81.1 | 3.58× faster |
| intp | scalar 1,024 | 290.6 | 81.1 | 3.58× faster |
| int64 | scalar 1,024 | 290.5 | 80.8 | 3.60× faster |
| Output reuse: cos | 512 × 3, float64 | 10,661.8 | 2,964.7 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,606.0 | 3,224.0 | 3.60× faster |
| Output reuse: sin | 512 × 3, float64 | 10,435.1 | 2,893.8 | 3.61× faster |
| stack | 3 elements | 1,794.5 | 496.9 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,655.0 | 1,288.5 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,564.0 | 1,263.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,706.0 | 1,302.0 | 3.61× faster |
| linspace: endpoint=False | 512 samples | 4,595.7 | 1,268.3 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,159.5 | 3,352.5 | 3.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,381.7 | 380.7 | 3.63× faster |
| linalg.norm | 1,024 elements | 1,146.4 | 315.7 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,948.0 | 1,084.5 | 3.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,784.0 | 5,982.0 | 3.64× faster |
| Array protocol: iter | 1,024 int64 elements | 28,845.6 | 7,905.1 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,105.5 | 3,317.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,014.5 | 3,016.5 | 3.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,381.2 | 378.1 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.0 | 1,255.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,098.5 | 1,390.5 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.0 | 1,246.5 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,652.5 | 1,268.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,034.0 | 1,371.5 | 3.67× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,122.0 | 6,027.0 | 3.67× faster |
| fromiter | 1,024 elements | 19,975.4 | 5,433.9 | 3.68× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,106.0 | 843.5 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,568.0 | 1,240.0 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,641.5 | 1,527.0 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.0 | 1,237.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,247.0 | 3,302.0 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,192.8 | 321.5 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,677.0 | 1,529.0 | 3.71× faster |
| cos | 1,024 elements | 7,567.7 | 2,038.1 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.0 | 1,233.0 | 3.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,480.5 | 667.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,658.5 | 1,520.5 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,404.0 | 1,717.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,608.5 | 3,648.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,676.5 | 1,788.0 | 3.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,667.5 | 982.1 | 3.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,542.5 | 1,215.5 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,861.0 | 1,300.0 | 3.74× faster |
| Output reuse: positive | 512 × 3, float64 | 1,003.9 | 268.4 | 3.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,632.5 | 1,238.5 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,744.0 | 3,670.5 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,014.0 | 2,941.0 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,721.0 | 1,527.0 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,382.2 | 902.6 | 3.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,081.5 | 1,088.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,044.5 | 1,344.5 | 3.75× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,204.9 | 320.9 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,610.0 | 1,227.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,130.0 | 3,225.0 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,456.0 | 1,450.0 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,501.5 | 1,461.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,767.5 | 1,265.0 | 3.77× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,460.0 | 386.5 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,641.5 | 3,610.5 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,299.5 | 2,990.5 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,238.0 | 327.5 | 3.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 639.9 | 168.7 | 3.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,867.0 | 5,237.0 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 910.5 | 240.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,063.5 | 1,334.5 | 3.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,272.0 | 596.3 | 3.81× faster |
| Output reuse: equal | 8 × 3, float64 | 641.9 | 168.2 | 3.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,984.5 | 519.5 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,397.5 | 626.5 | 3.83× faster |
| expand dims | 3 elements | 1,242.4 | 324.3 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,582.5 | 3,543.5 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,227.0 | 580.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,912.0 | 1,018.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,282.5 | 2,934.5 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 641.4 | 166.8 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,663.5 | 1,472.0 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,702.5 | 1,479.5 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,564.5 | 1,702.0 | 3.86× faster |
| 2D vector addition | indexed row, tuple as right operand | 864.6 | 224.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,914.0 | 3,327.5 | 3.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,306.0 | 336.5 | 3.88× faster |
| expand dims | 1,024 elements | 1,266.5 | 325.9 | 3.89× faster |
| ravel multi index | 3 elements | 1,022.4 | 262.9 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,556.0 | 1,428.5 | 3.89× faster |
| around | 1,024 elements | 1,423.5 | 365.5 | 3.89× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,206.3 | 309.5 | 3.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,230.5 | 572.0 | 3.90× faster |
| Output reuse: tan | 512 × 3, float64 | 11,478.3 | 2,942.4 | 3.90× faster |
| Output reuse: greater | 8 × 3, float64 | 661.0 | 169.1 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,019.0 | 2,817.0 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,922.5 | 1,513.0 | 3.91× faster |
| clip | 1,024 elements | 2,268.9 | 579.6 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,247.0 | 574.0 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,683.5 | 430.0 | 3.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 641.6 | 163.8 | 3.92× faster |
| round | 1,024 elements | 1,274.7 | 325.3 | 3.92× faster |
| unique: return index | 512 elements | 14,547.8 | 3,712.4 | 3.92× faster |
| degrees | 1,024 elements | 1,726.6 | 440.5 | 3.92× faster |
| arctan | 1,024 elements | 9,698.9 | 2,474.2 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 862.3 | 219.8 | 3.92× faster |
| Output reuse: less equal | 8 × 3, float64 | 642.0 | 163.4 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,280.0 | 325.5 | 3.93× faster |
| broadcast shapes | 1,024 elements | 1,088.0 | 275.7 | 3.95× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,483.5 | 628.5 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,145.5 | 1,301.5 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,757.5 | 1,456.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,872.0 | 1,231.0 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,549.7 | 2,406.4 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,378.5 | 1,606.5 | 3.97× faster |
| broadcast shapes | 3 elements | 1,095.8 | 275.5 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 883.9 | 222.2 | 3.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,059.5 | 1,020.0 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,093.0 | 3,278.5 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 865.5 | 216.7 | 3.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,874.1 | 968.4 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,965.5 | 3,240.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 915.2 | 228.4 | 4.01× faster |
| outer | 1,024 elements | 12,524.5 | 3,121.7 | 4.01× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,503.2 | 374.5 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 897.9 | 223.1 | 4.02× faster |
| full like | 3 elements | 877.4 | 218.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,982.0 | 3,219.5 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,184.2 | 292.7 | 4.05× faster |
| in-place bitwise and | 1,024 elements | 1,139.0 | 281.5 | 4.05× faster |
| rad2deg | 1,024 elements | 1,729.8 | 427.3 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,624.0 | 1,388.5 | 4.05× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,856.7 | 457.9 | 4.05× faster |
| Array protocol: iter | 3 int64 elements | 572.7 | 141.2 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 852.3 | 210.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,286.5 | 1,302.0 | 4.06× faster |
| amin | 1,024 elements | 1,478.1 | 363.6 | 4.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,051.5 | 1,241.5 | 4.07× faster |
| 3D vector addition | indexed row, tuple as right operand | 922.2 | 226.6 | 4.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,916.0 | 5,138.0 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 887.2 | 217.7 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.5 | 349.5 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,215.5 | 298.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,137.0 | 2,728.5 | 4.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,110.5 | 1,252.0 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 886.9 | 217.1 | 4.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,317.0 | 567.0 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,122.0 | 1,253.0 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,507.0 | 1,835.5 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 881.9 | 215.6 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 898.3 | 219.5 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,211.0 | 295.5 | 4.10× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,868.2 | 455.5 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,741.0 | 911.5 | 4.10× faster |
| 2D vector addition | indexed row, tuple as left operand | 904.5 | 220.0 | 4.11× faster |
| positive | 1,024 elements | 804.8 | 195.4 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,164.0 | 525.0 | 4.12× faster |
| tan | 1,024 elements | 8,252.7 | 2,001.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,442.0 | 591.0 | 4.13× faster |
| identity | 2 × 2 | 1,468.3 | 355.1 | 4.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,226.0 | 1,263.5 | 4.14× faster |
| in-place bitwise xor | 1,024 elements | 1,167.0 | 282.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,582.5 | 623.5 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,233.5 | 539.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,432.5 | 585.5 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,173.5 | 523.0 | 4.16× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,169.5 | 281.4 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 883.6 | 212.5 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,568.0 | 5,426.0 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 918.0 | 220.7 | 4.16× faster |
| full | 3 elements | 708.5 | 170.3 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,170.0 | 521.5 | 4.16× faster |
| bincount | 1,024 elements | 1,359.9 | 326.4 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,522.5 | 604.5 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,460.5 | 589.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,506.5 | 600.0 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,237.5 | 535.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,437.0 | 583.0 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,248.5 | 537.0 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,800.5 | 5,206.0 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,544.0 | 607.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,227.5 | 1,246.0 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 917.5 | 218.6 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,454.0 | 584.5 | 4.20× faster |
| fabs | 1,024 elements | 1,782.1 | 424.3 | 4.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,374.5 | 565.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,201.5 | 1,237.0 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,463.5 | 5,341.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,347.5 | 558.0 | 4.21× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,358.7 | 1,747.9 | 4.21× faster |
| ones | 1,024 elements | 1,097.4 | 260.0 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,222.0 | 1,000.0 | 4.22× faster |
| amax | 1,024 elements | 1,467.5 | 347.1 | 4.23× faster |
| meshgrid | two 32-element vectors | 11,667.4 | 2,758.9 | 4.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,295.0 | 542.5 | 4.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,462.5 | 580.5 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,812.0 | 896.0 | 4.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 729.3 | 171.1 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,463.5 | 577.5 | 4.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,529.9 | 1,295.3 | 4.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,293.0 | 5,221.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,479.5 | 580.5 | 4.27× faster |
| identity | 32 × 32 | 1,947.9 | 455.8 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,428.0 | 334.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,431.0 | 568.5 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,202.5 | 515.0 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,506.5 | 586.0 | 4.28× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 740.0 | 173.0 | 4.28× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,099.5 | 257.0 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,283.5 | 1,700.5 | 4.28× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 904.0 | 210.5 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,132.0 | 495.5 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,776.0 | 5,059.5 | 4.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,723.0 | 400.3 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,331.0 | 309.0 | 4.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,495.5 | 346.5 | 4.32× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,256.5 | 522.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,735.5 | 632.5 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 554.5 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,551.5 | 589.5 | 4.33× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 725.5 | 167.6 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,359.5 | 544.5 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,486.5 | 573.5 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,111.0 | 256.0 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.5 | 327.5 | 4.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,426.5 | 557.9 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,118.5 | 257.0 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,093.5 | 251.0 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 325.5 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,593.5 | 5,174.5 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,148.0 | 491.5 | 4.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 252.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,772.0 | 632.5 | 4.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 729.8 | 166.5 | 4.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,330.5 | 987.5 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,440.5 | 556.5 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,882.0 | 1,568.0 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,194.0 | 499.0 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,510.0 | 570.5 | 4.40× faster |
| vecdot | 3 elements | 679.3 | 154.3 | 4.40× faster |
| broadcast to | 1,024 elements | 2,067.2 | 469.3 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,667.0 | 1,059.5 | 4.40× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 723.4 | 164.2 | 4.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,055.9 | 692.9 | 4.41× faster |
| Array method: any | 1,024 elements | 1,453.2 | 329.4 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,388.0 | 540.5 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,113.5 | 252.0 | 4.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,990.7 | 2,259.7 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,505.0 | 566.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,543.5 | 1,252.5 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 250.0 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,929.5 | 4,950.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as right operand | 673.1 | 151.9 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.5 | 253.0 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,108.0 | 249.5 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,432.5 | 322.5 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,412.5 | 317.5 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 247.0 | 4.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,579.0 | 578.5 | 4.46× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 653.4 | 146.5 | 4.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.5 | 318.5 | 4.46× faster |
| interp | 1,024 elements | 7,281.0 | 1,629.8 | 4.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,407.5 | 315.0 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,474.0 | 553.5 | 4.47× faster |
| repeat | 3 elements | 892.2 | 199.6 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,402.0 | 537.0 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,503.5 | 336.0 | 4.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 946.5 | 211.5 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,096.5 | 245.0 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,802.0 | 1,295.0 | 4.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,147.5 | 925.5 | 4.48× faster |
| matmul | 3 elements | 734.8 | 163.8 | 4.49× faster |
| broadcast to | 3 elements | 2,082.1 | 463.5 | 4.49× faster |
| integer power | 1,024 elements, int64 | 2,357.8 | 524.5 | 4.50× faster |
| determinant | 32 × 32 | 9,611.2 | 2,136.9 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,554.5 | 567.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,420.0 | 537.0 | 4.51× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,426.5 | 316.5 | 4.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,108.9 | 2,684.3 | 4.51× faster |
| Output reuse: left shift | 8 × 3, int64 | 740.5 | 164.0 | 4.52× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 942.0 | 208.5 | 4.52× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 880.5 | 194.5 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.5 | 239.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,510.0 | 1,216.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,480.0 | 547.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,675.0 | 590.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,683.0 | 591.0 | 4.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,757.5 | 827.0 | 4.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,631.5 | 1,019.0 | 4.55× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,277.5 | 281.0 | 4.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,412.5 | 530.0 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,254.0 | 495.0 | 4.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,857.4 | 627.5 | 4.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,725.5 | 1,257.0 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 889.0 | 195.0 | 4.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,916.0 | 858.5 | 4.56× faster |
| integer pow | 1,024 elements, int64 | 2,373.6 | 520.1 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,655.5 | 1,019.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,127.0 | 465.5 | 4.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,443.8 | 753.1 | 4.57× faster |
| where | 3 elements | 803.4 | 175.6 | 4.58× faster |
| count nonzero | 1,024 elements | 784.1 | 171.3 | 4.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,998.0 | 872.5 | 4.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,413.0 | 526.3 | 4.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,593.8 | 782.8 | 4.59× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,938.2 | 857.7 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,146.0 | 249.5 | 4.59× faster |
| in-place bitwise or | 1,024 elements | 1,140.5 | 248.0 | 4.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,910.8 | 632.8 | 4.60× faster |
| 3D vector addition | existing row, tuple as right operand | 706.1 | 153.5 | 4.60× faster |
| 2D vector addition | existing row, tuple as left operand | 672.1 | 146.1 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,312.0 | 502.5 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,777.5 | 1,255.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,640.0 | 573.0 | 4.61× faster |
| linalg.det | 32 × 32 | 9,746.4 | 2,114.9 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,985.0 | 1,298.0 | 4.61× faster |
| ones like | 1,024 elements | 1,365.1 | 296.0 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 671.6 | 145.6 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,592.0 | 561.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,521.5 | 1,195.5 | 4.62× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 688.0 | 148.8 | 4.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 241.5 | 4.63× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,193.5 | 258.0 | 4.63× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,345.0 | 290.5 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,781.0 | 1,463.0 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,198.0 | 5,866.5 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,490.0 | 537.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,849.0 | 829.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,582.5 | 555.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,725.0 | 1,231.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,558.0 | 550.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.5 | 537.5 | 4.65× faster |
| integer operator.power | 1,024 elements, int64 | 2,394.2 | 514.4 | 4.65× faster |
| Output reuse: std | 512 × 3, float64 | 29,890.7 | 6,414.1 | 4.66× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,176.3 | 2,826.6 | 4.66× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,054.0 | 869.3 | 4.66× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 686.4 | 147.1 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,453.0 | 525.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,444.0 | 523.5 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 668.7 | 143.2 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,756.5 | 1,232.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,768.0 | 1,446.0 | 4.68× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,588.5 | 553.0 | 4.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 940.5 | 200.9 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 920.0 | 196.5 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,442.5 | 5,850.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,488.5 | 530.0 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,239.0 | 476.5 | 4.70× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,511.0 | 534.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,483.0 | 528.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,379.0 | 1,143.5 | 4.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,448.5 | 945.5 | 4.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,040.0 | 1,070.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,652.0 | 563.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,736.5 | 580.5 | 4.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.5 | 241.5 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 686.5 | 145.2 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 655.9 | 138.7 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.5 | 545.0 | 4.74× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 704.7 | 148.4 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,483.0 | 1,151.5 | 4.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,996.0 | 1,049.0 | 4.76× faster |
| ravel multi index | 1,024 elements | 6,041.3 | 1,268.4 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,130.5 | 5,484.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,477.0 | 519.0 | 4.77× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,531.5 | 6,187.2 | 4.77× faster |
| 3D vector addition | existing row, tuple as left operand | 706.0 | 147.7 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,425.0 | 507.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,146.0 | 1,075.5 | 4.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,261.5 | 5,485.0 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,518.5 | 525.5 | 4.79× faster |
| 3D vector subtraction | existing row, tuple as left operand | 705.0 | 147.0 | 4.80× faster |
| 3D vector subtraction | existing row, tuple as right operand | 700.5 | 145.9 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,574.5 | 1,161.0 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,413.5 | 502.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,556.0 | 1,155.5 | 4.81× faster |
| Output reuse: stack | 512 × 3, float64 | 6,980.4 | 1,451.4 | 4.81× faster |
| Output reuse: radians | 512 × 3, float64 | 2,393.7 | 497.7 | 4.81× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,540.5 | 528.0 | 4.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.5 | 293.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,533.0 | 1,147.0 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,614.0 | 541.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,699.5 | 1,180.0 | 4.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,346.5 | 278.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,649.0 | 547.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,397.5 | 494.5 | 4.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,441.4 | 709.4 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,764.0 | 569.5 | 4.85× faster |
| Arguments: std correction | 512 × 3, float64 | 29,127.1 | 5,996.6 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,413.5 | 496.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,594.5 | 533.5 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,082.5 | 1,044.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,708.0 | 555.5 | 4.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,726.5 | 967.5 | 4.89× faster |
| Array method: mean | 1,024 elements | 2,200.4 | 450.4 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 691.7 | 141.4 | 4.89× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,132.2 | 1,048.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,472.5 | 1,117.5 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,512.5 | 512.5 | 4.90× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,017.6 | 411.5 | 4.90× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,518.0 | 512.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,781.5 | 1,176.5 | 4.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 720.3 | 146.5 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,491.5 | 506.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,460.0 | 499.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,764.5 | 1,170.0 | 4.93× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,730.8 | 6,031.1 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,502.0 | 1,113.0 | 4.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,771.0 | 964.0 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,465.0 | 498.0 | 4.95× faster |
| Output reuse: sum | 512 × 3, float64 | 8,960.7 | 1,809.2 | 4.95× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,263.0 | 255.0 | 4.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,613.1 | 1,738.3 | 4.95× faster |
| array split | 1,024 elements | 5,606.3 | 1,130.1 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,485.0 | 498.5 | 4.98× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,121.0 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,859.7 | 571.9 | 5.00× faster |
| nonzero | 1,024 elements | 2,915.5 | 582.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,678.0 | 535.0 | 5.01× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,103.5 | 1,017.7 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,535.0 | 505.5 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,177.0 | 832.0 | 5.02× faster |
| outer | 3 elements | 1,806.7 | 359.8 | 5.02× faster |
| prod | 1,024 elements | 2,343.3 | 465.7 | 5.03× faster |
| Output reuse: var | 512 × 3, float64 | 28,702.5 | 5,698.7 | 5.04× faster |
| repeat | 1,024 elements | 2,933.8 | 581.5 | 5.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.5 | 940.0 | 5.05× faster |
| interp.unordered | 1,024 elements | 61,713.2 | 12,205.7 | 5.06× faster |
| flatnonzero | 1,024 elements | 3,400.3 | 672.4 | 5.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,511.5 | 1,285.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,603.0 | 512.5 | 5.08× faster |
| integer operator.matmul | 3 elements, int64 | 730.8 | 143.5 | 5.09× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,437.5 | 478.0 | 5.10× faster |
| meshgrid | two 3-element vectors | 10,294.8 | 2,018.5 | 5.10× faster |
| split | 1,024 elements | 6,265.0 | 1,221.1 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,609.5 | 508.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,889.0 | 1,146.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,534.0 | 493.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,477.0 | 481.0 | 5.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,796.0 | 931.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,759.5 | 535.5 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,553.5 | 495.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 480.5 | 5.16× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,409.8 | 1,820.3 | 5.17× faster |
| searchsorted | 3 elements | 876.2 | 169.2 | 5.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,975.0 | 1,151.5 | 5.19× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,381.0 | 1,229.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,398.5 | 461.5 | 5.20× faster |
| Arguments: var correction | 512 × 3, float64 | 28,239.3 | 5,424.9 | 5.21× faster |
| Array method: sum | 3 elements | 552.5 | 106.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,526.5 | 484.5 | 5.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,518.0 | 482.5 | 5.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,675.3 | 704.0 | 5.22× faster |
| array split | 3 elements | 4,914.3 | 938.2 | 5.24× faster |
| in-place right shift | 3 elements | 862.0 | 164.5 | 5.24× faster |
| deg2rad | 1,024 elements | 1,730.8 | 330.1 | 5.24× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,421.6 | 5,416.7 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,582.5 | 492.0 | 5.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,772.7 | 5,478.5 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,045.5 | 1,149.0 | 5.26× faster |
| radians | 1,024 elements | 1,735.3 | 329.7 | 5.26× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,502.0 | 474.5 | 5.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,677.0 | 882.5 | 5.30× faster |
| zeros like: dtype=bool | 8 elements | 1,075.4 | 202.9 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,539.5 | 479.0 | 5.30× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,957.3 | 931.0 | 5.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,979.5 | 1,120.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,717.5 | 509.0 | 5.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,697.5 | 879.0 | 5.34× faster |
| array | 1,024 elements | 30,164.8 | 5,639.9 | 5.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,488.5 | 464.5 | 5.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,709.5 | 879.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,490.0 | 464.5 | 5.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,414.0 | 450.0 | 5.36× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,281.5 | 238.8 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,938.0 | 1,105.5 | 5.37× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,321.9 | 431.6 | 5.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,836.5 | 899.0 | 5.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,275.0 | 794.5 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 29,420.5 | 5,467.3 | 5.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,214.5 | 7,654.5 | 5.38× faster |
| arctan2 | 1,024 elements | 17,078.4 | 3,160.8 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,450.5 | 453.5 | 5.40× faster |
| split | 3 elements | 5,589.9 | 1,032.8 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,310.5 | 795.5 | 5.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,384.5 | 439.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,467.5 | 454.0 | 5.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,520.0 | 460.0 | 5.48× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,052.3 | 739.7 | 5.48× faster |
| in-place mod | 3 elements | 888.5 | 161.5 | 5.50× faster |
| argsort | 3 elements, non-monotonic | 1,130.8 | 205.2 | 5.51× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,527.0 | 458.5 | 5.51× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,532.0 | 459.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.5 | 435.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,065.5 | 917.5 | 5.52× faster |
| zeros like: dtype=bool | 512 elements | 1,128.8 | 204.3 | 5.53× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,723.5 | 491.0 | 5.55× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,752.3 | 496.0 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 1,077.3 | 194.1 | 5.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,769.0 | 498.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 916.5 | 5.56× faster |
| sinh | 1,024 elements | 14,194.7 | 2,549.3 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,613.0 | 468.5 | 5.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.5 | 435.5 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,423.5 | 432.5 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 1,078.5 | 191.7 | 5.63× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,372.8 | 599.2 | 5.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,433.0 | 432.0 | 5.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,753.0 | 7,231.5 | 5.64× faster |
| around | 3 elements | 995.0 | 176.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,396.0 | 423.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,448.0 | 431.0 | 5.68× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,622.5 | 461.7 | 5.68× faster |
| Arguments: interp period | 8 elements | 9,252.4 | 1,625.5 | 5.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,267.5 | 398.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,621.5 | 460.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,488.0 | 436.5 | 5.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,402.5 | 419.5 | 5.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,477.0 | 431.5 | 5.74× faster |
| Output reuse: round | 8 × 3, float64 | 935.3 | 162.2 | 5.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,645.6 | 458.8 | 5.77× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,311.5 | 400.5 | 5.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,384.5 | 413.0 | 5.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,580.6 | 1,658.5 | 5.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,651.5 | 459.0 | 5.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,080.6 | 3,639.9 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,309.5 | 398.5 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,008.5 | 864.0 | 5.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,729.6 | 988.2 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,286.4 | 221.0 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,933.5 | 846.5 | 5.83× faster |
| interp.periodic | 3 elements | 8,711.7 | 1,491.8 | 5.84× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,486.1 | 1,451.1 | 5.85× faster |
| argmin | 3 elements | 881.0 | 150.6 | 5.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,412.0 | 412.0 | 5.85× faster |
| zeros like: dtype=float | 512 elements | 1,293.0 | 220.4 | 5.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,429.0 | 414.0 | 5.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,302.0 | 732.0 | 5.88× faster |
| operator.matmul | 3 elements | 758.5 | 128.5 | 5.90× faster |
| in-place bitwise or | 3 elements | 851.0 | 143.0 | 5.95× faster |
| Array method: all | 3 elements | 1,023.5 | 171.4 | 5.97× faster |
| in-place bitwise xor | 3 elements | 863.5 | 144.5 | 5.98× faster |
| argmax | 3 elements | 896.1 | 149.2 | 6.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,376.5 | 395.5 | 6.01× faster |
| in-place bitwise and | 3 elements | 859.5 | 143.0 | 6.01× faster |
| std | 1,024 elements | 10,599.9 | 1,758.0 | 6.03× faster |
| inner | 3 elements | 705.0 | 116.9 | 6.03× faster |
| in-place left shift | 3 elements | 891.0 | 147.0 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,993.0 | 823.5 | 6.06× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,414.0 | 395.0 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,497.0 | 1,062.5 | 6.11× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,955.5 | 482.0 | 6.13× faster |
| isclose | 1,024 elements | 17,268.0 | 2,812.2 | 6.14× faster |
| sum | 1,024 elements | 1,561.9 | 253.4 | 6.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,404.5 | 390.0 | 6.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,869.5 | 1,114.0 | 6.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,769.1 | 284.7 | 6.21× faster |
| hstack | 3 elements | 1,213.9 | 195.2 | 6.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,315.4 | 3,265.4 | 6.22× faster |
| Output reuse: take | 512 × 3, float64 | 3,518.3 | 564.6 | 6.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,859.5 | 616.5 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,558.0 | 1,366.5 | 6.26× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,455.4 | 2,930.8 | 6.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,462.0 | 1,026.0 | 6.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,816.1 | 763.4 | 6.31× faster |
| Output reuse: mean | 512 × 3, float64 | 11,455.2 | 1,814.8 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,593.5 | 1,360.5 | 6.32× faster |
| 2D vector cross product | pre-existing rows | 445.5 | 70.4 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,845.0 | 605.5 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,599.7 | 408.0 | 6.37× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,218.4 | 348.1 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,508.0 | 1,335.0 | 6.37× faster |
| Array method: mean | 3 elements | 1,933.0 | 302.7 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,545.5 | 1,334.5 | 6.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,414.5 | 374.0 | 6.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,832.5 | 592.0 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,330.0 | 1,286.5 | 6.47× faster |
| tile | 1,024 elements | 2,826.0 | 436.3 | 6.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,616.6 | 10,393.0 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,687.5 | 1,334.5 | 6.51× faster |
| ptp | 3 elements | 1,991.4 | 305.4 | 6.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,849.2 | 5,636.7 | 6.54× faster |
| round | 3 elements | 884.8 | 135.0 | 6.55× faster |
| ones like | 3 elements | 1,074.6 | 163.5 | 6.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,319.5 | 352.0 | 6.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,682.0 | 1,163.5 | 6.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,702.0 | 1,164.5 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,386.5 | 360.5 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,573.5 | 1,294.5 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,027.0 | 759.0 | 6.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,319.9 | 10,309.6 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,683.0 | 1,296.5 | 6.70× faster |
| allclose | 1,024 elements | 19,306.6 | 2,861.7 | 6.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,518.5 | 1,701.5 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,423.0 | 357.5 | 6.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,265.2 | 628.8 | 6.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,619.5 | 385.0 | 6.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,294.3 | 777.5 | 6.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,671.9 | 4,646.6 | 6.82× faster |
| linspace | 1,024 elements | 5,195.5 | 757.0 | 6.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,784.0 | 405.5 | 6.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,039.0 | 1,024.0 | 6.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,147.5 | 1,039.5 | 6.88× faster |
| Arguments: unique options | 512 elements | 31,240.3 | 4,530.8 | 6.90× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,444.8 | 934.0 | 6.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,047.9 | 3,891.5 | 6.95× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,482.0 | 354.5 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,543.5 | 361.5 | 7.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,454.5 | 632.7 | 7.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,677.5 | 2,510.5 | 7.04× faster |
| remainder | 1,024 elements | 8,271.7 | 1,173.7 | 7.05× faster |
| ones | 3 elements | 787.0 | 111.2 | 7.08× faster |
| zeros like | 1,024 elements | 1,263.3 | 178.2 | 7.09× faster |
| isneginf | 3 elements | 1,247.5 | 175.7 | 7.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,469.0 | 346.0 | 7.14× faster |
| mod | 1,024 elements | 8,388.2 | 1,174.1 | 7.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,534.3 | 8,602.8 | 7.15× faster |
| Output reuse: sum | 8 × 3, float64 | 1,905.5 | 262.9 | 7.25× faster |
| Output reuse: amin | 512 × 3, float64 | 18,972.6 | 2,606.8 | 7.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,917.0 | 399.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,040.0 | 415.0 | 7.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,500.5 | 204.5 | 7.34× faster |
| indices | 2 × 2 | 2,303.8 | 312.5 | 7.37× faster |
| 3D vector dot product | pre-existing rows | 523.8 | 70.9 | 7.39× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,604.4 | 217.0 | 7.39× faster |
| dot | 3 elements | 523.1 | 70.7 | 7.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,847.8 | 8,492.2 | 7.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,824.7 | 246.2 | 7.41× faster |
| cumsum | 3 elements | 1,356.3 | 182.2 | 7.44× faster |
| 2D vector dot product | pre-existing rows | 523.8 | 70.3 | 7.45× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,374.4 | 579.3 | 7.55× faster |
| Output reuse: take | 8 × 3, float64 | 1,508.1 | 198.4 | 7.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,679.5 | 2,852.0 | 7.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,582.5 | 338.5 | 7.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,266.6 | 558.9 | 7.63× faster |
| random.uniform | 3 elements | 1,645.5 | 215.3 | 7.64× faster |
| clip | 3 elements | 1,718.4 | 224.7 | 7.65× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,628.4 | 212.7 | 7.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,830.5 | 238.1 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,502.5 | 325.0 | 7.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,347.0 | 303.0 | 7.75× faster |
| mean | 1,024 elements | 2,507.0 | 323.6 | 7.75× faster |
| nansum | 1,024 elements, finite/NaN | 7,000.0 | 896.8 | 7.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,524.5 | 323.0 | 7.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,111.0 | 1,035.0 | 7.84× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,582.0 | 456.7 | 7.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,437.0 | 310.5 | 7.85× faster |
| operator.divmod | 1,024 elements | 10,126.2 | 1,287.3 | 7.87× faster |
| linspace: dtype=int64 | 8 samples | 5,434.9 | 685.2 | 7.93× faster |
| zeros like | 3 elements | 947.8 | 119.1 | 7.96× faster |
| Output reuse: amax | 8 × 3, float64 | 2,087.0 | 261.7 | 7.97× faster |
| Output reuse: amin | 8 × 3, float64 | 2,164.9 | 270.2 | 8.01× faster |
| diagflat | 32 elements | 4,298.8 | 533.1 | 8.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,536.5 | 189.9 | 8.09× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,414.6 | 174.7 | 8.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,801.0 | 591.7 | 8.11× faster |
| unique: return index | 8 elements | 4,608.9 | 567.8 | 8.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,472.0 | 304.0 | 8.13× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,605.5 | 1,053.6 | 8.17× faster |
| integer divmod | 1,024 elements, int64 | 10,084.7 | 1,230.7 | 8.19× faster |
| Output reuse: all | 8 × 3, float64 | 1,954.1 | 237.6 | 8.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,618.0 | 3,222.0 | 8.26× faster |
| Output reuse: amax | 512 × 3, float64 | 18,882.1 | 2,275.5 | 8.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,918.2 | 231.0 | 8.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,575.5 | 309.5 | 8.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,246.2 | 149.7 | 8.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,341.0 | 281.0 | 8.33× faster |
| prod | 3 elements | 1,270.8 | 152.3 | 8.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,854.9 | 2,366.2 | 8.39× faster |
| determinant | 3 × 3 | 2,349.3 | 279.8 | 8.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,634.6 | 192.4 | 8.50× faster |
| diagflat | 3 elements | 3,682.0 | 432.0 | 8.52× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,676.5 | 2,987.0 | 8.60× faster |
| cumprod | 3 elements | 1,276.3 | 146.9 | 8.69× faster |
| linalg.det | 3 × 3 | 2,375.8 | 271.8 | 8.74× faster |
| any | 3 elements | 1,820.5 | 207.3 | 8.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,035.6 | 571.8 | 8.81× faster |
| linspace: dtype=float64 | 8 samples | 4,662.1 | 527.5 | 8.84× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,369.5 | 3,300.5 | 8.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,639.5 | 1,746.0 | 8.96× faster |
| linspace: dtype=bool | 8 samples | 5,058.1 | 559.7 | 9.04× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,970.8 | 1,432.5 | 9.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,978.8 | 549.0 | 9.07× faster |
| isposinf | 3 elements | 1,561.0 | 171.4 | 9.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,007.6 | 2,189.8 | 9.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,170.4 | 2,196.5 | 9.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,100.5 | 3,056.0 | 9.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,592.5 | 2,232.3 | 9.22× faster |
| 2D vector squared length | pre-existing rows | 590.1 | 63.9 | 9.23× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,866.6 | 524.4 | 9.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,271.5 | 1,634.5 | 9.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,528.5 | 269.0 | 9.40× faster |
| 3D vector squared length | pre-existing rows | 601.8 | 64.0 | 9.40× faster |
| squared length | 3 elements | 602.7 | 63.9 | 9.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,308.0 | 1,621.0 | 9.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,127.5 | 1,593.5 | 9.49× faster |
| Output reuse: all | 512 × 3, float64 | 8,435.1 | 881.0 | 9.57× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,866.4 | 2,068.0 | 9.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,340.0 | 1,594.0 | 9.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,780.5 | 598.5 | 9.66× faster |
| linspace: endpoint=False | 8 samples | 3,884.7 | 394.8 | 9.84× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,753.4 | 176.5 | 9.93× faster |
| Output reuse: prod | 512 × 3, float64 | 8,679.6 | 873.7 | 9.93× faster |
| linspace: retstep=True | 8 samples | 4,300.0 | 424.4 | 10.13× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,108.5 | 898.2 | 10.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,970.6 | 191.4 | 10.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,592.0 | 151.9 | 10.48× faster |
| any | 1,024 elements | 2,187.9 | 207.7 | 10.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,697.8 | 349.0 | 10.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,958.7 | 279.1 | 10.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,821.0 | 266.0 | 10.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,380.0 | 1,435.0 | 10.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,915.1 | 267.7 | 10.89× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,774.4 | 342.3 | 11.03× faster |
| amax | 3 elements | 1,216.5 | 108.5 | 11.21× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,820.0 | 5,422.6 | 11.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,660.8 | 5,403.2 | 11.23× faster |
| unravel index | 1,024 elements | 15,440.3 | 1,364.5 | 11.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,181.9 | 192.3 | 11.35× faster |
| nansum | 3 elements, finite/NaN | 3,440.3 | 300.5 | 11.45× faster |
| sum | 3 elements | 1,269.9 | 110.8 | 11.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,837.0 | 5,350.3 | 11.56× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,511.4 | 563.2 | 11.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,330.7 | 5,470.2 | 11.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,174.3 | 5,450.5 | 11.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,755.0 | 1,091.5 | 11.69× faster |
| amin | 3 elements | 1,258.5 | 107.5 | 11.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,816.4 | 5,395.5 | 11.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,534.0 | 1,057.5 | 11.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,196.1 | 5,396.2 | 11.90× faster |
| mean | 3 elements | 2,163.8 | 181.3 | 11.93× faster |
| roll | 1,024 elements | 6,398.8 | 530.3 | 12.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,748.0 | 1,040.5 | 12.25× faster |
| tile | 3 elements | 2,389.9 | 192.6 | 12.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,316.0 | 1,066.5 | 12.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,450.5 | 2,247.0 | 12.66× faster |
| integer mod | 1,024 elements, int64 | 8,451.0 | 666.7 | 12.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,701.5 | 1,002.0 | 12.68× faster |
| integer remainder | 1,024 elements, int64 | 8,447.6 | 665.7 | 12.69× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,400.5 | 653.5 | 12.85× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,643.5 | 2,070.0 | 12.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,603.0 | 1,050.5 | 12.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 270,628.5 | 20,877.5 | 12.96× faster |
| argwhere | 3 elements | 1,941.0 | 149.4 | 12.99× faster |
| 3D vector length (norm) | pre-existing rows | 1,047.5 | 80.4 | 13.03× faster |
| random.seed | seed value | 1,374.2 | 105.2 | 13.06× faster |
| linalg.norm | 3 elements | 1,054.2 | 80.3 | 13.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,404.5 | 1,016.0 | 13.19× faster |
| 2D vector length (norm) | pre-existing rows | 1,056.2 | 79.2 | 13.34× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,367.9 | 4,735.1 | 13.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,039.5 | 376.5 | 13.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,434.1 | 628.5 | 13.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,331.5 | 993.0 | 13.43× faster |
| operator.floordiv | 1,024 elements | 8,324.8 | 618.5 | 13.46× faster |
| 3D vector distance | pre-existing rows | 1,533.7 | 113.5 | 13.51× faster |
| squared distance | 3 elements | 1,000.3 | 73.8 | 13.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,058.3 | 1,179.2 | 13.62× faster |
| Output reuse: any | 512 × 3, float64 | 7,745.7 | 566.7 | 13.67× faster |
| 2D vector distance | pre-existing rows | 1,541.8 | 112.5 | 13.70× faster |
| distance | 3 elements | 1,554.6 | 113.4 | 13.71× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,207.4 | 4,679.1 | 13.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,339.7 | 5,351.0 | 13.89× faster |
| all | 3 elements | 1,707.3 | 122.8 | 13.90× faster |
| unique: axis=0, return counts | 512 × 2 | 195,504.6 | 14,031.7 | 13.93× faster |
| 3D vector squared distance | pre-existing rows | 1,002.6 | 71.6 | 14.00× faster |
| 2D vector squared distance | pre-existing rows | 991.9 | 70.3 | 14.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,897.6 | 4,839.3 | 14.24× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,017.4 | 912.9 | 14.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,161.5 | 841.5 | 14.45× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,872.7 | 198.7 | 14.46× faster |
| 3D vector normalization | pre-existing rows | 1,750.0 | 120.9 | 14.47× faster |
| normalize | 3 elements | 1,758.7 | 120.4 | 14.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,774.5 | 1,964.0 | 14.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,720.0 | 1,953.0 | 14.71× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,160.2 | 1,569.7 | 14.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,503.5 | 169.1 | 14.80× faster |
| unique: axis=0, return index | 512 × 2 | 205,884.1 | 13,845.9 | 14.87× faster |
| Output reuse: mean | 8 × 3, float64 | 3,992.0 | 267.6 | 14.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,027.0 | 800.0 | 15.03× faster |
| 2D vector normalization | pre-existing rows | 1,804.0 | 119.2 | 15.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,828.0 | 319.0 | 15.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,927.5 | 784.0 | 15.21× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,396.0 | 4,501.5 | 15.42× faster |
| random.randint | 3 elements | 4,254.0 | 271.7 | 15.66× faster |
| roll | 3 elements | 5,746.5 | 366.1 | 15.70× faster |
| linspace | 3 elements | 4,029.5 | 254.7 | 15.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,746.5 | 14,445.7 | 15.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,024.5 | 250.0 | 16.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,087.2 | 190.6 | 16.20× faster |
| Output reuse: var | 8 × 3, float64 | 9,725.1 | 598.2 | 16.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,778.5 | 772.5 | 16.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,995.0 | 723.0 | 16.59× faster |
| unique | 1,024 elements | 10,068.9 | 598.6 | 16.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,983.5 | 236.0 | 16.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,162.0 | 242.5 | 17.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,028.0 | 755.0 | 17.26× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,252.3 | 3,543.4 | 17.29× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,208.3 | 3,524.3 | 17.37× faster |
| nanmin | 3 elements, finite/NaN | 2,320.9 | 133.5 | 17.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,677.0 | 725.5 | 17.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,246.3 | 3,505.9 | 17.75× faster |
| unique: return counts | 8 elements | 9,025.4 | 505.1 | 17.87× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,332.7 | 3,482.9 | 17.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,029.0 | 728.0 | 17.90× faster |
| Output reuse: std | 8 × 3, float64 | 10,463.9 | 580.7 | 18.02× faster |
| nanmax | 3 elements, finite/NaN | 2,402.1 | 133.2 | 18.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,735.7 | 257.9 | 18.36× faster |
| Arguments: unique equal nan | 8 elements | 8,753.0 | 473.0 | 18.51× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,698.1 | 788.3 | 18.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,970.0 | 553.5 | 19.82× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,088.0 | 501.2 | 20.13× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,232.5 | 1,200.5 | 20.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,153.0 | 2,910.9 | 20.32× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,862.5 | 1,198.5 | 20.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,617.4 | 814.4 | 21.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,853.0 | 500.5 | 21.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,856.7 | 496.1 | 21.88× faster |
| Arguments: var correction | 8 × 3, float64 | 9,899.8 | 451.2 | 21.94× faster |
| Array protocol: contains | 3 int64 elements | 1,478.1 | 66.9 | 22.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,564.5 | 515.5 | 22.43× faster |
| Arguments: unique options | 8 elements | 17,797.2 | 762.5 | 23.34× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,082.5 | 513.5 | 23.53× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,373.5 | 523.0 | 23.66× faster |
| Arguments: std correction | 8 × 3, float64 | 10,407.8 | 434.0 | 23.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,845.9 | 410.4 | 23.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,583.5 | 477.5 | 24.26× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,560.3 | 427.7 | 24.69× faster |
| in-place mod | 1,024 elements | 9,057.0 | 357.0 | 25.37× faster |
| unique | 3 elements | 7,058.0 | 276.5 | 25.53× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,745.0 | 533.5 | 25.76× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,980.5 | 524.0 | 26.68× faster |
| isclose | 3 elements | 13,583.6 | 503.6 | 26.97× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,857.8 | 2,020.3 | 28.64× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,131.6 | 2,021.7 | 28.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,611.0 | 1,970.9 | 30.25× faster |
| std | 3 elements | 9,032.7 | 287.9 | 31.37× faster |
| allclose | 3 elements | 15,534.2 | 349.0 | 44.51× faster |
| unique: axis=0, return index | 8 × 2 | 31,698.0 | 692.1 | 45.80× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,288.2 | 872.2 | 47.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,160.1 | 933.9 | 53.71× faster |
| unique: axis=0, return counts | 8 × 2 | 38,725.8 | 676.4 | 57.25× faster |
| cross | 3 elements | 14,669.8 | 126.1 | 116.33× faster |
| 3D vector cross product | pre-existing rows | 14,848.4 | 126.3 | 117.56× faster |
| Array protocol: repr | 3 int64 elements | 18,963.7 | 103.5 | 183.22× faster |
| coplanar | 4 points | 20,360.9 | 68.0 | 299.43× faster |
| coplanar | 1,024 points | 1,100,197.6 | 2,325.1 | 473.18× faster |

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
