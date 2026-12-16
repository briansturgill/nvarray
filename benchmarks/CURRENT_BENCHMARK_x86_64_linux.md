# nvarray full benchmark (x86_64, linux)

**2026-12-15 19:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1944/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.rand **NumPy wins** | 1,024 elements | 6,132.5 | 12,302.5 | 2.01× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,836.7 | 12,495.7 | 1.59× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 881.3 | 1,384.5 | 1.57× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,121.5 | 3,262.9 | 1.54× slower |
| right shift **NumPy wins** | 1,024 elements | 760.2 | 1,169.0 | 1.54× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 850.1 | 1,160.4 | 1.37× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,074.0 | 2,806.0 | 1.35× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 906.6 | 1,215.0 | 1.34× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,038.5 | 18,746.4 | 1.25× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,858.5 | 2,279.0 | 1.23× slower |
| isfinite **NumPy wins** | 1,024 elements | 605.3 | 730.4 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,516.1 | 1,827.8 | 1.21× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 894.9 | 1,062.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,506.5 | 21,840.5 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,132.5 | 22,276.0 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,058.0 | 19,830.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,084.0 | 19,824.0 | 1.16× slower |
| left shift **NumPy wins** | 1,024 elements | 705.6 | 801.9 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,052.5 | 19,244.5 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,115.5 | 19,260.0 | 1.13× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,883.4 | 69,949.2 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,248.5 | 29,024.5 | 1.11× slower |
| vecdot **NumPy wins** | 1,024 elements | 793.1 | 874.7 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,747.5 | 21,725.0 | 1.10× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 725.6 | 793.5 | 1.09× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 608.7 | 665.5 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,279.5 | 28,646.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,811.0 | 21,559.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,975.5 | 19,551.5 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,433.4 | 69,939.9 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,040.0 | 19,559.5 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,077.5 | 29,163.5 | 1.08× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,506.9 | 1,622.2 | 1.08× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,738.4 | 14,653.2 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.6 | 87.2 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 87.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,569.5 | 28,826.0 | 1.05× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 919.5 | 959.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.6 | 85.7 | 1.04× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 642.5 | 665.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 85.7 | 1.03× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,527.5 | 1,572.4 | 1.03× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,494.8 | 12,832.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,326.0 | 18,783.0 | 1.02× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 645.1 | 659.9 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,399.0 | 18,788.5 | 1.02× slower |
| divmod **NumPy wins** | 1,024 elements | 10,232.5 | 10,413.9 | 1.02× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 897.3 | 910.9 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,472.2 | 70,094.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 540.0 | 544.7 | 1.01× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 693.4 | 696.1 | 1.00× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,834.3 | 70,006.9 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 47.0 | 47.0 | same speed |
| logical not | 1,024 elements | 1,097.8 | 1,097.2 | 1.00× faster |
| integer abs | 1,024 elements, int64 | 630.4 | 628.7 | 1.00× faster |
| integer absolute | 1,024 elements, int64 | 630.8 | 628.8 | 1.00× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 524.5 | 1.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 672.0 | 659.7 | 1.02× faster |
| power | 1,024 elements | 16,810.1 | 16,458.8 | 1.02× faster |
| pow | 1,024 elements | 16,818.9 | 16,463.3 | 1.02× faster |
| Output reuse: isnan | 512 × 3, float64 | 661.8 | 647.2 | 1.02× faster |
| integer greater | 1,024 elements, int64 | 682.6 | 666.5 | 1.02× faster |
| Output reuse: log | 8 × 3, float64 | 563.4 | 549.8 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,700.4 | 22,140.3 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,175.2 | 24,525.2 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,746.0 | 60,788.1 | 1.03× faster |
| integer greater equal | 1,024 elements, int64 | 690.9 | 666.4 | 1.04× faster |
| integer less | 1,024 elements, int64 | 691.7 | 665.4 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,493.8 | 67,596.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,705.0 | 16,969.0 | 1.04× faster |
| unique | 1,024 elements | 10,632.4 | 10,057.3 | 1.06× faster |
| minimum | 1,024 elements | 763.2 | 718.1 | 1.06× faster |
| integer less equal | 1,024 elements, int64 | 710.2 | 667.2 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 562.5 | 526.0 | 1.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,110.5 | 3,841.2 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 218.1 | 203.6 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 707.3 | 659.9 | 1.07× faster |
| integer operator.greater | 1,024 elements, int64 | 708.1 | 659.5 | 1.07× faster |
| integer operator.greater equal | 1,024 elements, int64 | 710.6 | 661.4 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,913.8 | 12,937.7 | 1.08× faster |
| Output reuse: log2 | 8 × 3, float64 | 573.9 | 532.9 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 712.6 | 660.4 | 1.08× faster |
| trunc | 1,024 elements | 633.1 | 586.7 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,626.0 | 20,001.0 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,309.0 | 26,088.5 | 1.09× faster |
| linalg.norm | 1,024 elements | 1,223.4 | 1,125.8 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 284.0 | 259.9 | 1.09× faster |
| Array protocol: len | 3 int64 elements | 51.5 | 47.1 | 1.09× faster |
| integer operator.absolute | 1,024 elements, int64 | 684.3 | 622.2 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,738.3 | 2,487.7 | 1.10× faster |
| Array method: tolist | 3 elements | 124.8 | 113.3 | 1.10× faster |
| Output reuse: log1p | 8 × 3, float64 | 595.0 | 540.1 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,425.0 | 7,628.2 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.1 | 125.9 | 1.10× faster |
| in-place mod | 1,024 elements | 9,218.5 | 8,280.0 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,512.8 | 7,641.0 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,508.2 | 7,636.8 | 1.11× faster |
| Output reuse: expm1 | 8 × 3, float64 | 582.3 | 522.1 | 1.12× faster |
| isinf | 1,024 elements | 585.8 | 520.9 | 1.12× faster |
| bincount | 1,024 elements | 1,274.9 | 1,131.4 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.9 | 120.6 | 1.13× faster |
| normalize | 1,024 elements | 2,878.2 | 2,550.6 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,135.3 | 16,053.6 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,709.5 | 3,281.0 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 120.5 | 1.13× faster |
| add | 1,024 elements | 782.9 | 690.9 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,696.0 | 7,656.5 | 1.14× faster |
| fmin.different | 1,024 elements | 699.1 | 615.4 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,640.5 | 7,588.5 | 1.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 648.3 | 566.9 | 1.14× faster |
| remainder | 1,024 elements | 8,086.1 | 7,068.7 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.4 | 155.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.6 | 121.1 | 1.14× faster |
| Output reuse: trunc | 512 × 3, float64 | 828.3 | 723.1 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.8 | 121.8 | 1.15× faster |
| Array method: transpose | 1,024 elements | 234.4 | 204.1 | 1.15× faster |
| fmax | 1,024 elements | 727.3 | 631.5 | 1.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 890.0 | 772.6 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 623.7 | 538.5 | 1.16× faster |
| fmin | 1,024 elements | 766.8 | 661.6 | 1.16× faster |
| isnan | 1,024 elements | 567.9 | 488.3 | 1.16× faster |
| logical and | 1,024 elements | 1,626.3 | 1,391.0 | 1.17× faster |
| Array method: transpose | 3 elements | 235.5 | 201.4 | 1.17× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,619.9 | 2,225.0 | 1.18× faster |
| floor divide | 1,024 elements | 9,050.1 | 7,662.3 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,125.5 | 5,166.5 | 1.19× faster |
| mod | 1,024 elements | 8,418.4 | 7,086.3 | 1.19× faster |
| trunc | 3 elements | 376.0 | 315.5 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,428.5 | 3,712.0 | 1.19× faster |
| power | 3 elements | 450.0 | 376.4 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,619.2 | 1,348.3 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,129.0 | 5,102.0 | 1.20× faster |
| pow | 3 elements | 450.2 | 374.5 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 934.0 | 774.0 | 1.21× faster |
| square | 3 elements | 370.5 | 306.9 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,171.5 | 8,369.3 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,218.7 | 8,398.1 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.8 | 87.6 | 1.22× faster |
| signbit | 1,024 elements | 532.1 | 433.4 | 1.23× faster |
| Array method: astype | 1,024 elements | 786.9 | 640.9 | 1.23× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,054.4 | 858.5 | 1.23× faster |
| logical xor | 1,024 elements | 1,615.3 | 1,308.7 | 1.23× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.3 | 348.2 | 1.24× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,378.5 | 2,721.0 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,444.1 | 52,373.8 | 1.25× faster |
| remainder | 3 elements | 427.1 | 340.6 | 1.25× faster |
| mod | 3 elements | 427.0 | 340.3 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 811.0 | 645.6 | 1.26× faster |
| around.decimals | 1,024 elements | 3,934.9 | 3,131.2 | 1.26× faster |
| not equal | 1,024 elements | 569.2 | 451.9 | 1.26× faster |
| take | 1,024 elements | 2,274.7 | 1,804.1 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,888.5 | 3,062.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,159.5 | 2,484.1 | 1.27× faster |
| greater equal | 1,024 elements | 567.5 | 446.0 | 1.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,252.9 | 1,769.8 | 1.27× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 970.0 | 759.5 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 807.3 | 631.9 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,418.6 | 45,663.9 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,058.5 | 3,155.5 | 1.29× faster |
| round.decimals | 1,024 elements | 4,033.3 | 3,135.0 | 1.29× faster |
| floor divide | 3 elements | 424.2 | 329.3 | 1.29× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,656.5 | 9,823.3 | 1.29× faster |
| less | 1,024 elements | 577.1 | 447.9 | 1.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 523.4 | 406.1 | 1.29× faster |
| square | 1,024 elements | 619.2 | 480.0 | 1.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,245.1 | 964.3 | 1.29× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,309.4 | 1,784.1 | 1.29× faster |
| maximum | 1,024 elements | 752.9 | 576.6 | 1.31× faster |
| count nonzero | 1,024 elements | 795.1 | 606.8 | 1.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 351.7 | 268.3 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,836.0 | 2,922.0 | 1.31× faster |
| Arguments: bincount weights | 512 elements | 1,064.2 | 810.2 | 1.31× faster |
| less equal | 1,024 elements | 597.1 | 454.2 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 411.7 | 312.8 | 1.32× faster |
| integer add | 1,024 elements, int64 | 704.8 | 534.9 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,044.0 | 3,068.5 | 1.32× faster |
| Array method: reshape | 1,024 elements | 208.0 | 156.9 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,423.2 | 1,072.7 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.6 | 117.6 | 1.33× faster |
| rint | 1,024 elements | 606.8 | 455.3 | 1.33× faster |
| equal | 1,024 elements | 607.3 | 455.1 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,993.5 | 9,733.6 | 1.33× faster |
| greater | 1,024 elements | 608.9 | 455.3 | 1.34× faster |
| divide | 1,024 elements | 962.7 | 718.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,171.5 | 3,109.5 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,922.6 | 9,630.6 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 808.4 | 596.8 | 1.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 726.6 | 536.0 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 797.2 | 587.9 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.5 | 115.8 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,400.2 | 1,029.1 | 1.36× faster |
| true divide | 1,024 elements | 978.9 | 718.2 | 1.36× faster |
| Output reuse: sign | 512 × 3, float64 | 1,763.8 | 1,282.3 | 1.38× faster |
| subtract | 1,024 elements | 780.4 | 567.3 | 1.38× faster |
| sqrt | 1,024 elements | 1,180.0 | 857.3 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,097.0 | 2,965.5 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,360.0 | 15,448.0 | 1.38× faster |
| random.randint | 1,024 elements | 11,864.2 | 8,580.0 | 1.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 426.3 | 308.1 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,486.0 | 6,115.5 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,023.5 | 2,898.0 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,036.5 | 2,905.0 | 1.39× faster |
| Output reuse: rint | 512 × 3, float64 | 818.6 | 588.5 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,577.0 | 6,165.5 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,744.5 | 6,267.5 | 1.40× faster |
| squeeze | 1 × 3 | 279.7 | 199.7 | 1.40× faster |
| hypot | 1,024 elements | 9,111.7 | 6,474.6 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 739.3 | 524.8 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,316.5 | 5,874.3 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,772.0 | 6,182.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 764.3 | 538.3 | 1.42× faster |
| Array method: ravel | 1,024 elements | 140.1 | 98.5 | 1.42× faster |
| frombuffer.writable | 3 elements | 249.1 | 175.1 | 1.42× faster |
| random.seed | seed value | 1,389.1 | 974.9 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,072.0 | 6,356.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,083.5 | 15,471.5 | 1.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,209.5 | 6,447.5 | 1.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,113.4 | 3,577.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 976.5 | 682.5 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,486.0 | 14,990.5 | 1.43× faster |
| Arguments: take clip | 512 × 3, float64 | 2,604.1 | 1,815.9 | 1.43× faster |
| Array method: ravel | 3 elements | 139.9 | 97.1 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,768.6 | 3,305.8 | 1.44× faster |
| Output reuse: divide | 512 × 3, float64 | 1,549.4 | 1,073.3 | 1.44× faster |
| sign | 1,024 elements | 1,230.6 | 852.1 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 8,496.9 | 5,871.5 | 1.45× faster |
| integer operator.add | 1,024 elements, int64 | 757.3 | 523.2 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 559.6 | 386.6 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 1,522.2 | 1,049.1 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 568.8 | 391.7 | 1.45× faster |
| float64 | scalar 3 | 133.7 | 91.7 | 1.46× faster |
| Array method: prod | 1,024 elements | 1,761.7 | 1,205.9 | 1.46× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,010.5 | 691.5 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,804.0 | 1,233.0 | 1.46× faster |
| interp | 1,024 elements | 7,296.9 | 4,986.7 | 1.46× faster |
| integer maximum | 1,024 elements, int64 | 772.6 | 527.9 | 1.46× faster |
| atleast 1d | 3 elements | 244.6 | 166.4 | 1.47× faster |
| Output reuse: tan | 8 × 3, float64 | 566.9 | 385.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,261.5 | 2,897.0 | 1.47× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,741.5 | 2,543.0 | 1.47× faster |
| atleast 1d | 1,024 elements | 244.9 | 166.3 | 1.47× faster |
| float64 | scalar 1,024 | 134.9 | 91.6 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,924.5 | 14,877.5 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,086.5 | 2,090.0 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,614.5 | 1,089.0 | 1.48× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,671.5 | 1,120.5 | 1.49× faster |
| Array method: reshape | 3 elements | 207.8 | 139.2 | 1.49× faster |
| iterable | 1,024 elements | 126.0 | 84.3 | 1.49× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 551.3 | 368.7 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,209.5 | 6,822.7 | 1.50× faster |
| iterable | 3 elements | 125.8 | 84.0 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 244.9 | 163.5 | 1.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,294.4 | 863.8 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,621.5 | 1,077.5 | 1.50× faster |
| fromiter | 1,024 elements | 19,890.4 | 13,215.2 | 1.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,560.1 | 1,033.9 | 1.51× faster |
| floor | 1,024 elements | 636.0 | 421.2 | 1.51× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,442.5 | 954.5 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,851.0 | 3,206.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,136.0 | 2,065.5 | 1.52× faster |
| ceil | 1,024 elements | 637.0 | 419.3 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.5 | 953.0 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 578.6 | 380.0 | 1.52× faster |
| concatenate | 1,024 elements | 1,008.0 | 661.3 | 1.52× faster |
| Output reuse: floor divide | 8 × 3, float64 | 880.8 | 577.4 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,536.5 | 14,018.5 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,492.0 | 971.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,882.0 | 3,170.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,457.5 | 946.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,376.5 | 2,840.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,786.5 | 3,098.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,458.0 | 943.5 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 692.8 | 447.9 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,034.5 | 667.5 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,091.1 | 703.8 | 1.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,278.1 | 824.2 | 1.55× faster |
| integer negative | 1,024 elements, int64 | 595.0 | 383.6 | 1.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,270.7 | 819.1 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 828.2 | 533.8 | 1.55× faster |
| zeros | 1,024 elements | 284.4 | 183.1 | 1.55× faster |
| indices | 32 × 32 | 3,083.1 | 1,983.7 | 1.55× faster |
| sqrt out | 512 elements | 819.6 | 526.7 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 417.7 | 268.4 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,888.5 | 14,035.5 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,105.0 | 708.5 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,675.5 | 1,074.0 | 1.56× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,161.5 | 744.5 | 1.56× faster |
| bitwise invert | 1,024 elements | 606.9 | 387.6 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,876.5 | 11,410.5 | 1.57× faster |
| frombuffer | 3 elements | 249.5 | 158.9 | 1.57× faster |
| frombuffer | 1,024 elements | 249.6 | 158.9 | 1.57× faster |
| concatenate | 3 elements | 576.3 | 366.6 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,542.0 | 980.0 | 1.57× faster |
| bitwise not | 1,024 elements | 607.4 | 385.9 | 1.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,491.5 | 2,215.0 | 1.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,520.5 | 16,819.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,290.0 | 2,715.5 | 1.58× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,711.1 | 2,345.9 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,252.0 | 11,519.0 | 1.58× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,860.9 | 16,936.7 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,372.5 | 12,208.0 | 1.59× faster |
| flip | 3 elements | 413.8 | 260.0 | 1.59× faster |
| integer true divide | 1,024 elements, int64 | 2,476.6 | 1,554.9 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,879.0 | 1,179.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,975.0 | 3,122.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,714.5 | 13,620.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,004.5 | 3,138.5 | 1.59× faster |
| multiply | 1,024 elements | 832.6 | 521.5 | 1.60× faster |
| integer divide | 1,024 elements, int64 | 2,487.4 | 1,554.5 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,375.4 | 2,109.2 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,315.0 | 821.5 | 1.60× faster |
| flip | 1,024 elements | 416.8 | 260.1 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,972.5 | 11,839.0 | 1.60× faster |
| integer operator.invert | 1,024 elements, int64 | 609.9 | 380.0 | 1.60× faster |
| abs | 1,024 elements | 610.5 | 380.3 | 1.61× faster |
| nvarray | 3 elements | 170.0 | 105.8 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,737.0 | 1,081.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,506.0 | 10,887.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,914.5 | 3,053.5 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,957.0 | 2,456.0 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,190.4 | 737.8 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,143.5 | 11,864.5 | 1.61× faster |
| diagonal | 1 × 3 | 604.3 | 374.1 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,128.2 | 698.4 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,494.5 | 924.5 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,519.9 | 17,009.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,521.5 | 939.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,494.0 | 922.0 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,500.3 | 1,541.3 | 1.62× faster |
| invert | 1,024 elements | 627.0 | 386.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,648.0 | 12,095.5 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,999.5 | 2,456.5 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,577.5 | 968.5 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 858.2 | 526.5 | 1.63× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,490.5 | 914.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.5 | 950.5 | 1.63× faster |
| integer operator.negative | 1,024 elements, int64 | 619.2 | 377.5 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,510.5 | 918.5 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 810.0 | 492.5 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,302.0 | 13,544.5 | 1.65× faster |
| log | 1,024 elements | 6,049.5 | 3,665.4 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,155.5 | 10,985.5 | 1.65× faster |
| zeros | 3 elements | 169.1 | 102.1 | 1.66× faster |
| absolute | 1,024 elements | 630.7 | 380.1 | 1.66× faster |
| empty | 3 elements | 166.7 | 100.1 | 1.67× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,667.7 | 3,397.9 | 1.67× faster |
| fromiter | 3 elements | 531.1 | 317.7 | 1.67× faster |
| ndim | 1,024 elements | 179.3 | 107.2 | 1.67× faster |
| ndim | 3 elements | 179.5 | 107.3 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 880.1 | 525.6 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,213.0 | 2,513.5 | 1.68× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.0 | 730.5 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,843.3 | 5,255.5 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 731.5 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 721.2 | 428.0 | 1.69× faster |
| copysign | 1,024 elements | 1,252.7 | 742.7 | 1.69× faster |
| Arguments: take clip | 8 × 3, float64 | 1,100.0 | 651.4 | 1.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,540.0 | 3,280.5 | 1.69× faster |
| Arguments: transpose axes | 8 × 3, float64 | 505.0 | 298.8 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 881.6 | 520.8 | 1.69× faster |
| bitwise and | 1,024 elements | 714.6 | 421.9 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.5 | 710.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,165.5 | 4,818.5 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 733.3 | 432.0 | 1.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 435.5 | 256.5 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 507.1 | 298.3 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,341.0 | 2,553.5 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 722.5 | 1.70× faster |
| diagonal | 32 × 32 | 610.9 | 359.2 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,217.0 | 10,120.0 | 1.70× faster |
| operator.xor | 1,024 elements | 707.6 | 415.9 | 1.70× faster |
| empty | 1,024 elements | 197.8 | 116.2 | 1.70× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,191.1 | 699.6 | 1.70× faster |
| copysign | 3 elements | 395.9 | 232.4 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 719.5 | 1.71× faster |
| in-place floor divide | 1,024 elements | 2,188.5 | 1,280.5 | 1.71× faster |
| bitwise xor | 1,024 elements | 719.1 | 420.2 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,572.0 | 3,835.5 | 1.71× faster |
| logical or | 1,024 elements | 1,633.0 | 952.8 | 1.71× faster |
| bitwise or | 1,024 elements | 717.9 | 418.1 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,183.8 | 688.7 | 1.72× faster |
| array | 3 elements | 322.9 | 187.8 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,773.5 | 2,764.0 | 1.73× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 906.5 | 524.5 | 1.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,409.0 | 2,547.5 | 1.73× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 750.0 | 1.73× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,735.0 | 1,000.0 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,880.0 | 2,234.0 | 1.74× faster |
| empty like | 3 elements | 279.2 | 160.5 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.5 | 732.5 | 1.74× faster |
| interp.periodic | 1,024 elements | 38,378.6 | 22,039.6 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,666.5 | 3,248.5 | 1.74× faster |
| var | 1,024 elements | 10,477.7 | 6,003.7 | 1.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,843.5 | 2,202.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.5 | 739.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,288.5 | 737.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,497.5 | 4,853.0 | 1.75× faster |
| exp | 1,024 elements | 5,997.6 | 3,424.6 | 1.75× faster |
| nvarray | 1,024 elements | 292.5 | 166.8 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,996.0 | 2,836.0 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 623.5 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 724.3 | 410.5 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,694.6 | 4,926.3 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,545.0 | 2,008.0 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.5 | 739.5 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,352.0 | 2,456.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.5 | 723.5 | 1.77× faster |
| size | 1,024 elements | 218.4 | 123.1 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.5 | 711.0 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 911.4 | 513.3 | 1.78× faster |
| size | 3 elements | 218.8 | 123.1 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,283.0 | 720.5 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,519.0 | 14,329.0 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,123.9 | 3,999.3 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 737.5 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,240.0 | 2,377.0 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,926.5 | 2,200.5 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,806.0 | 1,570.5 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,021.5 | 9,526.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.5 | 630.5 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 721.0 | 1.79× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,887.1 | 2,167.8 | 1.79× faster |
| bincount | 3 elements | 352.0 | 196.1 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 448.7 | 249.8 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 798.3 | 444.2 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,137.0 | 2,856.0 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 742.8 | 412.4 | 1.80× faster |
| fmin | 3 elements | 433.5 | 240.4 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,139.7 | 630.2 | 1.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,287.5 | 1,816.2 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 450.9 | 249.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.5 | 717.0 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.5 | 727.0 | 1.81× faster |
| fmax | 3 elements | 429.0 | 236.5 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,858.2 | 1,574.9 | 1.81× faster |
| fabs | 3 elements | 360.7 | 198.4 | 1.82× faster |
| Array method: min | 1,024 elements | 808.8 | 444.7 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 752.1 | 413.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,332.0 | 1,827.5 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,162.5 | 2,280.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 440.5 | 241.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.0 | 727.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,296.0 | 708.5 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 444.0 | 242.5 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,341.4 | 1,277.2 | 1.83× faster |
| where(condition): 1d | 8 elements | 401.4 | 218.9 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,902.5 | 14,125.5 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,347.0 | 734.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,159.0 | 13,703.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,287.5 | 2,329.0 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,113.0 | 2,234.0 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.0 | 733.5 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,541.5 | 13,854.5 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.0 | 695.0 | 1.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,063.9 | 575.7 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,320.5 | 10,450.0 | 1.85× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 553.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,926.0 | 4,817.5 | 1.85× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,273.5 | 687.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,434.5 | 9,933.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,677.0 | 4,672.5 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,293.0 | 696.0 | 1.86× faster |
| sinh | 3 elements | 394.8 | 212.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,325.5 | 1,789.5 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,273.5 | 2,299.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,166.0 | 2,241.0 | 1.86× faster |
| arcsinh | 3 elements | 400.6 | 215.4 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,842.5 | 3,673.5 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,903.5 | 2,095.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,212.0 | 10,306.5 | 1.86× faster |
| atleast 2d | 1,024 elements | 472.7 | 253.5 | 1.86× faster |
| var | 3 elements | 8,742.3 | 4,685.4 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,791.5 | 2,031.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,817.0 | 2,044.0 | 1.87× faster |
| atleast 2d | 3 elements | 473.7 | 253.6 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,640.5 | 3,019.5 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,451.5 | 9,339.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,110.5 | 4,872.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 690.5 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,158.6 | 619.1 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.5 | 708.5 | 1.87× faster |
| Output reuse: add | 512 × 3, float64 | 1,124.6 | 596.7 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,980.5 | 2,111.0 | 1.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,172.0 | 12,783.5 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,868.5 | 12,091.5 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,209.5 | 11,737.5 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,992.5 | 12,136.5 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,276.5 | 673.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,289.0 | 2,786.5 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,666.5 | 9,830.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,206.0 | 3,267.0 | 1.90× faster |
| Array method: copy | 3 elements | 242.6 | 127.7 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,242.0 | 11,683.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,719.5 | 3,528.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,764.5 | 3,548.0 | 1.91× faster |
| subtract | 3 elements | 405.1 | 211.9 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,066.0 | 2,122.0 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,867.0 | 2,013.0 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,257.0 | 12,626.5 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 435.5 | 226.5 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.8 | 244.8 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,491.5 | 4,925.5 | 1.93× faster |
| add | 3 elements | 402.1 | 208.6 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,683.0 | 12,269.0 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,132.8 | 586.7 | 1.93× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,030.7 | 1,051.0 | 1.93× faster |
| Array method: flatten | 3 elements | 249.1 | 128.9 | 1.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.0 | 553.0 | 1.93× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 451.0 | 233.0 | 1.94× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.0 | 566.5 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,965.5 | 1,531.0 | 1.94× faster |
| rint | 3 elements | 357.6 | 184.6 | 1.94× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,144.3 | 590.1 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,037.5 | 534.8 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,328.5 | 3,258.0 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,389.5 | 1,230.0 | 1.94× faster |
| Output reuse: clip | 512 × 3, float64 | 2,757.6 | 1,418.4 | 1.94× faster |
| in-place power | 1,024 elements | 913.0 | 469.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 284.9 | 146.2 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,287.5 | 2,708.5 | 1.95× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,359.0 | 1,720.3 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,235.0 | 3,188.5 | 1.96× faster |
| Array method: all | 1,024 elements | 1,363.2 | 696.9 | 1.96× faster |
| multiply | 3 elements | 407.6 | 208.2 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.5 | 403.7 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 456.5 | 233.0 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.0 | 559.5 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,742.5 | 2,928.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,396.0 | 2,241.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,757.0 | 2,424.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,048.0 | 2,062.5 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,185.5 | 2,641.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,245.5 | 2,159.0 | 1.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 559.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 449.5 | 228.5 | 1.97× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,284.5 | 1,160.5 | 1.97× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,576.4 | 5,879.8 | 1.97× faster |
| expm1 | 3 elements | 376.4 | 191.1 | 1.97× faster |
| log10 | 3 elements | 383.4 | 194.6 | 1.97× faster |
| column stack | 1,024 elements | 2,622.3 | 1,330.1 | 1.97× faster |
| empty like | 1,024 elements | 311.0 | 157.7 | 1.97× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 553.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,004.0 | 2,535.5 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,139.0 | 12,227.5 | 1.97× faster |
| log1p | 3 elements | 378.1 | 191.2 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 793.4 | 401.0 | 1.98× faster |
| Arguments: bincount weights | 8 elements | 549.4 | 277.2 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,220.0 | 2,127.5 | 1.98× faster |
| Output reuse: radians | 8 × 3, float64 | 440.9 | 222.0 | 1.99× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,321.5 | 1,670.5 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 547.0 | 1.99× faster |
| log | 3 elements | 372.5 | 187.0 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,748.5 | 2,883.5 | 1.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.0 | 685.0 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,071.5 | 536.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,679.5 | 2,342.5 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.5 | 1,682.0 | 2.00× faster |
| log2 | 3 elements | 374.9 | 187.5 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,886.0 | 3,443.0 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,826.4 | 2,412.3 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,696.5 | 3,845.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.5 | 683.5 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,051.5 | 525.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,382.5 | 3,184.5 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.0 | 542.0 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,381.5 | 1,682.5 | 2.01× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,217.0 | 605.0 | 2.01× faster |
| Array method: max | 1,024 elements | 817.2 | 405.9 | 2.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 407.3 | 202.1 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,142.5 | 2,547.5 | 2.02× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,374.0 | 680.5 | 2.02× faster |
| arcsin | 3 elements | 372.8 | 184.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,658.5 | 2,305.5 | 2.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.5 | 553.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,493.5 | 2,223.5 | 2.02× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,189.5 | 588.0 | 2.02× faster |
| arctan | 3 elements | 373.7 | 184.4 | 2.03× faster |
| fmin.different | 3 elements | 402.3 | 198.4 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,597.0 | 2,267.0 | 2.03× faster |
| signbit | 3 elements | 363.8 | 179.4 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.5 | 2,093.5 | 2.03× faster |
| exp | 3 elements | 372.9 | 183.3 | 2.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,681.6 | 826.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,987.0 | 2,448.0 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,345.0 | 658.5 | 2.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,575.2 | 13,492.5 | 2.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 546.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,000.5 | 10,744.5 | 2.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.5 | 550.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,431.5 | 1,669.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,457.5 | 2,166.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,140.0 | 2,497.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,752.0 | 3,276.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,344.0 | 1,621.0 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,579.5 | 2,219.5 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,601.5 | 2,229.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,475.0 | 2,652.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,638.0 | 1,762.0 | 2.06× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,096.0 | 530.5 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,996.5 | 2,902.5 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.5 | 554.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,629.0 | 3,687.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,225.5 | 2,525.0 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,381.5 | 667.5 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,660.0 | 801.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,806.0 | 3,284.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,448.5 | 2,628.5 | 2.07× faster |
| arange | 1,024 elements | 688.1 | 331.9 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,625.5 | 2,230.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,600.1 | 6,071.6 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,296.0 | 2,551.5 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,445.0 | 10,331.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,111.5 | 2,461.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,670.5 | 804.0 | 2.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 536.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,468.0 | 2,628.5 | 2.08× faster |
| sin out | 8 elements | 466.6 | 223.9 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,561.5 | 1,706.0 | 2.09× faster |
| nonzero | 1,024 elements | 2,931.8 | 1,403.8 | 2.09× faster |
| negative | 1,024 elements | 622.2 | 297.8 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,443.0 | 690.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,241.0 | 1,549.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,519.5 | 2,638.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,625.0 | 2,210.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,222.0 | 2,016.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,941.0 | 1,403.0 | 2.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,149.9 | 1,978.7 | 2.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,396.0 | 665.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 707.0 | 337.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,541.0 | 2,162.0 | 2.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,063.5 | 506.0 | 2.10× faster |
| cumprod | 1,024 elements | 5,340.7 | 2,541.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,498.8 | 712.9 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,888.5 | 1,848.5 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,419.5 | 674.5 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,412.5 | 671.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,369.5 | 2,547.5 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,282.0 | 1,556.5 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,562.0 | 5,947.5 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,525.0 | 1,668.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.5 | 530.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,966.5 | 10,838.0 | 2.12× faster |
| prod | 1,024 elements | 2,427.0 | 1,144.4 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.5 | 2,546.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,540.0 | 2,139.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,480.5 | 1,638.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,298.0 | 2,492.5 | 2.13× faster |
| logical xor | 3 elements | 402.0 | 189.1 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,358.5 | 1,578.5 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.5 | 1,574.0 | 2.13× faster |
| Array method: copy | 1,024 elements | 427.1 | 200.7 | 2.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,355.0 | 1,575.5 | 2.13× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,582.5 | 743.0 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 515.5 | 2.13× faster |
| operator.divmod | 3 elements | 1,004.5 | 471.3 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.0 | 526.0 | 2.14× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 793.8 | 371.3 | 2.14× faster |
| arctan2 | 3 elements | 434.0 | 203.0 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 697.8 | 325.2 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 713.5 | 332.5 | 2.15× faster |
| copy | 3 elements | 427.6 | 199.2 | 2.15× faster |
| Array method: astype | 3 elements | 308.4 | 143.5 | 2.15× faster |
| rad2deg | 3 elements | 365.5 | 169.9 | 2.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,294.5 | 2,460.5 | 2.15× faster |
| 3D vector subtraction | pre-existing rows | 430.1 | 199.6 | 2.15× faster |
| 3D vector addition | pre-existing rows | 432.8 | 200.7 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,406.5 | 10,384.5 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,256.0 | 1,508.5 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,009.5 | 1,393.5 | 2.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,153.5 | 1,458.5 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,314.0 | 1,532.5 | 2.16× faster |
| 2D vector subtraction | pre-existing rows | 429.5 | 198.5 | 2.16× faster |
| degrees | 3 elements | 365.4 | 168.8 | 2.16× faster |
| integer divmod | 3 elements, int64 | 972.7 | 449.2 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 703.9 | 324.9 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,842.5 | 2,695.5 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 702.3 | 323.7 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 414.1 | 190.8 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 434.1 | 200.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.0 | 513.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,168.5 | 2,376.5 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,341.5 | 616.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,203.5 | 2,843.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,835.5 | 2,670.0 | 2.19× faster |
| Output reuse: concatenate | 8 × 3, float64 | 833.5 | 381.3 | 2.19× faster |
| isinf | 3 elements | 379.3 | 173.5 | 2.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,278.0 | 2,871.0 | 2.19× faster |
| argmax | 1,024 elements | 1,130.4 | 516.8 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,701.0 | 2,149.0 | 2.19× faster |
| deg2rad | 3 elements | 365.6 | 167.1 | 2.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,472.2 | 12,082.6 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 735.5 | 335.5 | 2.19× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 491.0 | 2.19× faster |
| 2D vector addition | pre-existing rows | 439.1 | 199.9 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,440.5 | 655.5 | 2.20× faster |
| isfinite | 3 elements | 383.1 | 174.1 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,815.5 | 824.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,446.0 | 1,110.0 | 2.20× faster |
| 2D vector component-wise multiplication | pre-existing rows | 438.3 | 198.9 | 2.20× faster |
| Array method: flatten | 1,024 elements | 445.0 | 201.9 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.5 | 507.0 | 2.21× faster |
| logical or | 3 elements | 415.0 | 188.1 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,894.0 | 2,217.5 | 2.21× faster |
| radians | 3 elements | 370.0 | 167.6 | 2.21× faster |
| arcsinh | 1,024 elements | 17,004.1 | 7,697.4 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,024.0 | 915.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,460.0 | 2,466.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,872.5 | 2,197.5 | 2.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.0 | 509.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,153.5 | 22,573.5 | 2.22× faster |
| searchsorted | 1,024 elements | 13,673.0 | 6,150.6 | 2.22× faster |
| isnan | 3 elements | 379.8 | 170.6 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,529.5 | 2,481.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,809.5 | 811.5 | 2.23× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,473.2 | 2,452.9 | 2.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.0 | 502.5 | 2.23× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,536.7 | 688.2 | 2.23× faster |
| true divide | 3 elements | 399.4 | 178.8 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,281.5 | 573.0 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,278.0 | 1,465.5 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.5 | 576.0 | 2.24× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,137.5 | 954.5 | 2.24× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,503.6 | 671.3 | 2.24× faster |
| divide | 3 elements | 400.3 | 178.6 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,514.5 | 22,529.5 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 706.9 | 314.6 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,953.5 | 2,203.5 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,780.0 | 1,681.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,712.5 | 2,539.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.5 | 582.5 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 555.5 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,463.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,479.5 | 655.5 | 2.26× faster |
| flatnonzero | 1,024 elements | 3,402.3 | 1,506.7 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 490.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 579.5 | 2.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.5 | 2,032.5 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,257.0 | 555.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,160.5 | 1,391.5 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.5 | 561.0 | 2.27× faster |
| arange | 3 elements | 381.4 | 167.7 | 2.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,175.5 | 515.5 | 2.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 714.9 | 313.1 | 2.28× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,471.9 | 644.1 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,280.0 | 560.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,299.5 | 568.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.0 | 555.5 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.5 | 588.5 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,039.5 | 889.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.5 | 2,176.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,251.5 | 1,414.5 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.5 | 572.5 | 2.30× faster |
| squared distance | 1,024 elements | 1,738.4 | 755.9 | 2.30× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 656.5 | 284.5 | 2.31× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,590.9 | 1,121.8 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,319.5 | 571.0 | 2.31× faster |
| Output reuse: sign | 8 × 3, float64 | 432.5 | 186.9 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,296.0 | 560.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,012.0 | 2,165.5 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,319.5 | 569.5 | 2.32× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 655.0 | 282.5 | 2.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.0 | 488.0 | 2.32× faster |
| integer remainder | 3 elements, int64 | 415.2 | 178.8 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 578.0 | 2.32× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,660.7 | 2,432.9 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,062.5 | 1,746.0 | 2.33× faster |
| Output reuse: rint | 8 × 3, float64 | 404.1 | 173.5 | 2.33× faster |
| integer mod | 3 elements, int64 | 414.9 | 178.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,881.0 | 2,088.0 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,297.0 | 554.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,488.6 | 11,308.9 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.0 | 534.5 | 2.34× faster |
| Output reuse: floor | 8 × 3, float64 | 414.9 | 176.9 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 408.7 | 174.2 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,463.0 | 623.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,072.0 | 2,160.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,104.0 | 8,123.0 | 2.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,282.6 | 1,394.9 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,845.5 | 2,057.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,046.0 | 2,141.0 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.5 | 546.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,192.0 | 2,201.0 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,266.0 | 1,384.5 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,141.0 | 8,107.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,069.0 | 1,723.0 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,363.5 | 577.0 | 2.36× faster |
| nonzero | 3 elements | 505.4 | 213.6 | 2.37× faster |
| Arguments: interp period | 512 elements | 17,377.4 | 7,340.5 | 2.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,215.0 | 512.5 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,242.7 | 945.5 | 2.37× faster |
| unravel index | 3 elements | 742.3 | 312.8 | 2.37× faster |
| Output reuse: isfinite | 8 × 3, float64 | 433.4 | 182.6 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,040.0 | 2,121.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.0 | 562.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,470.0 | 1,877.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,486.5 | 1,464.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,296.5 | 544.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.5 | 557.0 | 2.38× faster |
| right shift | 3 elements | 396.7 | 166.4 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,193.5 | 1,339.0 | 2.38× faster |
| transpose | 16 × 64 | 364.2 | 152.7 | 2.39× faster |
| Array protocol: pickle | 3 int64 elements | 4,444.7 | 1,862.7 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 675.0 | 282.5 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 406.3 | 170.0 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,075.5 | 1,705.0 | 2.39× faster |
| bitwise xor | 3 elements | 395.1 | 165.0 | 2.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 424.4 | 177.1 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,369.5 | 2,240.5 | 2.40× faster |
| bitwise or | 3 elements | 395.5 | 164.8 | 2.40× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 859.0 | 357.6 | 2.40× faster |
| integer less equal | 3 elements, int64 | 400.1 | 166.3 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,996.0 | 2,076.0 | 2.41× faster |
| bitwise and | 3 elements | 397.6 | 165.2 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,088.0 | 2,113.5 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,016.0 | 1,668.0 | 2.41× faster |
| integer equal | 3 elements, int64 | 399.3 | 165.8 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,641.5 | 7,734.5 | 2.41× faster |
| integer not equal | 3 elements, int64 | 397.6 | 164.9 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,329.0 | 551.0 | 2.41× faster |
| integer greater | 3 elements, int64 | 399.2 | 165.5 | 2.41× faster |
| integer less | 3 elements, int64 | 398.1 | 165.0 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 678.0 | 281.0 | 2.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,502.5 | 622.0 | 2.42× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.5 | 545.0 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,367.5 | 565.5 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,698.5 | 11,029.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,309.0 | 540.5 | 2.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,133.5 | 2,119.5 | 2.42× faster |
| integer greater equal | 3 elements, int64 | 398.5 | 164.4 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,497.0 | 2,267.5 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,781.0 | 1,972.0 | 2.42× faster |
| Output reuse: ceil | 8 × 3, float64 | 428.7 | 176.8 | 2.42× faster |
| left shift | 3 elements | 401.1 | 165.3 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,361.5 | 561.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.0 | 546.0 | 2.43× faster |
| integer pow | 3 elements, int64 | 396.6 | 163.3 | 2.43× faster |
| Output reuse: sqrt | 8 × 3, float64 | 416.2 | 171.2 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,569.5 | 2,289.5 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,612.0 | 10,937.0 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,400.1 | 986.2 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.0 | 484.5 | 2.44× faster |
| diff | 1,024 elements | 2,212.4 | 908.3 | 2.44× faster |
| integer power | 3 elements, int64 | 398.1 | 163.4 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 558.0 | 229.0 | 2.44× faster |
| hypot | 3 elements | 409.9 | 168.1 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,472.0 | 603.5 | 2.44× faster |
| shape | 1,024 elements | 203.2 | 83.3 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,405.8 | 986.1 | 2.44× faster |
| shape | 3 elements | 202.9 | 83.1 | 2.44× faster |
| Array protocol: iter | 1,024 int64 elements | 29,016.2 | 11,878.9 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,789.5 | 7,692.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,834.0 | 750.5 | 2.44× faster |
| where | 1,024 elements | 1,770.4 | 723.6 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,497.5 | 1,428.5 | 2.45× faster |
| Output reuse: right shift | 8 × 3, int64 | 804.1 | 328.4 | 2.45× faster |
| Output reuse: isnan | 8 × 3, float64 | 435.5 | 177.8 | 2.45× faster |
| ceil | 3 elements | 370.2 | 151.1 | 2.45× faster |
| sqrt out | 8 elements | 404.9 | 165.1 | 2.45× faster |
| Output reuse: abs | 8 × 3, float64 | 420.6 | 171.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,948.5 | 10,579.0 | 2.45× faster |
| less equal | 3 elements | 409.8 | 167.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,516.0 | 2,247.0 | 2.45× faster |
| transpose | 1 × 3 | 361.5 | 147.2 | 2.46× faster |
| not equal | 3 elements | 409.4 | 166.6 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,481.0 | 2,230.0 | 2.46× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,186.0 | 7,396.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,289.0 | 2,147.0 | 2.46× faster |
| vstack | 1,024 elements | 2,276.3 | 923.3 | 2.47× faster |
| array equal | 1,024 elements | 1,759.8 | 713.8 | 2.47× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 907.8 | 368.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,252.0 | 2,128.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,982.5 | 10,512.0 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 707.0 | 286.0 | 2.47× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,687.5 | 682.0 | 2.47× faster |
| divmod | 3 elements | 957.9 | 387.1 | 2.47× faster |
| equal | 3 elements | 414.9 | 167.2 | 2.48× faster |
| Output reuse: negative | 8 × 3, float64 | 426.4 | 171.7 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,350.5 | 3,362.5 | 2.48× faster |
| less | 3 elements | 410.6 | 165.3 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,503.0 | 604.5 | 2.49× faster |
| isscalar | 3 elements | 678.3 | 272.7 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 749.0 | 301.0 | 2.49× faster |
| copy | 1,024 elements | 642.6 | 258.0 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,556.5 | 624.5 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,646.5 | 1,462.5 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 674.5 | 270.5 | 2.49× faster |
| isscalar | 1,024 elements | 679.9 | 272.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,608.5 | 3,445.5 | 2.50× faster |
| floor | 3 elements | 378.1 | 151.3 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,903.0 | 761.5 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 423.2 | 169.2 | 2.50× faster |
| greater equal | 3 elements | 410.4 | 164.0 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,429.0 | 970.3 | 2.50× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,311.4 | 1,720.6 | 2.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,426.5 | 2,165.5 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,312.0 | 523.0 | 2.51× faster |
| arctan | 1,024 elements | 6,212.1 | 2,476.2 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,376.5 | 1,744.0 | 2.51× faster |
| interp.unordered | 3 elements | 781.2 | 311.1 | 2.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,385.5 | 2,142.0 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 676.5 | 269.0 | 2.51× faster |
| reshape | 1,024 elements | 624.8 | 248.4 | 2.52× faster |
| Output reuse: vecdot | 8 × 3, float64 | 984.0 | 390.9 | 2.52× faster |
| Output reuse: fabs | 8 × 3, float64 | 429.2 | 170.4 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 380.3 | 150.9 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,370.5 | 1,733.0 | 2.52× faster |
| interp | 3 elements | 779.3 | 308.1 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,326.0 | 524.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 677.0 | 267.5 | 2.53× faster |
| repeat | 1,024 elements | 2,753.1 | 1,086.9 | 2.53× faster |
| greater | 3 elements | 420.4 | 165.9 | 2.53× faster |
| arcsin | 1,024 elements | 6,198.8 | 2,445.6 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,542.3 | 1,002.7 | 2.54× faster |
| 3D vector component-wise division | pre-existing rows | 424.2 | 167.3 | 2.54× faster |
| integer subtract | 3 elements, int64 | 394.3 | 155.5 | 2.54× faster |
| Output reuse: left shift | 8 × 3, int64 | 816.6 | 321.7 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,056.5 | 1,204.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.0 | 1,799.5 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 669.5 | 263.5 | 2.54× faster |
| 2D vector component-wise division | pre-existing rows | 420.1 | 165.3 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,239.5 | 487.5 | 2.54× faster |
| log1p | 1,024 elements | 8,340.9 | 3,278.7 | 2.54× faster |
| integer add | 3 elements, int64 | 397.4 | 156.2 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,022.5 | 1,187.0 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,329.5 | 522.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,836.5 | 1,897.0 | 2.55× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,357.7 | 532.4 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 752.0 | 294.5 | 2.55× faster |
| array equiv | 1,024 elements | 2,066.0 | 808.9 | 2.55× faster |
| operator.floordiv | 3 elements | 451.2 | 176.4 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,953.4 | 3,499.3 | 2.56× faster |
| minimum | 3 elements | 412.9 | 161.1 | 2.56× faster |
| integer multiply | 3 elements, int64 | 396.4 | 154.6 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,655.5 | 1,812.5 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,499.5 | 1,751.5 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,103.5 | 1,206.0 | 2.57× faster |
| tan | 3 elements | 381.5 | 148.0 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 766.0 | 296.5 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,347.0 | 1,682.5 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,891.5 | 1,505.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,753.0 | 1,836.0 | 2.59× faster |
| random.rand | 3 elements | 523.1 | 201.8 | 2.59× faster |
| cos | 3 elements | 380.8 | 146.9 | 2.59× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,539.5 | 593.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,782.5 | 1,840.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,739.0 | 2,206.5 | 2.60× faster |
| integer operator.remainder | 3 elements, int64 | 440.3 | 169.2 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,727.5 | 2,196.5 | 2.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,240.1 | 858.4 | 2.61× faster |
| logical and | 3 elements | 408.0 | 155.8 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,133.0 | 6,909.5 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.8 | 156.9 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,427.5 | 1,684.0 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,740.5 | 2,944.0 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,407.0 | 1,673.5 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,759.5 | 2,944.5 | 2.64× faster |
| sin | 3 elements | 381.3 | 144.6 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,771.5 | 9,394.0 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,293.5 | 490.5 | 2.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,465.0 | 555.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,340.0 | 507.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,007.5 | 9,088.0 | 2.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,745.5 | 1,417.8 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,033.5 | 9,474.5 | 2.64× faster |
| log2 | 1,024 elements | 7,422.2 | 2,803.1 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,427.5 | 1,669.5 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.5 | 1,736.0 | 2.65× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,194.5 | 7,990.5 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,467.0 | 1,684.0 | 2.65× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,535.4 | 578.7 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,475.5 | 1,684.5 | 2.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,289.5 | 1,612.0 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,345.5 | 9,520.5 | 2.66× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,037.5 | 1,891.5 | 2.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,161.0 | 1,561.5 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,524.0 | 1,697.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,886.0 | 2,207.0 | 2.67× faster |
| unique: return counts | 512 elements | 12,907.7 | 4,838.7 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,695.0 | 1,384.5 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,162.5 | 9,047.0 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 884.2 | 331.0 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,257.3 | 3,464.5 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,696.5 | 1,381.5 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,883.5 | 2,197.5 | 2.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,184.5 | 1,189.0 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,878.5 | 2,938.0 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,481.5 | 552.0 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 423.0 | 157.6 | 2.68× faster |
| arccos | 3 elements | 376.4 | 140.1 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,739.0 | 6,969.0 | 2.69× faster |
| operator.xor | 3 elements | 431.7 | 160.4 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,746.0 | 1,389.5 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,349.0 | 500.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,525.0 | 1,674.5 | 2.70× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 925.0 | 342.0 | 2.70× faster |
| integer operator.less | 3 elements, int64 | 427.1 | 157.8 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 970.5 | 358.5 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,832.5 | 3,996.7 | 2.71× faster |
| argmin | 1,024 elements | 1,120.5 | 413.3 | 2.71× faster |
| diag | 3 elements | 972.3 | 358.6 | 2.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,017.5 | 9,221.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,310.0 | 1,588.5 | 2.71× faster |
| integer operator.equal | 3 elements, int64 | 428.7 | 158.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,729.0 | 2,111.0 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,006.0 | 370.5 | 2.72× faster |
| integer operator.greater equal | 3 elements, int64 | 430.5 | 158.5 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,534.5 | 1,668.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,443.0 | 530.5 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,123.0 | 7,028.0 | 2.72× faster |
| arccos | 1,024 elements | 6,365.6 | 2,338.8 | 2.72× faster |
| integer operator.greater | 3 elements, int64 | 428.0 | 157.2 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 988.0 | 362.5 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,749.5 | 1,375.5 | 2.73× faster |
| integer operator.bitwise or | 3 elements, int64 | 429.8 | 157.6 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 986.5 | 361.5 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,684.5 | 6,844.0 | 2.73× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,025.7 | 740.9 | 2.73× faster |
| operator.left shift | 3 elements | 434.1 | 158.7 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 429.8 | 157.1 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,562.0 | 1,667.0 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,881.7 | 4,705.6 | 2.74× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,467.5 | 536.0 | 2.74× faster |
| operator.right shift | 3 elements | 434.8 | 158.8 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,645.0 | 2,061.0 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,443.5 | 527.0 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,357.5 | 495.5 | 2.74× faster |
| integer operator.less equal | 3 elements, int64 | 432.6 | 157.9 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,798.0 | 2,114.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,018.5 | 371.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 945.5 | 344.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,520.0 | 552.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,910.5 | 2,146.5 | 2.75× faster |
| integer operator.bitwise and | 3 elements, int64 | 434.9 | 157.9 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,254.5 | 1,181.5 | 2.75× faster |
| frombuffer.offset | 3 elements | 483.6 | 175.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 366.8 | 132.7 | 2.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,190.5 | 792.4 | 2.76× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,377.5 | 498.0 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,444.5 | 522.0 | 2.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 946.5 | 342.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,352.5 | 1,572.5 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,434.0 | 518.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,350.0 | 487.5 | 2.77× faster |
| reshape | 3 elements | 638.5 | 230.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,401.5 | 2,666.5 | 2.78× faster |
| sort | 3 elements, non-monotonic | 784.2 | 282.5 | 2.78× faster |
| maximum | 3 elements | 443.0 | 159.3 | 2.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,472.5 | 529.5 | 2.78× faster |
| in-place right shift | 1,024 elements | 1,435.5 | 516.0 | 2.78× faster |
| argwhere | 1,024 elements | 5,224.8 | 1,876.6 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.0 | 1,370.0 | 2.79× faster |
| matmul | 1,024 elements | 921.7 | 330.7 | 2.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,105.0 | 1,112.0 | 2.79× faster |
| bitwise not | 3 elements | 368.9 | 131.9 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 515.0 | 2.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,431.0 | 511.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,287.0 | 1,530.5 | 2.80× faster |
| bitwise invert | 3 elements | 369.8 | 132.0 | 2.80× faster |
| frombuffer.offset | 1,024 elements | 490.5 | 175.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,434.0 | 511.5 | 2.80× faster |
| integer abs | 3 elements, int64 | 361.2 | 128.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,719.5 | 2,034.5 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,450.0 | 515.5 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 954.0 | 339.0 | 2.81× faster |
| integer minimum | 3 elements, int64 | 403.3 | 143.3 | 2.81× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,454.0 | 516.5 | 2.82× faster |
| positive | 3 elements | 374.8 | 133.0 | 2.82× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,614.3 | 3,411.0 | 2.82× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,467.5 | 520.0 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,005.0 | 355.0 | 2.83× faster |
| invert | 3 elements | 373.7 | 132.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,876.0 | 1,367.0 | 2.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,166.0 | 6,758.0 | 2.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,343.0 | 1,178.5 | 2.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,396.0 | 2,605.0 | 2.84× faster |
| column stack | 3 elements | 1,624.9 | 571.7 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,905.5 | 1,374.0 | 2.84× faster |
| integer absolute | 3 elements, int64 | 369.1 | 129.8 | 2.84× faster |
| sign | 3 elements | 382.3 | 134.4 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,508.0 | 1,584.5 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 950.5 | 334.0 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,191.5 | 1,472.5 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.5 | 521.0 | 2.85× faster |
| vstack | 3 elements | 1,796.5 | 630.5 | 2.85× faster |
| operator.matmul | 1,024 elements | 842.9 | 295.8 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,925.0 | 2,076.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,480.5 | 1,568.5 | 2.86× faster |
| fliplr | 1,024 elements | 345.7 | 121.0 | 2.86× faster |
| integer maximum | 3 elements, int64 | 404.9 | 141.7 | 2.86× faster |
| Output reuse: round | 8 × 3, float64 | 1,028.0 | 359.4 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,497.5 | 523.5 | 2.86× faster |
| count nonzero | 3 elements | 279.2 | 97.4 | 2.87× faster |
| fliplr | 3 elements | 345.3 | 120.2 | 2.87× faster |
| integer operator.add | 3 elements, int64 | 430.4 | 149.8 | 2.87× faster |
| integer operator.multiply | 3 elements, int64 | 429.0 | 149.0 | 2.88× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,235.4 | 3,207.6 | 2.88× faster |
| logical not | 3 elements | 374.7 | 130.1 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,402.0 | 485.5 | 2.89× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,519.0 | 526.0 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,916.0 | 1,356.0 | 2.89× faster |
| inner | 1,024 elements | 827.1 | 286.1 | 2.89× faster |
| integer operator.subtract | 3 elements, int64 | 426.5 | 146.9 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,378.0 | 473.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,433.5 | 492.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,345.5 | 1,491.0 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,541.0 | 527.5 | 2.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 972.5 | 332.5 | 2.92× faster |
| around.decimals | 3 elements | 2,542.3 | 868.8 | 2.93× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 512.0 | 2.93× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,535.0 | 5,299.5 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,838.0 | 2,329.5 | 2.94× faster |
| broadcast arrays | 3 elements | 1,045.1 | 356.0 | 2.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,383.5 | 1,152.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.0 | 1,326.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,434.5 | 1,165.0 | 2.95× faster |
| integer negative | 3 elements, int64 | 387.4 | 131.4 | 2.95× faster |
| broadcast arrays | 1,024 elements | 1,047.0 | 355.0 | 2.95× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,576.0 | 534.0 | 2.95× faster |
| round.decimals | 3 elements | 2,584.9 | 873.4 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,762.5 | 2,279.5 | 2.97× faster |
| integer true divide | 3 elements, int64 | 870.5 | 293.3 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,796.0 | 2,289.0 | 2.97× faster |
| diag | 32 elements | 1,334.5 | 449.3 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,428.0 | 480.5 | 2.97× faster |
| flatnonzero | 3 elements | 905.1 | 304.5 | 2.97× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 2,266.0 | 2.98× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,575.5 | 1,200.0 | 2.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,002.5 | 335.5 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,913.0 | 2,313.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,319.0 | 440.5 | 2.99× faster |
| result type | 1,024 elements | 224.0 | 74.8 | 2.99× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.0 | 500.5 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,996.5 | 5,006.5 | 3.00× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,136.4 | 4,371.2 | 3.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,620.5 | 1,202.0 | 3.01× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,602.5 | 531.6 | 3.01× faster |
| ptp | 1,024 elements | 2,504.9 | 830.3 | 3.02× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,057.0 | 681.0 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 375.8 | 124.4 | 3.02× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,602.9 | 530.5 | 3.02× faster |
| where(condition): 2d | 512 × 2 | 5,524.3 | 1,827.7 | 3.02× faster |
| result type | 3 elements | 225.8 | 74.7 | 3.02× faster |
| dot | 1,024 elements | 698.4 | 231.0 | 3.02× faster |
| linspace: dtype=float64 | 512 samples | 5,909.5 | 1,954.4 | 3.02× faster |
| ones | 1,024 elements | 1,144.4 | 378.4 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,464.5 | 484.0 | 3.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,552.5 | 1,172.5 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,708.5 | 1,223.5 | 3.03× faster |
| eye | 2 × 2 | 1,026.5 | 338.2 | 3.04× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 914.0 | 301.0 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,395.5 | 459.5 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,363.5 | 448.5 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,965.5 | 2,291.0 | 3.04× faster |
| Arguments: index range | 512 × 3, float64 | 26,821.8 | 8,821.1 | 3.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,550.0 | 508.5 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,247.0 | 408.0 | 3.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,436.5 | 470.0 | 3.06× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,715.0 | 886.6 | 3.06× faster |
| integer divide | 3 elements, int64 | 903.6 | 295.0 | 3.06× faster |
| expm1 | 1,024 elements | 7,448.1 | 2,431.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,615.5 | 1,179.5 | 3.07× faster |
| in-place mod | 3 elements | 1,005.0 | 327.5 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,536.5 | 500.0 | 3.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,485.2 | 1,777.2 | 3.09× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,286.1 | 416.5 | 3.09× faster |
| linspace: dtype=bool | 512 samples | 6,732.5 | 2,176.8 | 3.09× faster |
| abs | 3 elements | 381.9 | 123.4 | 3.09× faster |
| 3D vector absolute value | pre-existing rows | 383.2 | 123.4 | 3.11× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,995.1 | 640.9 | 3.11× faster |
| integer operator.invert | 3 elements, int64 | 393.5 | 126.3 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,604.5 | 6,930.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,361.0 | 4,283.5 | 3.12× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,665.7 | 533.9 | 3.12× faster |
| linspace: dtype=int64 | 512 samples | 7,519.6 | 2,409.4 | 3.12× faster |
| integer positive | 1,024 elements, int64 | 604.4 | 193.3 | 3.13× faster |
| distance | 1,024 elements | 2,513.6 | 803.5 | 3.13× faster |
| bool | scalar 1,024 | 261.8 | 83.6 | 3.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,242.0 | 4,228.5 | 3.13× faster |
| integer operator.positive | 3 elements, int64 | 391.5 | 125.0 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,420.5 | 453.5 | 3.13× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,791.0 | 4,719.5 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,496.5 | 477.5 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,520.5 | 484.5 | 3.14× faster |
| bool | scalar 3 | 262.1 | 83.4 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,422.0 | 452.0 | 3.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 624.5 | 198.3 | 3.15× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,764.5 | 5,003.0 | 3.15× faster |
| isneginf | 1,024 elements | 1,827.2 | 579.7 | 3.15× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,542.4 | 489.2 | 3.15× faster |
| negative | 3 elements | 386.0 | 122.4 | 3.15× faster |
| absolute | 3 elements | 388.6 | 122.6 | 3.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,514.0 | 6,779.0 | 3.17× faster |
| 3D vector unary plus | pre-existing rows | 399.3 | 125.3 | 3.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,912.4 | 600.1 | 3.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,581.5 | 496.0 | 3.19× faster |
| array equiv | 3 elements | 1,575.8 | 493.8 | 3.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,723.5 | 1,165.5 | 3.19× faster |
| sqrt | 3 elements | 372.1 | 116.4 | 3.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,947.6 | 607.0 | 3.21× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.6 | 118.3 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,175.5 | 365.0 | 3.22× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,116.3 | 346.2 | 3.22× faster |
| integer operator.true divide | 3 elements, int64 | 910.1 | 281.9 | 3.23× faster |
| 2D vector unary plus | pre-existing rows | 405.3 | 125.1 | 3.24× faster |
| integer operator.absolute | 3 elements, int64 | 394.5 | 121.6 | 3.24× faster |
| Array method: any | 3 elements | 1,095.6 | 336.8 | 3.25× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,359.1 | 725.1 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,969.0 | 1,219.0 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,979.0 | 1,529.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,513.0 | 464.5 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,584.5 | 1,406.5 | 3.26× faster |
| moveaxis | 16 × 64 | 2,053.6 | 629.3 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,569.5 | 1,399.5 | 3.27× faster |
| stack | 1,024 elements | 2,776.0 | 849.4 | 3.27× faster |
| diff | 3 elements | 1,723.0 | 524.1 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.5 | 1,397.0 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.5 | 1,394.5 | 3.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,846.8 | 560.6 | 3.29× faster |
| take | 3 elements | 822.6 | 249.4 | 3.30× faster |
| linspace: retstep=True | 512 samples | 5,513.1 | 1,668.5 | 3.30× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,442.5 | 436.5 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,619.5 | 1,397.5 | 3.31× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,725.8 | 823.7 | 3.31× faster |
| log10 | 1,024 elements | 9,355.9 | 2,823.0 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,458.5 | 440.0 | 3.31× faster |
| moveaxis | 1 × 3 | 2,088.0 | 629.9 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,994.0 | 3,614.5 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,563.5 | 1,375.0 | 3.32× faster |
| cumsum | 1,024 elements | 3,873.2 | 1,166.8 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 735.3 | 221.1 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,609.0 | 482.5 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,942.5 | 1,481.5 | 3.34× faster |
| integer operator.negative | 3 elements, int64 | 419.1 | 125.4 | 3.34× faster |
| array equal | 3 elements | 1,331.6 | 397.9 | 3.35× faster |
| ones like | 1,024 elements | 1,392.5 | 415.9 | 3.35× faster |
| Arguments: index range | 8 × 3, float64 | 2,147.8 | 641.3 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,673.5 | 3,782.0 | 3.35× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,336.6 | 697.2 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,227.0 | 366.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,451.0 | 432.5 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,231.0 | 3,643.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,901.0 | 3,835.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,329.1 | 692.3 | 3.36× faster |
| nanmin | 1,024 elements, finite/NaN | 3,020.9 | 897.3 | 3.37× faster |
| Output reuse: stack | 8 × 3, float64 | 2,371.9 | 704.0 | 3.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,462.5 | 434.0 | 3.37× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,981.7 | 587.5 | 3.37× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,606.3 | 3,438.1 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,154.0 | 3,889.0 | 3.38× faster |
| around | 1,024 elements | 1,510.0 | 446.2 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,667.0 | 1,674.0 | 3.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,320.1 | 980.7 | 3.39× faster |
| full | 1,024 elements | 1,008.4 | 297.8 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,950.5 | 3,525.0 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,689.0 | 1,678.0 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.0 | 414.5 | 3.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 758.7 | 223.1 | 3.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,736.5 | 1,686.5 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,440.5 | 1,599.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,314.5 | 1,561.5 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 11,456.6 | 3,365.6 | 3.40× faster |
| in-place bitwise and | 1,024 elements | 1,361.0 | 399.5 | 3.41× faster |
| squared length | 1,024 elements | 777.2 | 228.1 | 3.41× faster |
| nanmax | 1,024 elements, finite/NaN | 3,013.1 | 883.6 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,681.1 | 4,011.9 | 3.41× faster |
| Output reuse: clip | 8 × 3, float64 | 2,025.8 | 594.0 | 3.41× faster |
| Array method: prod | 3 elements | 697.6 | 204.5 | 3.41× faster |
| full like | 1,024 elements | 1,169.2 | 342.3 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,757.0 | 1,683.0 | 3.42× faster |
| in-place left shift | 1,024 elements | 1,396.5 | 408.0 | 3.42× faster |
| eye | 32 × 32 | 1,464.4 | 427.4 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,022.5 | 1,463.0 | 3.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,959.6 | 570.6 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,187.0 | 3,548.5 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,088.0 | 3,805.5 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,151.0 | 1,204.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,361.5 | 1,265.0 | 3.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,326.6 | 2,124.7 | 3.45× faster |
| all | 1,024 elements | 2,212.7 | 641.5 | 3.45× faster |
| rollaxis | 16 × 64 | 615.4 | 178.2 | 3.45× faster |
| Arguments: searchsorted right | 512 elements | 1,043.8 | 302.2 | 3.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,278.0 | 1,238.5 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 722.6 | 208.9 | 3.46× faster |
| rollaxis | 1 × 3 | 614.9 | 177.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,061.0 | 3,477.0 | 3.47× faster |
| integer operator.positive | 1,024 elements, int64 | 662.5 | 190.9 | 3.47× faster |
| Array method: sum | 1,024 elements | 848.9 | 244.4 | 3.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 724.8 | 207.8 | 3.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,469.0 | 421.0 | 3.49× faster |
| trace | 32 × 32 | 1,094.7 | 313.7 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,027.5 | 866.1 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,984.5 | 1,425.5 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,359.0 | 3,534.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,055.6 | 872.2 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,614.5 | 1,600.5 | 3.51× faster |
| Output reuse: fmin | 8 × 3, float64 | 748.4 | 213.2 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,457.5 | 3,544.0 | 3.52× faster |
| trace | 1 × 3 | 1,041.9 | 296.3 | 3.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,464.5 | 1,269.5 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,401.0 | 398.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,318.5 | 1,226.0 | 3.52× faster |
| Output reuse: cos | 512 × 3, float64 | 10,710.7 | 3,037.5 | 3.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 728.7 | 206.5 | 3.53× faster |
| in-place floor divide | 3 elements | 1,092.5 | 309.5 | 3.53× faster |
| 3D vector negation | pre-existing rows | 412.3 | 116.8 | 3.53× faster |
| ravel multi index | 3 elements | 908.6 | 256.9 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,378.0 | 3,215.5 | 3.54× faster |
| Output reuse: positive | 512 × 3, float64 | 1,043.7 | 294.9 | 3.54× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 748.6 | 211.4 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,129.5 | 5,958.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,256.0 | 1,198.5 | 3.55× faster |
| isposinf | 1,024 elements | 2,283.9 | 642.7 | 3.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,255.7 | 916.0 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,606.5 | 1,576.0 | 3.56× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,550.0 | 714.5 | 3.57× faster |
| 2D vector negation | pre-existing rows | 413.3 | 115.8 | 3.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,792.5 | 1,342.0 | 3.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,906.0 | 1,372.5 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,407.0 | 3,186.5 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,576.0 | 3,230.5 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,966.0 | 5,571.5 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,263.0 | 1,189.0 | 3.59× faster |
| degrees | 1,024 elements | 1,771.6 | 493.9 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,814.0 | 3,850.5 | 3.59× faster |
| round | 1,024 elements | 1,439.4 | 401.1 | 3.59× faster |
| sin out | 512 elements | 4,080.3 | 1,136.1 | 3.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 701.9 | 195.2 | 3.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,043.5 | 5,573.5 | 3.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,266.0 | 352.0 | 3.60× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,608.0 | 6,000.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,213.0 | 336.5 | 3.60× faster |
| rad2deg | 1,024 elements | 1,771.2 | 491.3 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,642.5 | 3,501.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,966.5 | 3,865.5 | 3.61× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 884.0 | 244.5 | 3.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,490.5 | 688.3 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,816.0 | 3,260.5 | 3.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,714.6 | 1,023.7 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,909.0 | 3,279.5 | 3.63× faster |
| sin | 1,024 elements | 6,847.1 | 1,883.1 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,528.5 | 1,245.0 | 3.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,990.8 | 546.9 | 3.64× faster |
| Output reuse: equal | 8 × 3, float64 | 702.3 | 192.9 | 3.64× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,304.6 | 1,729.5 | 3.65× faster |
| expand dims | 3 elements | 1,236.5 | 339.2 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,750.0 | 1,850.0 | 3.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,838.0 | 7,617.0 | 3.65× faster |
| hstack | 1,024 elements | 1,971.3 | 537.8 | 3.67× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,055.0 | 6,009.0 | 3.67× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,631.5 | 444.0 | 3.67× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,665.5 | 452.5 | 3.68× faster |
| cos | 1,024 elements | 7,602.3 | 2,064.9 | 3.68× faster |
| ix  | 1,024 elements | 1,978.0 | 536.4 | 3.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,807.8 | 1,030.5 | 3.70× faster |
| Output reuse: copysign | 8 × 3, float64 | 699.5 | 189.2 | 3.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,467.5 | 396.5 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,909.0 | 3,207.5 | 3.71× faster |
| Output reuse: sin | 512 × 3, float64 | 10,456.4 | 2,807.4 | 3.72× faster |
| expand dims | 1,024 elements | 1,246.7 | 334.7 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,060.5 | 3,769.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,119.0 | 3,785.0 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 702.4 | 187.6 | 3.74× faster |
| ix  | 3 elements | 1,947.0 | 519.9 | 3.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 701.8 | 187.2 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,392.8 | 903.8 | 3.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,745.5 | 5,791.5 | 3.75× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,614.9 | 429.3 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,323.5 | 3,537.0 | 3.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,773.3 | 1,001.0 | 3.77× faster |
| cross | 1,024 × 3 | 24,242.0 | 6,418.2 | 3.78× faster |
| int64 | scalar 3 | 309.5 | 81.9 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,614.4 | 425.9 | 3.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 706.3 | 186.3 | 3.79× faster |
| meshgrid | two 32-element vectors | 11,381.8 | 2,999.8 | 3.79× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,016.7 | 267.8 | 3.80× faster |
| stack | 3 elements | 1,926.1 | 505.5 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,466.5 | 384.5 | 3.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,919.0 | 1,812.5 | 3.82× faster |
| Output reuse: tan | 512 × 3, float64 | 11,220.8 | 2,934.8 | 3.82× faster |
| Output reuse: greater | 8 × 3, float64 | 726.9 | 189.9 | 3.83× faster |
| fabs | 1,024 elements | 1,751.8 | 454.9 | 3.85× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,018.1 | 264.0 | 3.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,512.8 | 909.5 | 3.86× faster |
| Array method: min | 3 elements | 629.1 | 162.8 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,498.0 | 3,487.5 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,479.0 | 3,474.5 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,888.5 | 1,771.5 | 3.89× faster |
| outer | 1,024 elements | 12,087.8 | 3,105.6 | 3.89× faster |
| in-place bitwise xor | 1,024 elements | 1,308.5 | 336.0 | 3.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,938.5 | 1,266.5 | 3.90× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,464.0 | 374.0 | 3.91× faster |
| int64 | scalar 1,024 | 319.2 | 81.5 | 3.92× faster |
| linspace: endpoint=False | 512 samples | 4,917.9 | 1,253.6 | 3.92× faster |
| intp | scalar 1,024 | 319.1 | 81.3 | 3.92× faster |
| identity | 2 × 2 | 1,419.3 | 361.5 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,445.5 | 3,416.0 | 3.94× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,610.0 | 409.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,504.5 | 2,917.5 | 3.94× faster |
| intp | scalar 3 | 321.0 | 81.4 | 3.94× faster |
| Array method: max | 3 elements | 639.7 | 161.9 | 3.95× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,373.0 | 346.0 | 3.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,931.0 | 2,491.4 | 3.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,009.5 | 1,256.5 | 3.99× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,235.5 | 2,817.5 | 3.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,930.0 | 1,234.5 | 3.99× faster |
| 2D vector addition | indexed row, tuple as right operand | 886.5 | 221.3 | 4.01× faster |
| Output reuse: radians | 512 × 3, float64 | 2,479.2 | 618.2 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 899.3 | 224.1 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 904.5 | 224.7 | 4.03× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 897.5 | 222.1 | 4.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,247.0 | 1,049.0 | 4.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,392.0 | 1,082.5 | 4.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 912.3 | 224.2 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,440.5 | 1,091.0 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,110.8 | 272.6 | 4.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,954.0 | 969.2 | 4.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 1,235.5 | 4.09× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 887.0 | 216.0 | 4.11× faster |
| in-place bitwise or | 1,024 elements | 1,364.5 | 332.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,323.0 | 1,051.0 | 4.11× faster |
| full like | 3 elements | 872.6 | 212.1 | 4.11× faster |
| vecdot | 3 elements | 707.2 | 171.8 | 4.12× faster |
| Array method: any | 1,024 elements | 1,342.7 | 325.4 | 4.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,058.5 | 1,466.0 | 4.13× faster |
| broadcast shapes | 3 elements | 1,126.7 | 272.5 | 4.13× faster |
| linalg.det | 32 × 32 | 9,712.4 | 2,348.5 | 4.14× faster |
| in-place power | 3 elements | 587.5 | 141.5 | 4.15× faster |
| Output reuse: sum | 512 × 3, float64 | 9,056.4 | 2,180.1 | 4.15× faster |
| identity | 32 × 32 | 1,879.4 | 452.1 | 4.16× faster |
| Array protocol: iter | 3 int64 elements | 637.7 | 153.4 | 4.16× faster |
| determinant | 32 × 32 | 9,751.8 | 2,345.6 | 4.16× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 915.8 | 220.0 | 4.16× faster |
| 3D vector addition | indexed row, tuple as right operand | 925.1 | 221.8 | 4.17× faster |
| amin | 1,024 elements | 1,653.9 | 396.1 | 4.18× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 922.0 | 220.6 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 927.1 | 221.4 | 4.19× faster |
| tan | 1,024 elements | 8,177.0 | 1,952.4 | 4.19× faster |
| deg2rad | 1,024 elements | 1,769.8 | 422.2 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,368.0 | 564.0 | 4.20× faster |
| radians | 1,024 elements | 1,768.1 | 419.6 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,981.0 | 1,415.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,851.0 | 1,381.0 | 4.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,234.0 | 1,470.5 | 4.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,439.0 | 1,282.5 | 4.24× faster |
| repeat | 3 elements | 840.5 | 197.5 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 946.5 | 222.4 | 4.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,412.5 | 1,271.5 | 4.26× faster |
| Arguments: searchsorted right | 8 elements | 1,020.8 | 239.8 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 956.3 | 224.4 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,358.5 | 317.5 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,346.0 | 313.5 | 4.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,183.0 | 1,440.0 | 4.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 950.6 | 221.1 | 4.30× faster |
| 3D vector addition | indexed row, tuple as left operand | 965.1 | 224.2 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 966.5 | 223.6 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,456.0 | 567.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,853.5 | 1,350.5 | 4.33× faster |
| full | 3 elements | 728.6 | 166.9 | 4.37× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,221.5 | 279.8 | 4.37× faster |
| positive | 1,024 elements | 840.9 | 192.4 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,844.0 | 1,333.5 | 4.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,687.7 | 3,117.9 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,359.0 | 536.0 | 4.40× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 954.5 | 216.6 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,774.0 | 1,310.0 | 4.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,443.0 | 1,234.0 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,573.5 | 582.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,479.5 | 560.5 | 4.42× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,047.3 | 688.3 | 4.43× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,393.1 | 540.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,868.0 | 1,323.5 | 4.43× faster |
| broadcast to | 3 elements | 2,049.4 | 461.0 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,576.5 | 578.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,739.0 | 1,285.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,510.0 | 562.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,598.5 | 1,253.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,740.0 | 1,278.0 | 4.49× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,750.0 | 612.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,510.0 | 557.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,725.5 | 1,271.5 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,557.0 | 567.5 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,532.5 | 561.5 | 4.51× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,279.2 | 283.6 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,603.5 | 576.5 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,597.5 | 575.0 | 4.52× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,255.7 | 277.8 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,429.0 | 536.5 | 4.53× faster |
| broadcast to | 1,024 elements | 2,085.6 | 460.6 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,354.0 | 519.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,513.5 | 1,215.5 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,503.0 | 551.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,671.5 | 1,245.0 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 882.0 | 193.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,455.0 | 538.0 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,733.5 | 599.0 | 4.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,777.5 | 608.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,821.5 | 1,273.5 | 4.57× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,801.0 | 2,141.4 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,566.5 | 560.5 | 4.58× faster |
| Output reuse: var | 512 × 3, float64 | 28,775.3 | 6,270.0 | 4.59× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 877.0 | 191.0 | 4.59× faster |
| clip | 1,024 elements | 2,575.2 | 560.8 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,385.5 | 1,390.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,603.0 | 566.0 | 4.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,620.0 | 568.5 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,675.5 | 580.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,661.0 | 1,224.0 | 4.62× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 883.5 | 191.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,425.5 | 524.0 | 4.63× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,467.4 | 1,611.9 | 4.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,657.5 | 573.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,616.0 | 564.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,614.5 | 563.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,571.5 | 554.0 | 4.64× faster |
| amax | 1,024 elements | 1,651.4 | 355.5 | 4.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,962.2 | 637.4 | 4.65× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,864.0 | 616.0 | 4.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,006.5 | 1,074.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,844.0 | 1,254.0 | 4.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,589.1 | 770.1 | 4.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,959.4 | 419.7 | 4.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,505.5 | 747.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,696.5 | 574.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,736.0 | 582.0 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,734.5 | 580.5 | 4.71× faster |
| interp.unordered | 1,024 elements | 61,364.6 | 13,018.9 | 4.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,962.1 | 628.1 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,564.5 | 543.5 | 4.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,965.6 | 416.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,222.5 | 1,106.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,747.5 | 1,217.5 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,161.5 | 246.0 | 4.72× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,377.5 | 503.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,536.0 | 535.5 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 965.5 | 203.5 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,370.5 | 499.5 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,291.5 | 272.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,484.0 | 523.0 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,778.5 | 585.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,515.5 | 529.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,740.0 | 576.5 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,168.0 | 245.5 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,643.0 | 555.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,786.5 | 585.0 | 4.76× faster |
| Output reuse: std | 512 × 3, float64 | 29,810.6 | 6,250.3 | 4.77× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,926.5 | 613.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,725.0 | 1,196.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,782.5 | 581.5 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,568.0 | 536.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,865.0 | 597.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,537.0 | 529.0 | 4.80× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,113.0 | 6,069.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,533.0 | 528.0 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 741.9 | 154.4 | 4.81× faster |
| matmul | 3 elements | 789.5 | 164.3 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,644.0 | 1,173.5 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,014.0 | 1,042.0 | 4.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,724.0 | 566.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,797.0 | 581.0 | 4.81× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,460.5 | 510.5 | 4.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,421.5 | 501.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,559.5 | 530.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,511.5 | 520.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,638.5 | 545.5 | 4.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,034.0 | 5,999.0 | 4.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,996.0 | 1,032.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,741.5 | 566.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,785.5 | 574.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,613.5 | 539.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,664.5 | 549.5 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,309.5 | 270.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,556.0 | 526.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,765.5 | 569.0 | 4.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,530.5 | 520.0 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,100.5 | 1,252.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,822.5 | 579.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,720.5 | 558.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,338.0 | 1,094.5 | 4.88× faster |
| where | 3 elements | 840.1 | 172.1 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,687.0 | 548.5 | 4.90× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 989.8 | 202.0 | 4.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,944.9 | 396.4 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,444.5 | 498.0 | 4.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,533.6 | 719.1 | 4.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,844.0 | 578.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,554.5 | 519.0 | 4.92× faster |
| unique: return index | 512 elements | 14,656.4 | 2,977.4 | 4.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,504.4 | 1,117.9 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,642.0 | 536.5 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,699.0 | 548.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,177.5 | 239.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,688.0 | 545.5 | 4.93× faster |
| 2D vector addition | existing row, tuple as right operand | 737.6 | 149.6 | 4.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,538.0 | 514.5 | 4.93× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 969.5 | 196.5 | 4.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,722.0 | 551.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,568.5 | 519.5 | 4.94× faster |
| array | 1,024 elements | 30,334.8 | 6,135.1 | 4.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,848.5 | 575.5 | 4.95× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,004.7 | 6,049.7 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,788.0 | 562.0 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,276.5 | 257.0 | 4.97× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,193.0 | 3,660.6 | 4.97× faster |
| Arguments: std correction | 512 × 3, float64 | 29,856.4 | 6,003.5 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,680.5 | 538.5 | 4.98× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,572.0 | 516.0 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,193.0 | 238.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,517.0 | 501.5 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,822.0 | 562.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,193.0 | 237.5 | 5.02× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,763.5 | 550.0 | 5.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,485.5 | 1,091.0 | 5.03× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 755.0 | 150.1 | 5.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,372.8 | 6,037.8 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,192.5 | 237.0 | 5.03× faster |
| outer | 3 elements | 1,743.0 | 346.3 | 5.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,637.3 | 1,118.9 | 5.04× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,488.0 | 493.5 | 5.04× faster |
| Arguments: var correction | 512 × 3, float64 | 28,975.4 | 5,746.2 | 5.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 771.2 | 152.7 | 5.05× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,776.5 | 548.5 | 5.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,728.5 | 538.5 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,926.5 | 577.5 | 5.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,995.6 | 788.3 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,687.0 | 530.0 | 5.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 761.5 | 149.9 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,204.0 | 237.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,502.5 | 491.5 | 5.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,459.7 | 5,785.0 | 5.09× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,112.2 | 5,711.3 | 5.10× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,556.0 | 500.5 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,891.0 | 566.0 | 5.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,907.0 | 568.5 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,182.0 | 1,012.5 | 5.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,553.0 | 498.0 | 5.13× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,743.5 | 535.0 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,411.0 | 1,054.5 | 5.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,457.0 | 478.5 | 5.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,705.0 | 526.5 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,911.5 | 566.5 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,711.5 | 527.5 | 5.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,395.0 | 465.5 | 5.15× faster |
| 2D vector addition | existing row, tuple as left operand | 794.5 | 154.3 | 5.15× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,899.1 | 560.7 | 5.17× faster |
| Array protocol: repr | 1,024 int64 elements | 30,694.8 | 5,928.9 | 5.18× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,674.5 | 516.0 | 5.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 772.1 | 148.9 | 5.19× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,575.6 | 1,845.2 | 5.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,207.5 | 232.5 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,252.5 | 1,011.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,021.5 | 966.5 | 5.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,652.3 | 702.7 | 5.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,685.0 | 516.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,786.0 | 535.5 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,456.0 | 472.0 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,743.5 | 526.5 | 5.21× faster |
| Output reuse: mean | 512 × 3, float64 | 11,446.8 | 2,193.2 | 5.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,915.1 | 1,706.1 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,762.5 | 528.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,778.5 | 531.5 | 5.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,462.0 | 470.5 | 5.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,079.5 | 4,779.5 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,712.0 | 516.0 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,670.0 | 506.5 | 5.27× faster |
| searchsorted | 3 elements | 878.8 | 166.7 | 5.27× faster |
| array split | 1,024 elements | 6,153.9 | 1,166.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,782.5 | 526.5 | 5.28× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,236.0 | 233.5 | 5.29× faster |
| split | 1,024 elements | 6,724.3 | 1,269.3 | 5.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,657.5 | 501.5 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,752.0 | 519.0 | 5.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 768.9 | 145.0 | 5.30× faster |
| 3D vector addition | existing row, tuple as right operand | 792.5 | 149.4 | 5.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,149.5 | 593.5 | 5.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,311.5 | 247.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,702.0 | 508.5 | 5.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,791.5 | 525.0 | 5.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 795.7 | 149.6 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,756.0 | 518.0 | 5.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,652.5 | 498.5 | 5.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 814.7 | 153.0 | 5.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,065.1 | 5,082.7 | 5.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,652.0 | 498.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,860.5 | 537.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,720.0 | 509.5 | 5.34× faster |
| sinh | 1,024 elements | 13,900.2 | 2,600.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,813.0 | 525.5 | 5.35× faster |
| arctan2 | 1,024 elements | 16,718.0 | 3,121.3 | 5.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,398.5 | 1,007.5 | 5.36× faster |
| 3D vector addition | existing row, tuple as left operand | 817.9 | 152.4 | 5.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,622.0 | 1,233.5 | 5.37× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 776.7 | 144.6 | 5.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,855.5 | 531.5 | 5.37× faster |
| Array method: mean | 1,024 elements | 2,376.2 | 442.2 | 5.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,398.5 | 4,525.5 | 5.39× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,768.5 | 513.5 | 5.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 481.5 | 5.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,340.0 | 7,649.5 | 5.40× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,431.8 | 263.7 | 5.43× faster |
| split | 3 elements | 5,929.0 | 1,090.5 | 5.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,748.5 | 505.0 | 5.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,658.5 | 488.0 | 5.45× faster |
| 3D vector subtraction | existing row, tuple as right operand | 806.3 | 148.0 | 5.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,282.5 | 602.5 | 5.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 826.8 | 151.5 | 5.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,798.0 | 512.5 | 5.46× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,633.5 | 479.5 | 5.49× faster |
| array split | 3 elements | 5,351.6 | 974.3 | 5.49× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,479.6 | 451.3 | 5.49× faster |
| meshgrid | two 3-element vectors | 10,292.0 | 1,872.7 | 5.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 824.0 | 149.7 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,875.0 | 522.0 | 5.51× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,709.0 | 491.5 | 5.51× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,771.0 | 502.0 | 5.52× faster |
| argsort | 3 elements, non-monotonic | 1,155.4 | 209.2 | 5.52× faster |
| integer operator.matmul | 3 elements, int64 | 797.2 | 144.0 | 5.54× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,951.4 | 532.2 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,957.4 | 532.2 | 5.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,901.0 | 7,357.0 | 5.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,823.0 | 507.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,746.5 | 490.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,835.5 | 505.5 | 5.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,829.0 | 504.0 | 5.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,705.0 | 477.5 | 5.66× faster |
| zeros like: dtype=bool | 8 elements | 1,134.9 | 199.7 | 5.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,795.0 | 491.5 | 5.69× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,771.0 | 485.5 | 5.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,749.0 | 478.5 | 5.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,844.6 | 494.2 | 5.76× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,771.5 | 481.5 | 5.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,108.5 | 3,634.5 | 5.81× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,275.9 | 729.9 | 5.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,726.0 | 462.5 | 5.89× faster |
| Array method: all | 3 elements | 1,053.5 | 177.6 | 5.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,041.9 | 11,460.2 | 5.94× faster |
| operator.matmul | 3 elements | 773.8 | 130.3 | 5.94× faster |
| argmin | 3 elements | 910.3 | 153.2 | 5.94× faster |
| inner | 3 elements | 723.6 | 121.2 | 5.97× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,765.0 | 1,802.2 | 5.97× faster |
| interp.periodic | 3 elements | 9,131.4 | 1,512.6 | 6.04× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,641.2 | 11,318.1 | 6.06× faster |
| argmax | 3 elements | 909.0 | 149.6 | 6.08× faster |
| Array method: sum | 3 elements | 638.1 | 104.9 | 6.08× faster |
| zeros like: dtype=int | 8 elements | 1,124.9 | 184.4 | 6.10× faster |
| ones like | 3 elements | 1,076.1 | 176.3 | 6.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,680.0 | 439.0 | 6.10× faster |
| Arguments: interp period | 8 elements | 10,181.9 | 1,654.1 | 6.16× faster |
| zeros like: dtype=bool | 512 elements | 1,211.7 | 196.6 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,828.0 | 456.5 | 6.19× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,520.3 | 3,934.6 | 6.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,901.0 | 464.0 | 6.25× faster |
| zeros like: dtype=float | 8 elements | 1,147.7 | 183.3 | 6.26× faster |
| zeros like: dtype=float | 512 elements | 1,357.4 | 216.4 | 6.27× faster |
| tile | 1,024 elements | 2,728.9 | 433.8 | 6.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,103.5 | 3,194.9 | 6.29× faster |
| isclose | 1,024 elements | 17,674.4 | 2,806.3 | 6.30× faster |
| 2D vector cross product | pre-existing rows | 452.9 | 71.8 | 6.31× faster |
| std | 1,024 elements | 11,139.3 | 1,764.7 | 6.31× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,163.1 | 970.9 | 6.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,515.2 | 866.8 | 6.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,683.7 | 1,364.3 | 6.36× faster |
| zeros like: dtype=int | 512 elements | 1,378.4 | 216.3 | 6.37× faster |
| around | 3 elements | 1,109.1 | 173.3 | 6.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,437.1 | 9,596.5 | 6.40× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,410.5 | 2,089.3 | 6.42× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,054.8 | 473.2 | 6.46× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,670.1 | 255.7 | 6.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,699.0 | 409.5 | 6.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,226.9 | 9,556.0 | 6.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,170.8 | 624.2 | 6.68× faster |
| Array method: mean | 3 elements | 2,006.6 | 299.4 | 6.70× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,011.8 | 5,449.5 | 6.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,756.2 | 404.6 | 6.81× faster |
| random.uniform | 3 elements | 1,661.7 | 242.4 | 6.86× faster |
| sum | 1,024 elements | 1,751.7 | 255.2 | 6.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,067.5 | 588.5 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,987.5 | 576.0 | 6.92× faster |
| indices | 2 × 2 | 2,157.6 | 311.2 | 6.93× faster |
| in-place bitwise and | 3 elements | 972.0 | 140.0 | 6.94× faster |
| hstack | 3 elements | 1,323.5 | 190.5 | 6.95× faster |
| in-place left shift | 3 elements | 1,014.0 | 145.5 | 6.97× faster |
| Output reuse: all | 512 × 3, float64 | 8,619.9 | 1,235.2 | 6.98× faster |
| allclose | 1,024 elements | 19,823.8 | 2,835.2 | 6.99× faster |
| ptp | 3 elements | 2,140.6 | 305.0 | 7.02× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,727.7 | 245.9 | 7.03× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,435.8 | 346.1 | 7.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,915.0 | 551.5 | 7.10× faster |
| in-place right shift | 3 elements | 1,017.0 | 143.0 | 7.11× faster |
| in-place bitwise or | 3 elements | 1,003.0 | 141.0 | 7.11× faster |
| cumsum | 3 elements | 1,296.5 | 182.2 | 7.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,494.5 | 346.0 | 7.21× faster |
| ravel multi index | 1,024 elements | 6,099.7 | 838.4 | 7.28× faster |
| in-place bitwise xor | 3 elements | 1,031.5 | 140.5 | 7.34× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,328.4 | 587.5 | 7.37× faster |
| linspace | 1,024 elements | 5,571.7 | 753.9 | 7.39× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,983.7 | 267.8 | 7.41× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,476.7 | 600.2 | 7.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,762.5 | 1,574.5 | 7.47× faster |
| isneginf | 3 elements | 1,248.6 | 167.1 | 7.47× faster |
| round | 3 elements | 986.0 | 131.5 | 7.50× faster |
| zeros like | 1,024 elements | 1,349.7 | 179.7 | 7.51× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,252.5 | 565.6 | 7.52× faster |
| Output reuse: sum | 8 × 3, float64 | 2,025.3 | 266.0 | 7.61× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,338.4 | 175.1 | 7.64× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,655.2 | 212.0 | 7.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,645.0 | 338.5 | 7.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,597.0 | 330.5 | 7.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,187.1 | 2,561.4 | 7.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,482.0 | 313.0 | 7.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,484.0 | 310.0 | 8.01× faster |
| ones | 3 elements | 864.7 | 107.4 | 8.05× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,987.1 | 246.5 | 8.06× faster |
| any | 3 elements | 1,743.2 | 214.2 | 8.14× faster |
| Output reuse: prod | 8 × 3, float64 | 1,957.0 | 240.1 | 8.15× faster |
| diagflat | 32 elements | 4,304.0 | 526.9 | 8.17× faster |
| mean | 1,024 elements | 2,649.3 | 323.3 | 8.19× faster |
| linspace: dtype=int64 | 8 samples | 6,268.0 | 764.8 | 8.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,572.0 | 1,898.5 | 8.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,830.5 | 345.0 | 8.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,639.0 | 199.0 | 8.24× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,997.0 | 3,271.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,570.5 | 311.0 | 8.27× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,560.0 | 309.5 | 8.27× faster |
| Arguments: unique options | 512 elements | 31,996.9 | 3,858.8 | 8.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,264.0 | 393.5 | 8.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,303.5 | 1,842.5 | 8.31× faster |
| Output reuse: amin | 8 × 3, float64 | 2,233.9 | 268.1 | 8.33× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,330.4 | 3,994.8 | 8.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,273.0 | 1,808.0 | 8.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,929.0 | 1,766.0 | 8.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,209.0 | 1,797.5 | 8.46× faster |
| Output reuse: amax | 8 × 3, float64 | 2,244.6 | 263.8 | 8.51× faster |
| nansum | 1,024 elements, finite/NaN | 7,589.5 | 886.0 | 8.57× faster |
| dot | 3 elements | 579.2 | 67.5 | 8.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,084.9 | 592.2 | 8.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,857.5 | 332.5 | 8.59× faster |
| clip | 3 elements | 1,925.4 | 222.1 | 8.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,781.5 | 320.5 | 8.68× faster |
| Output reuse: all | 8 × 3, float64 | 2,113.6 | 243.2 | 8.69× faster |
| Output reuse: amax | 512 × 3, float64 | 19,119.9 | 2,193.5 | 8.72× faster |
| Output reuse: amin | 512 × 3, float64 | 19,145.9 | 2,196.4 | 8.72× faster |
| diagflat | 3 elements | 3,786.0 | 434.1 | 8.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,477.0 | 284.0 | 8.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,376.5 | 3,340.0 | 8.80× faster |
| Output reuse: any | 8 × 3, float64 | 2,100.5 | 236.7 | 8.87× faster |
| 3D vector dot product | pre-existing rows | 602.0 | 67.8 | 8.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,731.0 | 307.0 | 8.90× faster |
| 2D vector dot product | pre-existing rows | 599.9 | 67.4 | 8.90× faster |
| prod | 3 elements | 1,351.5 | 151.7 | 8.91× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 298.0 | 8.95× faster |
| zeros like | 3 elements | 1,055.9 | 117.1 | 9.02× faster |
| unique: return index | 8 elements | 4,971.0 | 549.6 | 9.04× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,866.6 | 978.0 | 9.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,048.4 | 548.9 | 9.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,694.1 | 184.1 | 9.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,165.2 | 560.7 | 9.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,772.0 | 300.0 | 9.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,241.5 | 1,631.0 | 9.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,612.4 | 171.4 | 9.41× faster |
| isposinf | 3 elements | 1,590.8 | 168.7 | 9.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,974.3 | 524.6 | 9.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,264.9 | 2,206.6 | 9.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,358.0 | 2,216.2 | 9.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,829.0 | 293.5 | 9.64× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,729.4 | 179.3 | 9.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,086.3 | 2,282.8 | 9.68× faster |
| 3D vector squared length | pre-existing rows | 629.6 | 64.9 | 9.70× faster |
| 2D vector squared length | pre-existing rows | 634.6 | 64.7 | 9.81× faster |
| Output reuse: prod | 512 × 3, float64 | 8,832.9 | 899.3 | 9.82× faster |
| linalg.det | 3 × 3 | 2,559.0 | 260.4 | 9.83× faster |
| determinant | 3 × 3 | 2,591.5 | 263.4 | 9.84× faster |
| any | 1,024 elements | 2,151.5 | 216.5 | 9.94× faster |
| linspace: dtype=float64 | 8 samples | 5,216.1 | 520.2 | 10.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,153.7 | 1,994.1 | 10.11× faster |
| cumprod | 3 elements | 1,412.4 | 138.8 | 10.18× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,228.9 | 906.4 | 10.18× faster |
| squared length | 3 elements | 658.9 | 64.4 | 10.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,013.0 | 196.7 | 10.23× faster |
| linspace: dtype=bool | 8 samples | 5,785.5 | 547.3 | 10.57× faster |
| linspace: endpoint=False | 8 samples | 4,205.4 | 383.6 | 10.96× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,014.0 | 179.4 | 11.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,138.0 | 190.1 | 11.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,136.7 | 270.1 | 11.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,130.5 | 268.5 | 11.66× faster |
| tile | 3 elements | 2,247.5 | 192.4 | 11.68× faster |
| linspace: retstep=True | 8 samples | 4,870.7 | 410.4 | 11.87× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,171.4 | 345.9 | 12.06× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,162.5 | 344.3 | 12.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,750.0 | 2,459.0 | 12.10× faster |
| mean | 3 elements | 2,227.2 | 183.5 | 12.14× faster |
| roll | 1,024 elements | 6,136.7 | 496.2 | 12.37× faster |
| nansum | 3 elements, finite/NaN | 3,656.9 | 295.6 | 12.37× faster |
| amin | 3 elements | 1,411.1 | 112.6 | 12.53× faster |
| sum | 3 elements | 1,456.3 | 115.8 | 12.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,038.5 | 1,034.5 | 12.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,338.0 | 2,167.5 | 12.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,939.0 | 1,023.5 | 12.64× faster |
| amax | 3 elements | 1,393.3 | 109.9 | 12.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,234.9 | 254.1 | 12.73× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,654.9 | 4,683.1 | 12.95× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,695.8 | 4,676.1 | 12.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,150.9 | 1,298.3 | 13.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,643.6 | 20,677.0 | 13.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,067.5 | 976.5 | 13.38× faster |
| argwhere | 3 elements | 1,968.8 | 145.9 | 13.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,448.4 | 4,623.8 | 13.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,262.2 | 4,733.1 | 13.58× faster |
| unique: axis=0, return counts | 512 × 2 | 196,631.0 | 14,393.3 | 13.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,925.0 | 944.0 | 13.69× faster |
| Output reuse: any | 512 × 3, float64 | 7,818.5 | 570.6 | 13.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,398.6 | 4,691.3 | 13.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,004.1 | 218.6 | 13.74× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,607.4 | 4,687.9 | 13.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,167.5 | 1,023.0 | 13.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,493.4 | 4,640.6 | 13.90× faster |
| 3D vector length (norm) | pre-existing rows | 1,131.5 | 80.0 | 14.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,134.0 | 997.5 | 14.17× faster |
| 2D vector length (norm) | pre-existing rows | 1,141.3 | 79.1 | 14.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,798.5 | 955.0 | 14.45× faster |
| linalg.norm | 3 elements | 1,137.7 | 78.4 | 14.51× faster |
| unique: axis=0, return index | 512 × 2 | 206,671.7 | 14,230.0 | 14.52× faster |
| all | 3 elements | 1,833.0 | 126.1 | 14.54× faster |
| unravel index | 1,024 elements | 15,381.3 | 1,057.3 | 14.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,197.0 | 353.5 | 14.70× faster |
| roll | 3 elements | 5,448.5 | 370.2 | 14.72× faster |
| 2D vector distance | pre-existing rows | 1,754.5 | 119.0 | 14.74× faster |
| 3D vector distance | pre-existing rows | 1,800.1 | 120.2 | 14.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,937.5 | 928.5 | 15.01× faster |
| distance | 3 elements | 1,816.6 | 120.2 | 15.11× faster |
| Output reuse: mean | 8 × 3, float64 | 4,064.6 | 267.1 | 15.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,904.5 | 321.5 | 15.26× faster |
| random.randint | 3 elements | 4,475.1 | 289.6 | 15.45× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,589.5 | 14,717.1 | 15.80× faster |
| 3D vector squared distance | pre-existing rows | 1,179.7 | 74.6 | 15.81× faster |
| 2D vector squared distance | pre-existing rows | 1,170.6 | 72.8 | 16.08× faster |
| squared distance | 3 elements | 1,204.1 | 74.8 | 16.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,119.0 | 744.0 | 16.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,035.2 | 4,597.9 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,274.5 | 745.0 | 16.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,751.7 | 165.1 | 16.67× faster |
| normalize | 3 elements | 2,019.6 | 118.8 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,027.5 | 693.5 | 17.34× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,418.8 | 3,598.2 | 17.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,523.5 | 721.0 | 17.37× faster |
| linspace | 3 elements | 4,408.9 | 250.6 | 17.59× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,893.0 | 3,553.8 | 17.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,423.9 | 3,523.3 | 17.72× faster |
| 2D vector normalization | pre-existing rows | 2,120.6 | 118.7 | 17.87× faster |
| nanmax | 3 elements, finite/NaN | 2,483.0 | 138.6 | 17.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,866.1 | 3,487.7 | 18.03× faster |
| 3D vector normalization | pre-existing rows | 2,143.8 | 118.9 | 18.03× faster |
| Output reuse: var | 8 × 3, float64 | 10,086.4 | 558.1 | 18.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,366.6 | 185.0 | 18.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,226.5 | 726.0 | 18.22× faster |
| nanmin | 3 elements, finite/NaN | 2,552.3 | 138.4 | 18.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,262.5 | 713.5 | 18.59× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,798.4 | 845.3 | 18.69× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,064.5 | 266.6 | 19.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,329.5 | 693.5 | 19.22× faster |
| unique: return counts | 8 elements | 9,322.0 | 484.0 | 19.26× faster |
| Output reuse: std | 8 × 3, float64 | 10,678.9 | 553.2 | 19.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,477.5 | 690.5 | 19.52× faster |
| Arguments: unique equal nan | 8 elements | 9,048.7 | 450.0 | 20.11× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,728.5 | 2,950.9 | 20.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,313.0 | 532.0 | 21.27× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,676.3 | 477.4 | 22.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,383.0 | 493.5 | 23.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,798.0 | 509.0 | 23.18× faster |
| Array protocol: contains | 3 int64 elements | 1,603.4 | 67.9 | 23.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,780.5 | 493.5 | 23.87× faster |
| Arguments: var correction | 8 × 3, float64 | 10,372.7 | 432.5 | 23.98× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,215.0 | 790.4 | 24.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,122.6 | 455.1 | 24.44× faster |
| Arguments: unique options | 8 elements | 18,930.4 | 751.0 | 25.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,327.6 | 409.7 | 25.21× faster |
| Arguments: std correction | 8 × 3, float64 | 10,844.1 | 420.0 | 25.82× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,930.0 | 415.4 | 26.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,106.0 | 485.0 | 27.02× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,224.5 | 488.0 | 27.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,053.8 | 2,133.3 | 27.21× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,170.1 | 2,113.9 | 27.52× faster |
| isclose | 3 elements | 14,035.2 | 501.2 | 28.00× faster |
| unique | 3 elements | 7,531.0 | 267.6 | 28.14× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,000.5 | 518.0 | 28.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,870.0 | 500.5 | 29.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,801.1 | 1,992.2 | 30.02× faster |
| std | 3 elements | 9,454.3 | 277.0 | 34.13× faster |
| allclose | 3 elements | 15,799.7 | 349.6 | 45.19× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,717.8 | 876.4 | 49.88× faster |
| unique: axis=0, return index | 8 × 2 | 33,599.5 | 655.5 | 51.26× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,049.4 | 887.7 | 59.76× faster |
| unique: axis=0, return counts | 8 × 2 | 40,818.4 | 673.2 | 60.63× faster |
| 3D vector cross product | pre-existing rows | 15,613.8 | 128.0 | 121.98× faster |
| cross | 3 elements | 15,737.6 | 127.7 | 123.24× faster |
| Array protocol: repr | 3 int64 elements | 19,926.5 | 100.2 | 198.87× faster |
| coplanar | 4 points | 20,724.6 | 67.8 | 305.67× faster |
| coplanar | 1,024 points | 1,206,250.7 | 2,325.8 | 518.64× faster |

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
