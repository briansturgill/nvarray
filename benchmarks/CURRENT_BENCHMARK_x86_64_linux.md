# nvarray full benchmark (x86_64, linux)

**2026-12-15 20:31 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1941/1997**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,342.0 | 57,757.5 | 2.19× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 219.3 | 473.1 | 2.16× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,162.3 | 12,314.8 | 2.00× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,813.5 | 3,342.0 | 1.84× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,812.4 | 12,400.3 | 1.59× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 883.6 | 1,353.0 | 1.53× slower |
| right shift **NumPy wins** | 1,024 elements | 808.5 | 1,166.9 | 1.44× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 820.5 | 1,158.5 | 1.41× slower |
| vecdot **NumPy wins** | 1,024 elements | 779.7 | 1,064.0 | 1.36× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 875.1 | 1,175.6 | 1.34× slower |
| subtract **NumPy wins** | 1,024 elements | 771.9 | 1,019.6 | 1.32× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,159.0 | 2,775.5 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,617.0 | 22,575.5 | 1.21× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,220.5 | 7,532.5 | 1.21× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,293.5 | 7,606.0 | 1.21× slower |
| isfinite **NumPy wins** | 1,024 elements | 604.9 | 728.9 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,653.5 | 21,970.0 | 1.18× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,521.4 | 1,786.6 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,219.5 | 19,573.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,208.0 | 19,550.0 | 1.14× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,934.2 | 69,899.6 | 1.11× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 865.3 | 959.9 | 1.11× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,461.7 | 1,618.6 | 1.11× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,464.3 | 1,618.9 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,130.0 | 18,912.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,156.5 | 18,899.5 | 1.10× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 873.1 | 958.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,278.0 | 28,724.5 | 1.09× slower |
| left shift **NumPy wins** | 1,024 elements | 737.8 | 801.2 | 1.09× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,735.1 | 14,915.3 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,844.5 | 21,527.5 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,043.0 | 29,299.5 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,977.0 | 21,630.0 | 1.08× slower |
| unique **NumPy wins** | 1,024 elements | 10,611.1 | 11,386.9 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,168.5 | 69,927.6 | 1.07× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 625.9 | 664.2 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,976.5 | 19,062.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.0 | 86.8 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.0 | 86.7 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,030.0 | 19,035.0 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,202.1 | 12,859.6 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,516.0 | 28,957.5 | 1.05× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 531.6 | 559.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 87.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 83.0 | 86.9 | 1.05× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,217.7 | 2,302.9 | 1.04× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,781.5 | 18,409.0 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,007.0 | 15,499.9 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 536.1 | 549.6 | 1.03× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 649.5 | 665.1 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,113.5 | 1,131.9 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,421.0 | 18,720.0 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,137.4 | 69,953.2 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,431.0 | 18,582.0 | 1.01× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,381.3 | 69,784.0 | 1.01× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 657.1 | 658.6 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.0 | 46.8 | 1.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 699.4 | 695.4 | 1.01× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,575.5 | 2,558.9 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.1 | 46.7 | 1.01× faster |
| Output reuse: isnan | 512 × 3, float64 | 659.6 | 646.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,665.4 | 22,181.9 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,125.3 | 24,552.3 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,212.0 | 27,539.5 | 1.02× faster |
| power | 1,024 elements | 16,804.7 | 16,394.5 | 1.03× faster |
| pow | 1,024 elements | 16,814.3 | 16,394.7 | 1.03× faster |
| multiply | 1,024 elements | 709.7 | 691.0 | 1.03× faster |
| integer absolute | 1,024 elements, int64 | 646.1 | 626.8 | 1.03× faster |
| operator.left shift | 1,024 elements | 818.8 | 794.1 | 1.03× faster |
| fmin.different | 1,024 elements | 696.2 | 673.8 | 1.03× faster |
| integer operator.not equal | 1,024 elements, int64 | 683.2 | 657.2 | 1.04× faster |
| Output reuse: arctan | 8 × 3, float64 | 547.1 | 525.7 | 1.04× faster |
| integer greater equal | 1,024 elements, int64 | 704.4 | 676.7 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,046.0 | 8,636.0 | 1.05× faster |
| integer less | 1,024 elements, int64 | 697.4 | 664.6 | 1.05× faster |
| integer greater | 1,024 elements, int64 | 697.8 | 664.9 | 1.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 563.2 | 534.0 | 1.05× faster |
| Array method: astype | 1,024 elements | 802.4 | 760.7 | 1.05× faster |
| integer less equal | 1,024 elements, int64 | 703.2 | 666.6 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,135.4 | 67,391.6 | 1.06× faster |
| integer abs | 1,024 elements, int64 | 662.4 | 626.8 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,238.5 | 59,833.5 | 1.06× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,076.0 | 1,017.3 | 1.06× faster |
| minimum | 1,024 elements | 762.6 | 720.6 | 1.06× faster |
| fmin | 1,024 elements | 755.3 | 711.8 | 1.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,056.8 | 3,795.1 | 1.07× faster |
| floor divide | 1,024 elements | 9,029.3 | 8,417.5 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,399.5 | 8,727.0 | 1.08× faster |
| in-place mod | 1,024 elements | 9,163.5 | 8,490.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,679.5 | 20,053.0 | 1.08× faster |
| Output reuse: arcsin | 8 × 3, float64 | 572.6 | 528.4 | 1.08× faster |
| Array method: tolist | 1,024 elements | 14,145.4 | 12,951.5 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 596.0 | 544.4 | 1.09× faster |
| remainder | 1,024 elements | 8,107.2 | 7,398.6 | 1.10× faster |
| trunc | 1,024 elements | 640.7 | 584.6 | 1.10× faster |
| Output reuse: expm1 | 8 × 3, float64 | 582.1 | 528.4 | 1.10× faster |
| integer operator.less | 1,024 elements, int64 | 725.8 | 658.8 | 1.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,599.0 | 3,260.0 | 1.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 730.9 | 660.4 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.0 | 126.4 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 798.6 | 720.7 | 1.11× faster |
| integer operator.greater | 1,024 elements, int64 | 729.5 | 658.1 | 1.11× faster |
| ceil | 3 elements | 395.7 | 355.5 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,524.8 | 7,652.2 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,523.7 | 7,649.1 | 1.11× faster |
| Output reuse: greater equal | 512 × 3, float64 | 871.2 | 781.4 | 1.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 734.7 | 658.2 | 1.12× faster |
| Output reuse: signbit | 512 × 3, float64 | 626.3 | 559.4 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,788.2 | 2,488.4 | 1.12× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,570.0 | 7,635.7 | 1.12× faster |
| bincount | 1,024 elements | 1,280.3 | 1,130.2 | 1.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,272.2 | 1,121.2 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 294.7 | 259.3 | 1.14× faster |
| fmax | 1,024 elements | 720.0 | 632.0 | 1.14× faster |
| isinf | 1,024 elements | 596.8 | 520.8 | 1.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 888.4 | 771.4 | 1.15× faster |
| Array method: transpose | 3 elements | 234.9 | 203.7 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.1 | 121.1 | 1.16× faster |
| Array method: transpose | 1,024 elements | 235.8 | 203.1 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.5 | 120.4 | 1.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 724.4 | 620.7 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.9 | 149.8 | 1.17× faster |
| isnan | 1,024 elements | 574.5 | 488.4 | 1.18× faster |
| mod | 1,024 elements | 8,486.1 | 7,189.0 | 1.18× faster |
| around.decimals | 1,024 elements | 3,693.9 | 3,122.9 | 1.18× faster |
| Output reuse: log10 | 8 × 3, float64 | 628.9 | 531.1 | 1.18× faster |
| round.decimals | 1,024 elements | 3,713.1 | 3,132.8 | 1.19× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 936.5 | 788.5 | 1.19× faster |
| logical and | 1,024 elements | 1,651.8 | 1,389.9 | 1.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,378.6 | 1,159.9 | 1.19× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 930.0 | 782.0 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 144.5 | 121.3 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 144.5 | 120.9 | 1.20× faster |
| Arguments: bincount weights | 512 elements | 1,042.3 | 871.5 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,614.2 | 1,347.0 | 1.20× faster |
| divmod | 1,024 elements | 10,262.7 | 8,553.0 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 428.4 | 356.4 | 1.20× faster |
| trunc | 3 elements | 378.8 | 314.4 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,464.0 | 3,699.5 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,111.1 | 8,368.5 | 1.21× faster |
| Array method: tolist | 3 elements | 140.9 | 116.2 | 1.21× faster |
| in-place power | 1,024 elements | 939.5 | 774.0 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.0 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,208.3 | 8,393.0 | 1.22× faster |
| bitwise not | 1,024 elements | 618.0 | 506.2 | 1.22× faster |
| power | 3 elements | 458.3 | 375.2 | 1.22× faster |
| pow | 3 elements | 458.7 | 374.3 | 1.23× faster |
| normalize | 1,024 elements | 2,968.4 | 2,417.2 | 1.23× faster |
| square | 3 elements | 373.3 | 303.8 | 1.23× faster |
| linalg.norm | 1,024 elements | 1,317.5 | 1,068.3 | 1.23× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,258.5 | 2,628.0 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 809.7 | 650.6 | 1.24× faster |
| signbit | 1,024 elements | 534.6 | 427.3 | 1.25× faster |
| logical xor | 1,024 elements | 1,640.5 | 1,308.7 | 1.25× faster |
| invert | 1,024 elements | 635.2 | 506.2 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,730.0 | 2,960.0 | 1.26× faster |
| greater equal | 1,024 elements | 583.0 | 460.6 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,113.5 | 7,162.5 | 1.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,323.1 | 1,823.5 | 1.27× faster |
| bitwise invert | 1,024 elements | 647.9 | 508.4 | 1.27× faster |
| remainder | 3 elements | 435.4 | 341.6 | 1.27× faster |
| mod | 3 elements | 431.4 | 338.3 | 1.28× faster |
| less equal | 1,024 elements | 577.2 | 452.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,320.0 | 45,648.8 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,585.6 | 51,315.2 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,598.9 | 9,833.4 | 1.28× faster |
| maximum | 1,024 elements | 742.5 | 575.3 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,227.8 | 2,495.9 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,308.5 | 7,175.0 | 1.30× faster |
| count nonzero | 1,024 elements | 786.3 | 605.8 | 1.30× faster |
| square | 1,024 elements | 629.1 | 483.5 | 1.30× faster |
| equal | 1,024 elements | 593.9 | 455.6 | 1.30× faster |
| not equal | 1,024 elements | 584.9 | 447.8 | 1.31× faster |
| Output reuse: square | 512 × 3, float64 | 775.6 | 593.8 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,155.5 | 3,168.5 | 1.31× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,422.5 | 1,846.9 | 1.31× faster |
| Output reuse: rint | 512 × 3, float64 | 763.3 | 579.6 | 1.32× faster |
| integer operator.invert | 1,024 elements, int64 | 680.4 | 514.8 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,162.5 | 3,141.5 | 1.33× faster |
| integer minimum | 1,024 elements, int64 | 704.8 | 530.6 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,148.5 | 3,120.0 | 1.33× faster |
| random.randint | 1,024 elements | 11,412.8 | 8,571.6 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,139.0 | 9,867.9 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 15,701.5 | 11,772.0 | 1.33× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,393.5 | 1,791.7 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 783.6 | 586.1 | 1.34× faster |
| rint | 1,024 elements | 615.1 | 459.9 | 1.34× faster |
| less | 1,024 elements | 603.2 | 450.5 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 787.1 | 587.4 | 1.34× faster |
| Array method: reshape | 1,024 elements | 209.2 | 156.1 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,733.0 | 16,936.0 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 416.0 | 309.1 | 1.35× faster |
| integer maximum | 1,024 elements, int64 | 704.3 | 522.3 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,972.5 | 2,941.5 | 1.35× faster |
| Output reuse: round | 512 × 3, float64 | 1,412.1 | 1,043.5 | 1.35× faster |
| greater | 1,024 elements | 612.5 | 452.6 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,054.0 | 2,995.5 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 421.1 | 310.6 | 1.36× faster |
| integer subtract | 1,024 elements, int64 | 726.2 | 534.1 | 1.36× faster |
| bitwise and | 1,024 elements | 734.8 | 539.8 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,130.5 | 9,628.6 | 1.36× faster |
| divide | 1,024 elements | 988.1 | 723.9 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,274.5 | 3,131.5 | 1.37× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,421.0 | 1,039.8 | 1.37× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,131.0 | 13,218.9 | 1.37× faster |
| squeeze | 1 × 3 | 279.0 | 203.4 | 1.37× faster |
| Output reuse: sign | 512 × 3, float64 | 1,740.4 | 1,268.8 | 1.37× faster |
| true divide | 1,024 elements | 993.9 | 723.9 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.6 | 115.8 | 1.38× faster |
| add | 1,024 elements | 790.0 | 571.6 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,831.0 | 16,493.0 | 1.38× faster |
| floor divide | 3 elements | 440.1 | 317.5 | 1.39× faster |
| Arguments: astype copy | 512 × 3, float64 | 164.1 | 118.2 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,766.0 | 1,270.5 | 1.39× faster |
| Output reuse: negative | 512 × 3, float64 | 760.8 | 547.2 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,579.0 | 16,952.5 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 731.8 | 526.0 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 713.4 | 508.8 | 1.40× faster |
| hypot | 1,024 elements | 9,191.2 | 6,554.4 | 1.40× faster |
| Array method: prod | 1,024 elements | 1,684.8 | 1,198.4 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,514.9 | 1,075.9 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,177.5 | 2,963.5 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,137.5 | 16,387.0 | 1.41× faster |
| random.seed | seed value | 1,378.0 | 975.6 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 967.5 | 680.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,264.5 | 6,508.5 | 1.42× faster |
| sqrt | 1,024 elements | 1,218.5 | 855.3 | 1.42× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 762.0 | 534.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,309.0 | 5,821.8 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,077.0 | 6,334.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,276.5 | 2,980.5 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,283.0 | 2,279.5 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 551.3 | 382.1 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,682.5 | 1,165.5 | 1.44× faster |
| operator.floordiv | 1,024 elements | 8,393.3 | 5,802.8 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,615.0 | 2,495.5 | 1.45× faster |
| frombuffer.writable | 1,024 elements | 238.2 | 164.4 | 1.45× faster |
| Array method: ravel | 1,024 elements | 139.6 | 96.2 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,030.0 | 709.5 | 1.45× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 994.5 | 685.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,324.0 | 2,289.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.1 | 90.9 | 1.45× faster |
| float64 | scalar 3 | 131.6 | 90.5 | 1.45× faster |
| Array method: ravel | 3 elements | 140.1 | 96.3 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,196.1 | 817.7 | 1.46× faster |
| interp | 1,024 elements | 7,328.7 | 4,999.2 | 1.47× faster |
| fromiter | 1,024 elements | 19,710.2 | 13,397.0 | 1.47× faster |
| sign | 1,024 elements | 1,261.5 | 855.7 | 1.47× faster |
| frombuffer.writable | 3 elements | 242.8 | 164.0 | 1.48× faster |
| Output reuse: tan | 8 × 3, float64 | 576.1 | 387.5 | 1.49× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,274.1 | 853.6 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,119.6 | 750.0 | 1.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,504.5 | 6,361.5 | 1.49× faster |
| iterable | 3 elements | 125.6 | 84.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,545.2 | 1,030.6 | 1.50× faster |
| iterable | 1,024 elements | 126.1 | 84.1 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 581.4 | 387.4 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,385.5 | 2,922.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 243.8 | 162.3 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,390.8 | 6,913.5 | 1.50× faster |
| atleast 1d | 3 elements | 244.1 | 162.4 | 1.50× faster |
| Output reuse: invert | 512 × 3, int64 | 671.3 | 446.2 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,254.5 | 2,824.5 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,068.5 | 708.5 | 1.51× faster |
| Output reuse: sin | 8 × 3, float64 | 575.1 | 381.1 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,251.0 | 2,802.0 | 1.52× faster |
| Array method: reshape | 3 elements | 208.3 | 137.0 | 1.52× faster |
| frombuffer | 1,024 elements | 250.0 | 164.4 | 1.52× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,059.9 | 1,351.8 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,783.0 | 3,131.0 | 1.53× faster |
| frombuffer | 3 elements | 249.4 | 163.1 | 1.53× faster |
| integer operator.subtract | 1,024 elements, int64 | 802.0 | 523.5 | 1.53× faster |
| concatenate | 1,024 elements | 1,017.5 | 662.9 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 1,079.0 | 700.9 | 1.54× faster |
| Output reuse: floor divide | 8 × 3, float64 | 908.2 | 589.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,776.0 | 3,100.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,429.0 | 2,873.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,832.5 | 14,137.5 | 1.54× faster |
| sqrt out | 512 elements | 813.3 | 526.6 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,939.0 | 3,196.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,924.0 | 3,183.5 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,641.5 | 14,631.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,843.5 | 3,123.0 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 826.3 | 532.6 | 1.55× faster |
| zeros | 1,024 elements | 284.9 | 183.6 | 1.55× faster |
| diagonal | 32 × 32 | 610.1 | 392.1 | 1.56× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,169.0 | 751.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,898.5 | 3,146.5 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 479.5 | 307.6 | 1.56× faster |
| concatenate | 3 elements | 578.5 | 370.8 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,017.5 | 14,746.5 | 1.56× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,343.5 | 860.5 | 1.56× faster |
| integer true divide | 1,024 elements, int64 | 2,430.3 | 1,555.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,715.5 | 1,097.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.5 | 6,196.0 | 1.57× faster |
| Output reuse: power | 8 × 3, float64 | 1,095.8 | 698.6 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 846.4 | 538.6 | 1.57× faster |
| cos | 3 elements | 577.3 | 367.1 | 1.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,696.4 | 2,349.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,468.5 | 929.5 | 1.58× faster |
| flip | 1,024 elements | 411.1 | 260.0 | 1.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,290.9 | 816.0 | 1.58× faster |
| flip | 3 elements | 410.8 | 258.7 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,993.0 | 2,513.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,682.5 | 14,266.5 | 1.59× faster |
| integer divide | 1,024 elements, int64 | 2,473.6 | 1,553.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,125.0 | 2,590.5 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,562.0 | 2,231.0 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,966.8 | 16,888.9 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,540.5 | 964.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,017.5 | 2,509.0 | 1.60× faster |
| in-place floor divide | 1,024 elements | 2,095.0 | 1,308.0 | 1.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,438.1 | 3,394.5 | 1.60× faster |
| floor | 1,024 elements | 685.4 | 427.7 | 1.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,029.2 | 16,802.4 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,029.5 | 11,799.5 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,787.5 | 1,108.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,463.0 | 11,424.0 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 790.6 | 489.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,896.0 | 1,171.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,124.0 | 2,545.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,339.0 | 11,920.5 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,669.8 | 17,053.9 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,041.5 | 11,715.5 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,094.6 | 673.2 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,739.0 | 1,068.0 | 1.63× faster |
| indices | 32 × 32 | 3,073.1 | 1,886.5 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,549.0 | 948.0 | 1.63× faster |
| nvarray | 3 elements | 169.6 | 103.5 | 1.64× faster |
| var | 1,024 elements | 9,936.0 | 6,062.8 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,972.0 | 12,183.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,818.5 | 2,938.5 | 1.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,105.3 | 672.2 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,554.0 | 12,476.0 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,779.5 | 1,079.5 | 1.65× faster |
| Output reuse: log | 512 × 3, float64 | 8,834.7 | 5,346.5 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,303.6 | 1,998.4 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 425.4 | 257.3 | 1.65× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,648.5 | 997.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 715.2 | 432.2 | 1.65× faster |
| log | 1,024 elements | 6,072.3 | 3,667.8 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,619.5 | 977.0 | 1.66× faster |
| zeros | 3 elements | 169.5 | 101.9 | 1.66× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,568.0 | 1,541.5 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.5 | 2,520.0 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 876.8 | 525.5 | 1.67× faster |
| take | 1,024 elements | 2,214.9 | 1,326.0 | 1.67× faster |
| ndim | 3 elements | 179.5 | 107.4 | 1.67× faster |
| fromiter | 3 elements | 527.1 | 315.0 | 1.67× faster |
| empty | 3 elements | 167.6 | 100.0 | 1.68× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 440.0 | 262.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,510.0 | 12,202.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,769.0 | 2,834.0 | 1.68× faster |
| ndim | 1,024 elements | 179.3 | 106.5 | 1.68× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,654.5 | 982.0 | 1.68× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,801.0 | 2,255.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,582.0 | 938.5 | 1.69× faster |
| abs | 1,024 elements | 644.4 | 381.1 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,243.5 | 10,164.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,051.5 | 11,803.0 | 1.70× faster |
| diagonal | 1 × 3 | 609.2 | 357.2 | 1.71× faster |
| Arguments: take clip | 512 × 3, float64 | 2,485.6 | 1,456.9 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,988.5 | 2,923.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,753.0 | 2,785.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,587.5 | 929.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,626.0 | 949.5 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 786.0 | 1.72× faster |
| copysign | 3 elements | 398.2 | 231.7 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 920.0 | 534.2 | 1.72× faster |
| interp.periodic | 1,024 elements | 38,155.3 | 22,134.9 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,629.0 | 944.0 | 1.73× faster |
| logical or | 1,024 elements | 1,641.4 | 950.4 | 1.73× faster |
| where(condition): 1d | 8 elements | 376.6 | 217.4 | 1.73× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,316.9 | 3,068.6 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,338.0 | 772.0 | 1.73× faster |
| empty | 1,024 elements | 197.8 | 114.1 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,304.0 | 13,402.0 | 1.74× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,900.5 | 2,808.1 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 423.0 | 242.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,339.0 | 763.5 | 1.75× faster |
| size | 3 elements | 218.3 | 124.3 | 1.76× faster |
| Array method: min | 1,024 elements | 715.1 | 406.3 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,675.1 | 4,928.4 | 1.76× faster |
| size | 1,024 elements | 218.3 | 124.0 | 1.76× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,047.1 | 2,298.3 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 428.5 | 243.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,957.0 | 13,018.5 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,668.5 | 946.0 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 2,609.3 | 1,479.3 | 1.76× faster |
| Array method: max | 1,024 elements | 713.9 | 404.7 | 1.76× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.0 | 806.5 | 1.77× faster |
| exp | 1,024 elements | 6,017.8 | 3,405.6 | 1.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,884.9 | 2,196.1 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,033.0 | 1,712.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,664.0 | 2,066.5 | 1.77× faster |
| absolute | 1,024 elements | 673.0 | 379.0 | 1.78× faster |
| empty like | 3 elements | 279.7 | 157.3 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 722.0 | 405.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,238.0 | 13,033.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,020.0 | 2,247.5 | 1.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,287.0 | 719.5 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,011.0 | 2,238.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,734.5 | 967.0 | 1.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 951.8 | 530.3 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,682.0 | 937.0 | 1.80× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,079.6 | 600.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,020.5 | 13,359.0 | 1.80× faster |
| fmax | 3 elements | 428.2 | 238.1 | 1.80× faster |
| integer add | 1,024 elements, int64 | 743.7 | 412.2 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,971.0 | 9,405.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,439.5 | 797.5 | 1.81× faster |
| fmin | 3 elements | 427.5 | 236.6 | 1.81× faster |
| ceil | 1,024 elements | 777.6 | 430.1 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,751.5 | 2,068.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,108.5 | 2,815.5 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,363.5 | 750.5 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.0 | 764.5 | 1.82× faster |
| fabs | 3 elements | 361.3 | 198.4 | 1.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,591.0 | 873.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,832.0 | 2,100.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.0 | 738.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,344.5 | 14,429.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,480.0 | 810.5 | 1.83× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,085.0 | 594.1 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,344.0 | 2,924.5 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,232.0 | 2,314.0 | 1.83× faster |
| array | 3 elements | 339.8 | 185.6 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,423.5 | 777.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,761.5 | 961.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,904.0 | 1,038.0 | 1.83× faster |
| bincount | 3 elements | 351.0 | 191.3 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 458.8 | 249.9 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,775.5 | 14,559.5 | 1.84× faster |
| arcsinh | 3 elements | 403.4 | 219.3 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,880.5 | 4,822.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,755.5 | 13,962.0 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 427.9 | 231.8 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,837.5 | 2,077.5 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 463.0 | 250.0 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,363.0 | 735.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,214.0 | 4,968.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,193.0 | 14,112.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,248.5 | 2,288.5 | 1.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,167.3 | 628.6 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,258.5 | 2,289.5 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.5 | 739.0 | 1.86× faster |
| sinh | 3 elements | 397.4 | 213.4 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,386.0 | 2,888.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,337.0 | 2,858.0 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 2,827.8 | 1,514.2 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,383.5 | 1,809.0 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,395.0 | 745.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 465.0 | 248.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,650.0 | 3,017.5 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,230.0 | 2,257.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 454.8 | 242.4 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,019.0 | 543.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,760.5 | 4,666.5 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,080.0 | 1,640.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,102.0 | 2,717.0 | 1.88× faster |
| atleast 2d | 1,024 elements | 472.4 | 251.4 | 1.88× faster |
| Output reuse: stack | 512 × 3, float64 | 7,491.1 | 3,986.2 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,588.5 | 844.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,625.5 | 2,984.5 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,942.5 | 1,029.5 | 1.89× faster |
| var | 3 elements | 8,673.0 | 4,591.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,003.5 | 3,705.5 | 1.89× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 447.0 | 236.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,347.5 | 10,230.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,409.5 | 10,262.5 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,018.0 | 10,570.5 | 1.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,717.5 | 13,039.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,951.0 | 2,611.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,206.0 | 2,743.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,223.0 | 2,751.5 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,382.5 | 728.0 | 1.90× faster |
| Array method: flatten | 3 elements | 248.1 | 130.6 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,863.5 | 12,554.0 | 1.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,523.5 | 9,213.5 | 1.90× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,385.8 | 1,254.4 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 460.5 | 242.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,791.0 | 2,517.5 | 1.90× faster |
| atleast 2d | 3 elements | 477.9 | 251.1 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,497.5 | 785.5 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,469.5 | 770.5 | 1.91× faster |
| Arguments: take clip | 8 × 3, float64 | 1,297.7 | 680.2 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,335.5 | 2,270.5 | 1.91× faster |
| integer operator.add | 1,024 elements, int64 | 814.4 | 426.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.0 | 750.0 | 1.91× faster |
| Array method: copy | 3 elements | 243.1 | 126.9 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,393.0 | 1,766.5 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 626.2 | 326.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,566.5 | 2,896.5 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 284.7 | 147.9 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,116.5 | 3,173.5 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,997.0 | 1,553.0 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,553.0 | 804.5 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,290.0 | 1,186.0 | 1.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,898.5 | 12,887.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,119.0 | 2,130.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,899.5 | 2,532.0 | 1.94× faster |
| rint | 3 elements | 359.0 | 185.5 | 1.94× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,475.8 | 762.5 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,412.0 | 729.5 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,269.5 | 655.5 | 1.94× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,299.0 | 1,186.0 | 1.94× faster |
| column stack | 1,024 elements | 2,566.7 | 1,323.9 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,166.0 | 3,177.5 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,130.0 | 2,127.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,026.5 | 2,587.5 | 1.94× faster |
| fmin.different | 3 elements | 388.7 | 199.9 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,966.0 | 2,038.5 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,480.4 | 760.7 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,403.5 | 10,481.5 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,224.5 | 2,682.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,932.0 | 2,531.5 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 530.9 | 272.4 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.5 | 744.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,154.0 | 3,668.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,689.5 | 2,916.5 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,054.4 | 538.5 | 1.96× faster |
| add | 3 elements | 414.0 | 211.2 | 1.96× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,064.0 | 541.0 | 1.97× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,396.2 | 1,724.7 | 1.97× faster |
| squared distance | 1,024 elements | 1,741.1 | 883.5 | 1.97× faster |
| nvarray | 1,024 elements | 326.6 | 165.7 | 1.97× faster |
| expm1 | 3 elements | 375.7 | 190.3 | 1.97× faster |
| log10 | 3 elements | 382.7 | 193.8 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,302.4 | 659.4 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,459.5 | 738.5 | 1.98× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,379.0 | 1,709.0 | 1.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,780.0 | 2,918.5 | 1.98× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,246.3 | 628.4 | 1.98× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,654.0 | 2,343.5 | 1.99× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.5 | 554.0 | 1.99× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,677.0 | 2,352.9 | 1.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,618.5 | 12,376.0 | 1.99× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,370.5 | 2,699.0 | 1.99× faster |
| empty like | 1,024 elements | 312.3 | 156.9 | 1.99× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,846.5 | 2,937.0 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,035.0 | 2,025.5 | 1.99× faster |
| log1p | 3 elements | 382.7 | 192.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,644.5 | 2,330.0 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,935.5 | 3,478.0 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,515.0 | 759.5 | 1.99× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 506.0 | 2.00× faster |
| negative | 1,024 elements | 616.3 | 308.6 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,431.0 | 716.5 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,292.0 | 2,147.5 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,237.0 | 618.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,798.0 | 3,393.5 | 2.00× faster |
| multiply | 3 elements | 415.0 | 207.1 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,832.0 | 3,406.5 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,691.5 | 2,337.0 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,288.0 | 641.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,105.5 | 3,035.0 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,764.0 | 2,367.0 | 2.01× faster |
| log | 3 elements | 371.5 | 184.4 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,063.5 | 2,513.0 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,945.2 | 13,861.5 | 2.02× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,977.2 | 5,925.6 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,440.5 | 1,702.0 | 2.02× faster |
| arange | 1,024 elements | 677.5 | 334.9 | 2.02× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,290.0 | 637.0 | 2.03× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,441.5 | 711.5 | 2.03× faster |
| bitwise xor | 1,024 elements | 737.5 | 364.0 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,430.5 | 706.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,813.5 | 4,840.5 | 2.03× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,374.0 | 677.5 | 2.03× faster |
| log2 | 3 elements | 376.3 | 185.5 | 2.03× faster |
| exp | 3 elements | 373.3 | 183.9 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,963.0 | 1,459.0 | 2.03× faster |
| arcsin | 3 elements | 374.1 | 184.2 | 2.03× faster |
| Array method: all | 1,024 elements | 1,404.8 | 690.7 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,406.5 | 691.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,395.5 | 2,651.5 | 2.03× faster |
| arctan | 3 elements | 376.1 | 184.6 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,673.5 | 2,289.5 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.5 | 1,714.5 | 2.04× faster |
| diff | 1,024 elements | 2,123.7 | 1,039.7 | 2.04× faster |
| argmax | 1,024 elements | 1,067.1 | 522.3 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,280.5 | 1,116.0 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.0 | 701.0 | 2.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 421.0 | 205.9 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,397.5 | 1,660.0 | 2.05× faster |
| degrees | 3 elements | 369.1 | 180.1 | 2.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,348.0 | 2,117.5 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,086.0 | 1,502.5 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,480.5 | 720.0 | 2.06× faster |
| cumprod | 1,024 elements | 5,209.3 | 2,532.3 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,978.0 | 2,902.5 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,646.5 | 2,255.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,825.5 | 2,339.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,587.5 | 2,222.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,890.5 | 2,850.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,155.5 | 3,460.0 | 2.07× faster |
| sin out | 8 elements | 464.4 | 224.5 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,584.4 | 6,081.0 | 2.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,104.5 | 533.0 | 2.07× faster |
| bitwise or | 1,024 elements | 749.9 | 361.8 | 2.07× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,464.0 | 705.5 | 2.08× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,247.5 | 600.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,135.5 | 2,471.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,549.0 | 2,188.0 | 2.08× faster |
| prod | 1,024 elements | 2,377.4 | 1,142.8 | 2.08× faster |
| Array method: flatten | 1,024 elements | 416.6 | 200.2 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,037.0 | 11,067.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,539.0 | 1,695.5 | 2.09× faster |
| rad2deg | 3 elements | 369.9 | 177.0 | 2.09× faster |
| radians | 3 elements | 369.1 | 176.6 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,384.0 | 660.5 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 665.3 | 317.1 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,590.0 | 2,187.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,518.0 | 2,629.5 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,953.5 | 1,882.5 | 2.10× faster |
| where(condition): 2d | 8 × 2 | 677.8 | 322.3 | 2.10× faster |
| array equal | 1,024 elements | 1,566.7 | 744.9 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,348.0 | 3,017.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,384.5 | 1,608.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 747.5 | 355.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,804.5 | 2,756.0 | 2.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,437.5 | 682.5 | 2.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.5 | 522.0 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 836.5 | 396.7 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,323.5 | 1,575.0 | 2.11× faster |
| signbit | 3 elements | 365.0 | 172.8 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,682.5 | 2,212.5 | 2.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,597.5 | 754.5 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,772.5 | 2,724.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,234.5 | 582.5 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,583.0 | 1,690.5 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,231.0 | 579.5 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,311.0 | 1,558.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 740.0 | 348.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,074.0 | 1,445.5 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,226.5 | 575.0 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,494.5 | 700.5 | 2.13× faster |
| deg2rad | 3 elements | 373.6 | 175.1 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,395.5 | 654.0 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.5 | 575.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,254.5 | 587.0 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,073.0 | 1,437.5 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,254.0 | 1,522.0 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,030.9 | 481.9 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,542.0 | 1,655.5 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,459.0 | 1,616.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 658.7 | 307.7 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.5 | 10,731.0 | 2.14× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 792.1 | 369.4 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,990.0 | 1,394.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,263.5 | 589.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,896.0 | 11,138.5 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,148.5 | 10,778.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,310.0 | 2,472.0 | 2.15× faster |
| copy | 3 elements | 427.2 | 198.7 | 2.15× faster |
| Array method: astype | 3 elements | 309.2 | 143.7 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,969.5 | 1,379.0 | 2.15× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.9 | 371.5 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,451.0 | 1,598.5 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 754.5 | 349.0 | 2.16× faster |
| arange | 3 elements | 369.1 | 170.3 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,210.5 | 1,481.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 327.3 | 2.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,862.5 | 2,241.5 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 696.5 | 320.9 | 2.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,050.0 | 3,708.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,253.0 | 577.0 | 2.17× faster |
| array equiv | 1,024 elements | 1,835.5 | 844.7 | 2.17× faster |
| logical xor | 3 elements | 414.9 | 190.9 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,224.5 | 562.5 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,748.5 | 1,721.5 | 2.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 805.9 | 370.1 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,493.5 | 685.5 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,260.0 | 578.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,792.5 | 2,197.5 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,177.0 | 23,005.0 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,289.5 | 590.5 | 2.18× faster |
| Output reuse: subtract | 8 × 3, float64 | 696.0 | 317.7 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,448.5 | 661.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,845.0 | 3,578.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,115.5 | 508.5 | 2.19× faster |
| arcsinh | 1,024 elements | 16,989.2 | 7,730.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,808.0 | 2,183.0 | 2.20× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,474.9 | 668.2 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,924.0 | 2,228.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,721.0 | 2,136.0 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,501.0 | 678.5 | 2.21× faster |
| 3D vector component-wise multiplication | pre-existing rows | 445.8 | 201.5 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,129.0 | 2,314.5 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,257.0 | 567.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,912.0 | 1,764.0 | 2.22× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,058.5 | 928.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,233.0 | 555.5 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,976.0 | 2,240.5 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 445.3 | 200.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,645.5 | 2,091.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,968.5 | 2,235.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,566.5 | 1,603.5 | 2.22× faster |
| searchsorted | 1,024 elements | 13,697.3 | 6,154.4 | 2.23× faster |
| logical or | 3 elements | 421.6 | 189.3 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,916.5 | 2,207.0 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 923.5 | 414.5 | 2.23× faster |
| isinf | 3 elements | 381.9 | 171.3 | 2.23× faster |
| operator.xor | 1,024 elements | 800.2 | 358.9 | 2.23× faster |
| 3D vector subtraction | pre-existing rows | 442.3 | 198.3 | 2.23× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,209.2 | 1,438.7 | 2.23× faster |
| divide | 3 elements | 401.1 | 179.8 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,322.0 | 1,488.5 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,373.5 | 615.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,008.5 | 2,241.5 | 2.23× faster |
| 2D vector subtraction | pre-existing rows | 441.1 | 197.3 | 2.24× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,324.0 | 592.0 | 2.24× faster |
| isnan | 3 elements | 381.8 | 170.7 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,363.0 | 609.0 | 2.24× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,520.1 | 2,462.8 | 2.24× faster |
| isfinite | 3 elements | 382.5 | 170.6 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,558.5 | 22,540.5 | 2.24× faster |
| arctan2 | 3 elements | 453.1 | 202.0 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,504.5 | 670.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,521.5 | 678.0 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,253.0 | 558.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,353.0 | 601.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,827.5 | 2,145.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,319.5 | 1,910.5 | 2.26× faster |
| 3D vector addition | pre-existing rows | 456.8 | 202.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,225.0 | 541.5 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.0 | 556.5 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,115.0 | 2,254.5 | 2.27× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 688.5 | 303.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,249.0 | 549.0 | 2.28× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 803.3 | 352.8 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,335.5 | 1,464.0 | 2.28× faster |
| operator.divmod | 3 elements | 1,068.2 | 468.6 | 2.28× faster |
| where(condition): 1d | 512 elements | 1,473.4 | 646.0 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,364.0 | 598.0 | 2.28× faster |
| Arguments: interp period | 512 elements | 16,838.5 | 7,377.7 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 854.0 | 374.0 | 2.28× faster |
| transpose | 16 × 64 | 359.3 | 157.2 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 717.5 | 313.9 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,413.0 | 618.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,003.0 | 1,749.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,464.5 | 1,951.0 | 2.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,305.0 | 570.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,008.0 | 1,750.5 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 400.8 | 175.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,386.0 | 605.0 | 2.29× faster |
| integer divmod | 3 elements, int64 | 1,020.5 | 445.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,008.5 | 2,182.0 | 2.30× faster |
| copysign | 1,024 elements | 1,265.7 | 551.4 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,849.0 | 2,111.5 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,258.5 | 548.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 924.5 | 402.0 | 2.30× faster |
| 2D vector addition | pre-existing rows | 462.2 | 200.9 | 2.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,683.9 | 2,470.1 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 895.5 | 388.5 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.5 | 614.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,169.0 | 2,242.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,879.0 | 814.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,466.5 | 635.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 922.5 | 398.5 | 2.31× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 691.0 | 297.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,263.5 | 543.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,528.4 | 11,383.7 | 2.33× faster |
| copy | 1,024 elements | 646.2 | 277.1 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 705.0 | 302.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 416.1 | 178.2 | 2.34× faster |
| where | 1,024 elements | 1,688.6 | 723.0 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,345.0 | 575.5 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,495.5 | 1,921.5 | 2.34× faster |
| Output reuse: sqrt | 8 × 3, float64 | 405.8 | 173.3 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,487.0 | 635.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,553.0 | 8,341.5 | 2.34× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.5 | 538.0 | 2.34× faster |
| Output reuse: sign | 8 × 3, float64 | 439.1 | 187.1 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,450.5 | 618.0 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,753.0 | 2,025.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,044.5 | 1,720.0 | 2.35× faster |
| Array protocol: pickle | 3 int64 elements | 4,196.6 | 1,783.8 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,497.0 | 1,906.5 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,229.0 | 520.5 | 2.36× faster |
| Output reuse: floor | 8 × 3, float64 | 421.5 | 178.5 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,220.0 | 516.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,236.0 | 2,214.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,512.5 | 638.5 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,241.5 | 524.0 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,243.0 | 524.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 918.5 | 387.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 889.0 | 375.0 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,418.0 | 598.0 | 2.37× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,491.4 | 628.6 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,062.5 | 2,133.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,492.0 | 628.5 | 2.37× faster |
| Output reuse: isfinite | 8 × 3, float64 | 435.7 | 183.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,212.5 | 510.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,574.5 | 2,342.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,014.0 | 8,403.5 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,482.0 | 622.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 934.0 | 392.0 | 2.38× faster |
| unravel index | 3 elements | 747.4 | 313.6 | 2.38× faster |
| Output reuse: signbit | 8 × 3, float64 | 418.3 | 175.4 | 2.38× faster |
| Array method: copy | 1,024 elements | 441.9 | 185.2 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.0 | 2,329.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 955.0 | 400.0 | 2.39× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 906.4 | 379.2 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 689.0 | 288.0 | 2.39× faster |
| integer floor divide | 3 elements, int64 | 428.6 | 179.0 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 410.8 | 171.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,294.0 | 539.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,232.5 | 2,181.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,271.5 | 2,197.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,110.0 | 2,128.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,694.0 | 1,538.5 | 2.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 426.1 | 177.4 | 2.40× faster |
| nonzero | 3 elements | 505.2 | 210.3 | 2.40× faster |
| vstack | 1,024 elements | 2,199.3 | 915.5 | 2.40× faster |
| transpose | 1 × 3 | 361.3 | 150.3 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,392.0 | 8,055.0 | 2.41× faster |
| interp.unordered | 3 elements | 774.4 | 321.5 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,559.5 | 2,305.5 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.5 | 617.0 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,495.5 | 619.0 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 691.0 | 286.0 | 2.42× faster |
| Output reuse: isinf | 8 × 3, float64 | 429.9 | 177.8 | 2.42× faster |
| sqrt out | 8 elements | 396.7 | 163.9 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,574.5 | 2,298.5 | 2.43× faster |
| integer mod | 3 elements, int64 | 429.6 | 177.1 | 2.43× faster |
| Output reuse: invert | 8 × 3, int64 | 407.3 | 167.9 | 2.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,665.5 | 686.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,496.3 | 1,850.5 | 2.43× faster |
| integer remainder | 3 elements, int64 | 430.9 | 177.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,211.0 | 2,140.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,238.5 | 508.5 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,428.5 | 1,407.0 | 2.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,918.0 | 7,337.5 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,866.0 | 5,264.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,032.0 | 10,633.0 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.0 | 567.0 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.5 | 612.0 | 2.45× faster |
| Output reuse: negative | 8 × 3, float64 | 418.9 | 170.4 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 769.5 | 312.5 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,960.5 | 796.0 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,423.0 | 1,794.5 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,866.5 | 1,568.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,111.5 | 10,994.5 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 422.0 | 171.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,611.5 | 2,272.5 | 2.47× faster |
| greater equal | 3 elements | 428.7 | 173.5 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,877.0 | 759.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 570.6 | 230.7 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,888.0 | 1,166.5 | 2.48× faster |
| right shift | 3 elements | 406.6 | 164.1 | 2.48× faster |
| reshape | 1,024 elements | 618.1 | 249.4 | 2.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,852.0 | 1,150.5 | 2.48× faster |
| Output reuse: left shift | 8 × 3, int64 | 793.9 | 320.2 | 2.48× faster |
| integer power | 1,024 elements, int64 | 2,428.7 | 979.1 | 2.48× faster |
| integer pow | 1,024 elements, int64 | 2,429.5 | 978.8 | 2.48× faster |
| integer equal | 3 elements, int64 | 409.7 | 165.0 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,387.0 | 558.5 | 2.48× faster |
| Output reuse: abs | 8 × 3, float64 | 425.2 | 171.2 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,264.5 | 509.0 | 2.48× faster |
| Output reuse: right shift | 8 × 3, int64 | 806.3 | 324.4 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,296.0 | 10,979.5 | 2.49× faster |
| integer operator.power | 1,024 elements, int64 | 2,435.6 | 979.5 | 2.49× faster |
| arctan | 1,024 elements | 6,206.6 | 2,496.0 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,386.0 | 557.0 | 2.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,844.0 | 1,141.5 | 2.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,013.0 | 2,012.0 | 2.49× faster |
| shape | 1,024 elements | 208.9 | 83.8 | 2.49× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,381.3 | 955.2 | 2.49× faster |
| integer less | 3 elements, int64 | 410.0 | 164.1 | 2.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,922.9 | 3,571.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,043.0 | 1,618.0 | 2.50× faster |
| hypot | 3 elements | 424.6 | 169.9 | 2.50× faster |
| Output reuse: take | 512 × 3, float64 | 3,566.3 | 1,425.6 | 2.50× faster |
| isscalar | 1,024 elements | 682.2 | 272.6 | 2.50× faster |
| log1p | 1,024 elements | 8,344.7 | 3,333.8 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,856.5 | 7,931.5 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,973.0 | 1,186.5 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,466.0 | 585.0 | 2.51× faster |
| bitwise or | 3 elements | 408.4 | 162.9 | 2.51× faster |
| left shift | 3 elements | 411.0 | 163.8 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,953.5 | 1,973.5 | 2.51× faster |
| result type | 1,024 elements | 183.3 | 73.0 | 2.51× faster |
| bitwise and | 3 elements | 408.8 | 162.7 | 2.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,120.5 | 1,639.0 | 2.51× faster |
| integer less equal | 3 elements, int64 | 410.8 | 163.4 | 2.51× faster |
| bitwise xor | 3 elements | 409.3 | 162.8 | 2.51× faster |
| result type | 3 elements | 183.3 | 72.9 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,185.3 | 869.1 | 2.51× faster |
| isscalar | 3 elements | 680.6 | 270.6 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,531.5 | 10,543.0 | 2.52× faster |
| integer pow | 3 elements, int64 | 408.3 | 162.2 | 2.52× faster |
| integer power | 3 elements, int64 | 408.4 | 162.1 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 915.0 | 363.0 | 2.52× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 927.2 | 367.6 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.5 | 583.5 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,423.0 | 563.5 | 2.53× faster |
| shape | 3 elements | 209.1 | 82.8 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,926.5 | 5,512.5 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 733.5 | 290.0 | 2.53× faster |
| integer not equal | 3 elements, int64 | 410.3 | 162.2 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 788.0 | 311.5 | 2.53× faster |
| equal | 3 elements | 424.6 | 167.8 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 979.0 | 386.5 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,587.0 | 2,203.5 | 2.54× faster |
| integer greater | 3 elements, int64 | 412.2 | 162.4 | 2.54× faster |
| not equal | 3 elements | 421.9 | 166.2 | 2.54× faster |
| less | 3 elements | 424.1 | 167.0 | 2.54× faster |
| arcsin | 1,024 elements | 6,184.2 | 2,434.4 | 2.54× faster |
| interp | 3 elements | 792.1 | 311.3 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,367.0 | 1,714.0 | 2.55× faster |
| tan | 3 elements | 384.3 | 150.6 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,502.5 | 1,764.0 | 2.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,417.0 | 554.5 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,442.0 | 564.0 | 2.56× faster |
| floor | 3 elements | 383.0 | 149.8 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,498.5 | 1,758.5 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 573.5 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 892.0 | 348.5 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,125.0 | 3,173.0 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.5 | 568.5 | 2.56× faster |
| Output reuse: fabs | 8 × 3, float64 | 433.0 | 168.8 | 2.57× faster |
| less equal | 3 elements | 426.4 | 165.7 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,484.0 | 576.5 | 2.57× faster |
| repeat | 1,024 elements | 2,795.4 | 1,085.8 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,635.5 | 2,188.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,978.0 | 1,155.5 | 2.58× faster |
| greater | 3 elements | 423.1 | 163.8 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,652.4 | 1,025.7 | 2.59× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,447.5 | 559.5 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,037.0 | 6,965.5 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 738.5 | 285.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 21,367.0 | 8,237.0 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 565.5 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,434.0 | 552.0 | 2.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,442.5 | 10,164.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,376.0 | 1,682.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,284.0 | 493.5 | 2.60× faster |
| integer add | 3 elements, int64 | 409.4 | 157.1 | 2.61× faster |
| 3D vector component-wise division | pre-existing rows | 432.3 | 165.8 | 2.61× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,568.8 | 1,367.0 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,107.5 | 1,573.0 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.5 | 478.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,545.5 | 2,121.0 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,226.5 | 8,112.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,448.5 | 553.5 | 2.62× faster |
| sin | 3 elements | 383.2 | 146.4 | 2.62× faster |
| integer subtract | 3 elements, int64 | 411.0 | 157.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,433.5 | 1,693.5 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.5 | 305.5 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,241.5 | 473.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,526.5 | 2,107.5 | 2.62× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,394.4 | 531.6 | 2.62× faster |
| unique: return counts | 512 elements | 12,957.7 | 4,937.8 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,584.0 | 1,746.0 | 2.63× faster |
| random.rand | 3 elements | 530.9 | 202.1 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,570.0 | 1,737.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,404.0 | 9,658.5 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 431.0 | 163.7 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 481.9 | 183.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,505.0 | 1,710.5 | 2.63× faster |
| log2 | 1,024 elements | 7,425.6 | 2,817.6 | 2.64× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 833.0 | 316.0 | 2.64× faster |
| divmod | 3 elements | 1,016.0 | 385.3 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,258.0 | 477.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,030.5 | 1,527.0 | 2.64× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 858.0 | 325.0 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,478.0 | 1,696.0 | 2.64× faster |
| Output reuse: round | 8 × 3, float64 | 982.9 | 371.9 | 2.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,238.5 | 3,495.5 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,430.0 | 541.0 | 2.64× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,876.1 | 4,868.3 | 2.64× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,006.4 | 380.3 | 2.65× faster |
| around.decimals | 3 elements | 2,320.4 | 876.6 | 2.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,104.5 | 1,172.5 | 2.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,824.9 | 4,088.1 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 892.1 | 336.9 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,536.5 | 1,712.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,520.0 | 1,705.5 | 2.65× faster |
| integer multiply | 3 elements, int64 | 412.3 | 155.5 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,398.0 | 2,788.5 | 2.65× faster |
| minimum | 3 elements | 431.4 | 162.6 | 2.65× faster |
| maximum | 3 elements | 428.5 | 161.4 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 774.0 | 291.5 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,656.0 | 1,753.5 | 2.66× faster |
| frombuffer.offset | 3 elements | 478.8 | 180.1 | 2.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,997.0 | 750.5 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,831.0 | 1,439.0 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,018.0 | 1,133.0 | 2.66× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,929.0 | 1,848.2 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,208.5 | 453.0 | 2.67× faster |
| logical and | 3 elements | 416.6 | 156.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,533.0 | 9,558.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,043.0 | 1,513.5 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,132.0 | 9,370.0 | 2.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,460.5 | 544.5 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,480.0 | 9,118.5 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,712.0 | 1,754.0 | 2.69× faster |
| arccos | 3 elements | 380.5 | 141.2 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,613.5 | 2,081.5 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 743.0 | 275.5 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,943.0 | 2,201.5 | 2.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,191.5 | 1,181.5 | 2.70× faster |
| integer operator.remainder | 3 elements, int64 | 455.0 | 168.4 | 2.70× faster |
| nonzero | 1,024 elements | 2,895.1 | 1,071.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,848.0 | 1,792.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,919.5 | 2,186.5 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.2 | 148.1 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,381.0 | 1,248.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,381.5 | 1,615.5 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,842.0 | 1,414.5 | 2.72× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,013.9 | 741.4 | 2.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,156.6 | 791.9 | 2.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,319.5 | 2,686.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,766.5 | 1,382.0 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,567.5 | 574.5 | 2.73× faster |
| round.decimals | 3 elements | 2,382.6 | 872.5 | 2.73× faster |
| in-place bitwise xor | 3 elements | 1,341.0 | 491.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,529.0 | 1,658.0 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,866.0 | 6,906.5 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,402.0 | 512.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,625.0 | 4,614.0 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,560.5 | 1,666.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,506.0 | 2,376.5 | 2.74× faster |
| where(condition): 2d | 512 × 2 | 5,457.1 | 1,988.9 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,654.5 | 6,790.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,242.5 | 1,180.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,916.0 | 3,240.0 | 2.75× faster |
| count nonzero | 3 elements | 267.5 | 97.2 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,703.5 | 2,070.5 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,853.0 | 2,124.0 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,364.0 | 494.5 | 2.76× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,483.8 | 537.9 | 2.76× faster |
| reshape | 3 elements | 637.3 | 231.0 | 2.76× faster |
| Arguments: index range | 512 × 3, float64 | 26,809.3 | 9,710.5 | 2.76× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,493.4 | 540.5 | 2.76× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,200.5 | 6,946.5 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,430.5 | 517.5 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,903.5 | 1,412.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,898.0 | 9,364.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,029.0 | 3,256.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,290.5 | 1,186.5 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,838.0 | 1,382.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,059.0 | 6,144.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,326.0 | 1,197.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,167.5 | 9,060.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,444.5 | 2,319.5 | 2.78× faster |
| fliplr | 3 elements | 345.5 | 124.3 | 2.78× faster |
| integer operator.power | 3 elements, int64 | 431.6 | 155.2 | 2.78× faster |
| fliplr | 1,024 elements | 345.6 | 124.2 | 2.78× faster |
| integer operator.equal | 3 elements, int64 | 441.0 | 158.4 | 2.78× faster |
| array equiv | 3 elements | 1,461.4 | 524.7 | 2.79× faster |
| vstack | 3 elements | 1,755.8 | 630.4 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,447.5 | 519.5 | 2.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,591.0 | 571.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,719.5 | 1,693.5 | 2.79× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,490.5 | 534.6 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,504.5 | 538.5 | 2.79× faster |
| diag | 3 elements | 997.9 | 357.1 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,915.0 | 2,116.5 | 2.79× faster |
| operator.xor | 3 elements | 445.8 | 159.5 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,488.0 | 1,603.5 | 2.80× faster |
| arccos | 1,024 elements | 6,427.8 | 2,290.2 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 437.8 | 155.6 | 2.81× faster |
| sign | 3 elements | 383.4 | 136.1 | 2.82× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,600.9 | 3,406.8 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,311.5 | 1,529.5 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,102.5 | 6,775.0 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 440.6 | 156.2 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 439.5 | 155.8 | 2.82× faster |
| matmul | 1,024 elements | 938.0 | 332.4 | 2.82× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,419.5 | 502.5 | 2.82× faster |
| operator.right shift | 3 elements | 441.5 | 156.2 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,420.5 | 502.5 | 2.83× faster |
| operator.floordiv | 3 elements | 489.1 | 173.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,958.5 | 1,399.0 | 2.83× faster |
| dot | 1,024 elements | 654.8 | 231.4 | 2.83× faster |
| integer positive | 3 elements, int64 | 373.9 | 132.1 | 2.83× faster |
| sort | 3 elements, non-monotonic | 797.2 | 281.5 | 2.83× faster |
| argwhere | 1,024 elements | 5,319.5 | 1,873.9 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 442.2 | 155.6 | 2.84× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,483.5 | 521.5 | 2.84× faster |
| distance | 1,024 elements | 2,634.5 | 925.7 | 2.85× faster |
| column stack | 3 elements | 1,608.4 | 564.9 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,527.0 | 536.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,506.0 | 528.5 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,986.0 | 1,398.5 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,473.0 | 516.5 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 442.9 | 155.3 | 2.85× faster |
| integer minimum | 3 elements, int64 | 415.0 | 145.4 | 2.85× faster |
| positive | 3 elements | 375.7 | 131.6 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,740.5 | 2,361.0 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 442.1 | 154.5 | 2.86× faster |
| argmin | 1,024 elements | 1,067.7 | 372.9 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,476.0 | 514.5 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,023.0 | 1,402.0 | 2.87× faster |
| inner | 1,024 elements | 820.1 | 285.2 | 2.88× faster |
| bitwise invert | 3 elements | 371.3 | 129.1 | 2.88× faster |
| Array protocol: iter | 1,024 int64 elements | 28,638.4 | 9,953.9 | 2.88× faster |
| operator.left shift | 3 elements | 450.1 | 156.2 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 449.9 | 156.0 | 2.88× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.5 | 520.0 | 2.89× faster |
| operator.matmul | 1,024 elements | 865.8 | 299.8 | 2.89× faster |
| logical not | 3 elements | 377.6 | 130.7 | 2.89× faster |
| invert | 3 elements | 371.4 | 128.5 | 2.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,480.5 | 512.0 | 2.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,344.0 | 1,154.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,559.5 | 537.5 | 2.90× faster |
| in-place mod | 3 elements | 987.5 | 340.0 | 2.90× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,677.0 | 577.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,278.5 | 2,502.5 | 2.91× faster |
| ones | 1,024 elements | 1,106.9 | 380.5 | 2.91× faster |
| Arguments: astype dtype | 8 × 3, float64 | 795.2 | 272.9 | 2.91× faster |
| flatnonzero | 1,024 elements | 3,383.7 | 1,160.2 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,335.0 | 4,224.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,716.5 | 5,036.5 | 2.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,473.8 | 3,240.9 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,852.0 | 4,728.0 | 2.93× faster |
| squared length | 1,024 elements | 669.9 | 228.3 | 2.93× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,499.0 | 5,281.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,550.0 | 1,209.5 | 2.94× faster |
| integer maximum | 3 elements, int64 | 419.5 | 142.8 | 2.94× faster |
| bitwise not | 3 elements | 379.6 | 128.8 | 2.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,579.5 | 535.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,430.5 | 1,160.0 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,604.0 | 540.5 | 2.97× faster |
| integer absolute | 3 elements, int64 | 373.0 | 125.5 | 2.97× faster |
| integer abs | 3 elements, int64 | 373.7 | 125.6 | 2.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.0 | 510.5 | 2.98× faster |
| isneginf | 1,024 elements | 1,764.4 | 590.6 | 2.99× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,165.5 | 1,394.0 | 2.99× faster |
| integer negative | 3 elements, int64 | 395.7 | 132.4 | 2.99× faster |
| integer operator.multiply | 3 elements, int64 | 441.5 | 147.2 | 3.00× faster |
| linspace: dtype=int64 | 512 samples | 7,447.9 | 2,482.6 | 3.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,080.5 | 693.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,602.0 | 533.5 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,263.7 | 753.8 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,563.5 | 519.5 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,808.5 | 2,593.5 | 3.01× faster |
| broadcast arrays | 3 elements | 1,084.2 | 359.7 | 3.01× faster |
| integer divide | 3 elements, int64 | 882.6 | 292.8 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,813.0 | 2,590.0 | 3.02× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,694.0 | 561.5 | 3.02× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,526.0 | 505.5 | 3.02× faster |
| ptp | 1,024 elements | 2,390.3 | 791.8 | 3.02× faster |
| integer operator.subtract | 3 elements, int64 | 440.9 | 145.7 | 3.03× faster |
| linspace: dtype=float64 | 512 samples | 5,984.4 | 1,976.8 | 3.03× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,601.5 | 529.0 | 3.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 603.8 | 199.4 | 3.03× faster |
| broadcast arrays | 1,024 elements | 1,093.4 | 359.8 | 3.04× faster |
| array equal | 3 elements | 1,241.7 | 408.0 | 3.04× faster |
| bool | scalar 1,024 | 255.4 | 83.8 | 3.05× faster |
| flatnonzero | 3 elements | 917.2 | 300.7 | 3.05× faster |
| bool | scalar 3 | 255.7 | 83.8 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,455.0 | 5,065.0 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,383.5 | 453.0 | 3.05× faster |
| diag | 32 elements | 1,377.3 | 450.9 | 3.05× faster |
| eye | 2 × 2 | 1,026.2 | 335.6 | 3.06× faster |
| linspace: dtype=bool | 512 samples | 6,666.9 | 2,179.8 | 3.06× faster |
| integer true divide | 3 elements, int64 | 895.0 | 292.6 | 3.06× faster |
| expm1 | 1,024 elements | 7,454.1 | 2,434.2 | 3.06× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,506.7 | 492.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,563.0 | 1,162.0 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,498.5 | 488.5 | 3.07× faster |
| around | 1,024 elements | 1,362.6 | 444.1 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,685.0 | 4,781.5 | 3.07× faster |
| integer operator.add | 3 elements, int64 | 452.9 | 146.7 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,737.7 | 886.1 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,445.5 | 467.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,770.0 | 1,536.0 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,389.0 | 447.0 | 3.11× faster |
| in-place floor divide | 3 elements | 1,055.0 | 338.5 | 3.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,581.0 | 506.5 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,722.5 | 6,953.0 | 3.12× faster |
| integer operator.true divide | 3 elements, int64 | 883.2 | 282.6 | 3.13× faster |
| trace | 32 × 32 | 971.0 | 310.6 | 3.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,416.5 | 453.0 | 3.13× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,552.9 | 496.4 | 3.13× faster |
| diff | 3 elements | 1,682.1 | 537.6 | 3.13× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,354.0 | 432.5 | 3.13× faster |
| Array method: prod | 3 elements | 645.4 | 206.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,086.0 | 2,250.0 | 3.15× faster |
| abs | 3 elements | 385.0 | 122.2 | 3.15× faster |
| absolute | 3 elements | 384.8 | 122.1 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,540.5 | 488.5 | 3.15× faster |
| sqrt | 3 elements | 368.6 | 116.8 | 3.16× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,092.2 | 345.9 | 3.16× faster |
| 2D vector absolute value | pre-existing rows | 386.0 | 122.2 | 3.16× faster |
| nanmin | 1,024 elements, finite/NaN | 2,832.9 | 896.8 | 3.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,508.0 | 477.0 | 3.16× faster |
| Output reuse: minimum | 8 × 3, float64 | 706.3 | 223.4 | 3.16× faster |
| nanmax | 1,024 elements, finite/NaN | 2,768.5 | 874.2 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.4 | 115.8 | 3.17× faster |
| stack | 1,024 elements | 2,686.6 | 846.3 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 2,023.9 | 637.3 | 3.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,510.5 | 6,768.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,116.5 | 1,294.0 | 3.18× faster |
| integer positive | 1,024 elements, int64 | 649.1 | 204.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,544.0 | 483.5 | 3.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,882.1 | 589.3 | 3.19× faster |
| negative | 3 elements | 389.1 | 121.8 | 3.19× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,334.1 | 417.4 | 3.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,481.4 | 773.5 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,947.7 | 606.9 | 3.21× faster |
| 3D vector absolute value | pre-existing rows | 392.4 | 122.0 | 3.22× faster |
| Output reuse: stack | 8 × 3, float64 | 2,314.6 | 719.1 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,988.0 | 2,168.5 | 3.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,575.4 | 798.5 | 3.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 722.8 | 224.0 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,177.0 | 1,601.0 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,223.5 | 996.3 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,664.5 | 1,441.0 | 3.24× faster |
| cumsum | 1,024 elements | 3,792.7 | 1,170.7 | 3.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,085.2 | 640.9 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,811.5 | 1,478.0 | 3.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,113.0 | 1,261.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,581.5 | 484.5 | 3.26× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,152.0 | 352.0 | 3.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 931.6 | 283.6 | 3.28× faster |
| 2D vector unary plus | pre-existing rows | 403.0 | 122.6 | 3.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,589.2 | 3,514.9 | 3.30× faster |
| take | 3 elements | 823.1 | 249.3 | 3.30× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,476.5 | 447.0 | 3.30× faster |
| full like | 1,024 elements | 1,132.8 | 342.2 | 3.31× faster |
| linspace: retstep=True | 512 samples | 5,626.2 | 1,699.3 | 3.31× faster |
| log10 | 1,024 elements | 9,350.5 | 2,822.7 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,266.0 | 382.0 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,466.0 | 442.0 | 3.32× faster |
| moveaxis | 16 × 64 | 2,089.5 | 629.1 | 3.32× faster |
| integer operator.invert | 3 elements, int64 | 407.4 | 122.5 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,206.5 | 1,565.5 | 3.33× faster |
| trace | 1 × 3 | 962.5 | 288.6 | 3.34× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,234.0 | 370.0 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,002.0 | 1,499.0 | 3.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,770.0 | 1,728.5 | 3.34× faster |
| full | 1,024 elements | 999.5 | 299.2 | 3.34× faster |
| Array method: max | 3 elements | 546.4 | 163.5 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,784.0 | 1,430.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,740.0 | 1,416.5 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,490.5 | 445.0 | 3.35× faster |
| integer operator.absolute | 3 elements, int64 | 399.6 | 119.3 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,692.5 | 4,084.6 | 3.35× faster |
| Arguments: searchsorted right | 512 elements | 1,015.8 | 302.9 | 3.35× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,208.0 | 360.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,079.0 | 1,215.5 | 3.36× faster |
| integer operator.positive | 3 elements, int64 | 415.6 | 123.8 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,712.0 | 1,699.5 | 3.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,077.0 | 1,509.0 | 3.36× faster |
| Array method: min | 3 elements | 546.8 | 162.4 | 3.37× faster |
| moveaxis | 1 × 3 | 2,123.3 | 630.6 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,884.0 | 1,450.5 | 3.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,059.8 | 1,798.3 | 3.37× faster |
| integer operator.positive | 1,024 elements, int64 | 647.7 | 192.2 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,802.5 | 1,721.5 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,797.5 | 1,720.0 | 3.37× faster |
| ones like | 1,024 elements | 1,404.9 | 416.4 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,804.5 | 1,715.0 | 3.38× faster |
| eye | 32 × 32 | 1,448.8 | 427.9 | 3.39× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,341.7 | 2,168.2 | 3.39× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,461.5 | 431.5 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,523.5 | 448.5 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,511.0 | 444.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,485.5 | 436.5 | 3.40× faster |
| Array method: sum | 1,024 elements | 795.5 | 233.4 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,095.5 | 1,201.5 | 3.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,674.5 | 1,370.5 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,153.5 | 1,217.5 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,197.5 | 1,228.0 | 3.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,751.5 | 1,390.0 | 3.42× faster |
| rollaxis | 1 × 3 | 613.6 | 179.2 | 3.42× faster |
| integer operator.negative | 3 elements, int64 | 419.6 | 122.5 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,095.0 | 1,195.0 | 3.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,781.0 | 1,395.0 | 3.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 729.3 | 212.7 | 3.43× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 842.0 | 245.5 | 3.43× faster |
| Arguments: unique equal nan | 512 elements | 11,707.1 | 3,411.7 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,002.4 | 583.5 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,885.5 | 1,421.5 | 3.44× faster |
| round | 1,024 elements | 1,375.5 | 400.1 | 3.44× faster |
| 3D vector unary plus | pre-existing rows | 422.5 | 122.6 | 3.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,480.0 | 428.5 | 3.45× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,202.3 | 926.8 | 3.46× faster |
| rollaxis | 16 × 64 | 614.7 | 177.9 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,613.0 | 2,194.5 | 3.47× faster |
| expand dims | 3 elements | 1,255.3 | 360.4 | 3.48× faster |
| all | 1,024 elements | 2,204.2 | 632.6 | 3.48× faster |
| isposinf | 1,024 elements | 2,250.0 | 645.7 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,632.0 | 6,196.0 | 3.49× faster |
| Output reuse: argmin | 8 × 3, float64 | 922.3 | 264.0 | 3.49× faster |
| int64 | scalar 3 | 289.3 | 82.8 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,531.5 | 3,576.0 | 3.50× faster |
| Array protocol: contains | 1,024 int64 elements | 1,925.5 | 549.2 | 3.51× faster |
| Output reuse: fmax | 8 × 3, float64 | 739.8 | 211.0 | 3.51× faster |
| Array method: any | 3 elements | 1,154.3 | 328.6 | 3.51× faster |
| Output reuse: fmin | 8 × 3, float64 | 723.6 | 205.4 | 3.52× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,441.2 | 692.7 | 3.52× faster |
| int64 | scalar 1,024 | 289.0 | 82.0 | 3.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,089.0 | 5,980.5 | 3.53× faster |
| Output reuse: positive | 512 × 3, float64 | 1,035.9 | 293.6 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,722.0 | 5,580.0 | 3.53× faster |
| Output reuse: greater equal | 8 × 3, float64 | 699.5 | 197.9 | 3.53× faster |
| Output reuse: cos | 512 × 3, float64 | 10,705.3 | 3,028.4 | 3.53× faster |
| sin out | 512 elements | 4,011.7 | 1,133.3 | 3.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,905.8 | 1,103.0 | 3.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,828.0 | 1,361.5 | 3.55× faster |
| ravel multi index | 3 elements | 920.4 | 258.9 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,676.5 | 1,595.0 | 3.56× faster |
| ix  | 1,024 elements | 1,911.6 | 536.4 | 3.56× faster |
| intp | scalar 1,024 | 289.1 | 81.0 | 3.57× faster |
| intp | scalar 3 | 289.7 | 81.0 | 3.58× faster |
| cos | 1,024 elements | 7,606.6 | 2,123.5 | 3.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,743.2 | 2,719.2 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,057.0 | 5,594.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,788.0 | 3,836.5 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,633.5 | 3,512.5 | 3.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 739.6 | 205.2 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,946.5 | 3,589.0 | 3.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,514.0 | 419.0 | 3.61× faster |
| hstack | 1,024 elements | 1,970.0 | 543.9 | 3.62× faster |
| Output reuse: less | 8 × 3, float64 | 695.4 | 191.7 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,486.5 | 3,714.5 | 3.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,953.6 | 537.6 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,148.0 | 6,088.5 | 3.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 765.8 | 210.5 | 3.64× faster |
| sin | 1,024 elements | 6,865.4 | 1,886.2 | 3.64× faster |
| Output reuse: copysign | 8 × 3, float64 | 699.8 | 192.2 | 3.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,777.5 | 7,625.5 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,858.0 | 3,802.0 | 3.64× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,399.5 | 383.5 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,209.5 | 1,152.5 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,847.5 | 3,788.5 | 3.66× faster |
| ix  | 3 elements | 1,888.0 | 516.2 | 3.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,554.0 | 1,791.5 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,188.0 | 597.0 | 3.66× faster |
| Output reuse: sum | 512 × 3, float64 | 8,955.7 | 2,441.6 | 3.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,007.4 | 1,091.2 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 714.1 | 194.2 | 3.68× faster |
| Output reuse: sin | 512 × 3, float64 | 10,346.5 | 2,810.5 | 3.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,639.0 | 1,802.0 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,227.0 | 333.0 | 3.68× faster |
| stack | 3 elements | 1,879.6 | 509.6 | 3.69× faster |
| cross | 1,024 × 3 | 23,859.9 | 6,467.5 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,933.0 | 3,498.0 | 3.70× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,790.9 | 754.0 | 3.70× faster |
| 3D vector negation | pre-existing rows | 415.3 | 111.9 | 3.71× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,053.2 | 550.7 | 3.73× faster |
| in-place left shift | 1,024 elements | 2,665.5 | 714.5 | 3.73× faster |
| 2D vector negation | pre-existing rows | 416.0 | 111.4 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,158.5 | 3,254.5 | 3.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,775.5 | 5,822.5 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,957.0 | 3,192.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,924.0 | 3,183.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,164.5 | 3,513.0 | 3.75× faster |
| Output reuse: greater | 8 × 3, float64 | 709.9 | 188.9 | 3.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,628.3 | 1,756.3 | 3.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,515.5 | 401.5 | 3.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,862.5 | 1,021.0 | 3.78× faster |
| Output reuse: less equal | 8 × 3, float64 | 713.4 | 188.5 | 3.78× faster |
| Output reuse: equal | 8 × 3, float64 | 710.4 | 187.7 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,772.0 | 1,259.0 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,346.2 | 882.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,145.5 | 3,456.0 | 3.80× faster |
| Output reuse: tan | 512 × 3, float64 | 11,149.5 | 2,928.4 | 3.81× faster |
| in-place bitwise and | 3 elements | 2,147.0 | 563.0 | 3.81× faster |
| expand dims | 1,024 elements | 1,246.4 | 326.8 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,067.0 | 3,420.5 | 3.82× faster |
| rad2deg | 1,024 elements | 1,806.6 | 471.7 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,266.5 | 3,192.5 | 3.84× faster |
| degrees | 1,024 elements | 1,789.4 | 465.7 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 573.6 | 149.1 | 3.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,941.5 | 1,023.7 | 3.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,404.8 | 882.2 | 3.86× faster |
| identity | 2 × 2 | 1,376.6 | 356.6 | 3.86× faster |
| fabs | 1,024 elements | 1,758.8 | 455.2 | 3.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,399.0 | 361.5 | 3.87× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,676.4 | 432.7 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,788.0 | 3,805.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as left operand | 920.2 | 236.3 | 3.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,854.5 | 1,245.0 | 3.90× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,466.3 | 887.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,932.0 | 1,771.0 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,548.0 | 3,453.0 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,603.5 | 3,211.5 | 3.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,563.0 | 396.5 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,819.5 | 1,222.0 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,152.5 | 1,052.5 | 3.95× faster |
| outer | 1,024 elements | 12,276.4 | 3,109.1 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,171.0 | 1,053.0 | 3.96× faster |
| linspace: endpoint=False | 512 samples | 4,989.9 | 1,256.1 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,868.0 | 3,738.5 | 3.98× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,986.5 | 1,505.0 | 3.98× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,539.5 | 387.0 | 3.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,006.0 | 3,768.0 | 3.98× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,565.5 | 642.5 | 3.99× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,878.0 | 719.7 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,855.0 | 1,463.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,381.5 | 345.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,051.0 | 3,757.5 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 872.0 | 217.6 | 4.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,105.0 | 1,014.0 | 4.05× faster |
| subtract | 3 elements | 957.9 | 236.4 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,152.0 | 3,491.5 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,794.5 | 1,182.5 | 4.05× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,573.8 | 3,340.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,711.0 | 3,123.0 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,081.0 | 3,446.0 | 4.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,093.5 | 1,000.5 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,229.5 | 1,275.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,519.0 | 613.5 | 4.11× faster |
| amin | 1,024 elements | 1,464.3 | 356.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,807.5 | 1,410.0 | 4.12× faster |
| linalg.det | 32 × 32 | 9,936.5 | 2,409.9 | 4.12× faster |
| Output reuse: std | 512 × 3, float64 | 30,274.0 | 7,318.7 | 4.14× faster |
| in-place power | 3 elements | 571.5 | 138.0 | 4.14× faster |
| full like | 3 elements | 876.7 | 211.6 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,044.0 | 3,382.5 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,328.0 | 1,282.5 | 4.15× faster |
| identity | 32 × 32 | 1,873.8 | 450.5 | 4.16× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,385.5 | 333.0 | 4.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,163.9 | 1,000.7 | 4.16× faster |
| 2D vector addition | indexed row, tuple as right operand | 909.9 | 218.6 | 4.16× faster |
| broadcast shapes | 1,024 elements | 1,117.7 | 268.5 | 4.16× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 905.7 | 216.7 | 4.18× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 920.4 | 220.1 | 4.18× faster |
| Output reuse: var | 512 × 3, float64 | 29,231.2 | 6,990.1 | 4.18× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 923.1 | 220.7 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,243.0 | 1,250.5 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 935.2 | 222.8 | 4.20× faster |
| meshgrid | two 32-element vectors | 11,046.0 | 2,631.5 | 4.20× faster |
| Arguments: searchsorted right | 8 elements | 1,014.0 | 241.5 | 4.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,679.0 | 637.5 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,465.0 | 3,439.0 | 4.21× faster |
| amax | 1,024 elements | 1,486.0 | 353.0 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,075.5 | 2,865.0 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 921.9 | 217.9 | 4.23× faster |
| in-place bitwise xor | 1,024 elements | 3,163.5 | 746.0 | 4.24× faster |
| Arguments: empty like shape | 8 × 3, float64 | 1,027.3 | 241.4 | 4.26× faster |
| determinant | 32 × 32 | 9,928.0 | 2,330.6 | 4.26× faster |
| full | 3 elements | 716.2 | 168.1 | 4.26× faster |
| broadcast shapes | 3 elements | 1,145.9 | 268.7 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,447.5 | 573.5 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,262.0 | 530.0 | 4.27× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,679.5 | 627.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,454.0 | 574.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,448.5 | 1,507.0 | 4.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,530.5 | 1,522.5 | 4.29× faster |
| 3D vector addition | indexed row, tuple as left operand | 957.4 | 223.1 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 947.7 | 220.5 | 4.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,221.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,649.5 | 614.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,626.0 | 608.0 | 4.32× faster |
| repeat | 3 elements | 843.8 | 195.1 | 4.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,581.0 | 7,042.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,506.0 | 577.0 | 4.34× faster |
| Array method: any | 1,024 elements | 1,430.7 | 328.6 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,312.5 | 531.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,456.5 | 563.0 | 4.36× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,891.2 | 7,078.1 | 4.36× faster |
| Arguments: std correction | 512 × 3, float64 | 30,763.4 | 7,042.1 | 4.37× faster |
| 3D vector addition | indexed row, tuple as right operand | 967.9 | 221.3 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,395.0 | 547.5 | 4.37× faster |
| Output reuse: radians | 512 × 3, float64 | 2,446.5 | 559.2 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,121.0 | 2,768.5 | 4.38× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 962.4 | 219.8 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,309.5 | 299.0 | 4.38× faster |
| tan | 1,024 elements | 8,481.1 | 1,936.0 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,374.5 | 542.0 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,371.0 | 541.0 | 4.38× faster |
| clip | 1,024 elements | 2,452.3 | 559.2 | 4.39× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,616.4 | 2,191.7 | 4.39× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 931.9 | 212.0 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,531.0 | 574.5 | 4.41× faster |
| Arguments: var correction | 512 × 3, float64 | 29,679.5 | 6,715.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,615.5 | 591.5 | 4.42× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,543.6 | 6,677.6 | 4.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,822.2 | 6,739.2 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,598.0 | 587.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,526.5 | 570.5 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,311.0 | 295.5 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,673.5 | 602.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,669.5 | 601.0 | 4.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 979.3 | 220.4 | 4.44× faster |
| positive | 1,024 elements | 856.7 | 192.4 | 4.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,673.5 | 600.0 | 4.46× faster |
| vecdot | 3 elements | 689.9 | 154.8 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,227.0 | 275.0 | 4.46× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 983.0 | 220.0 | 4.47× faster |
| broadcast to | 1,024 elements | 2,056.2 | 459.8 | 4.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 996.9 | 222.7 | 4.48× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 963.5 | 214.7 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,714.0 | 604.0 | 4.49× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,952.5 | 6,440.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 572.0 | 4.52× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,670.0 | 591.0 | 4.52× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,548.0 | 563.5 | 4.52× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,992.5 | 6,399.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,553.0 | 563.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,552.5 | 561.5 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 959.5 | 211.0 | 4.55× faster |
| broadcast to | 3 elements | 2,088.3 | 459.1 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,768.0 | 1,048.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,298.0 | 505.0 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,398.5 | 525.5 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,518.0 | 551.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,491.0 | 544.5 | 4.57× faster |
| true divide | 3 elements | 952.5 | 208.2 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,664.0 | 580.5 | 4.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,887.3 | 411.2 | 4.59× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,890.9 | 411.6 | 4.59× faster |
| ravel multi index | 1,024 elements | 5,798.4 | 1,262.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,572.0 | 559.5 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,664.0 | 579.5 | 4.60× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 979.5 | 213.0 | 4.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,427.9 | 1,612.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,594.5 | 562.5 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,187.0 | 257.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,815.0 | 608.0 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,016.0 | 1,294.0 | 4.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,254.0 | 484.5 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,780.0 | 596.0 | 4.66× faster |
| where | 3 elements | 789.5 | 169.2 | 4.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,732.5 | 1,013.5 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,229.0 | 263.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,450.0 | 524.0 | 4.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,120.5 | 2,377.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,357.5 | 504.0 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,235.0 | 264.0 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.0 | 543.0 | 4.68× faster |
| Array protocol: repr | 1,024 int64 elements | 30,234.5 | 6,455.2 | 4.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,536.5 | 541.5 | 4.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,010.0 | 215.6 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,734.5 | 583.5 | 4.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,799.5 | 810.6 | 4.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,257.0 | 481.5 | 4.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,469.0 | 526.5 | 4.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,343.0 | 499.5 | 4.69× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,719.0 | 578.5 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,460.5 | 523.5 | 4.70× faster |
| array | 1,024 elements | 29,780.3 | 6,332.4 | 4.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,617.5 | 556.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,175.5 | 1,311.5 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,974.5 | 630.5 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,364.0 | 501.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,042.0 | 1,068.0 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,530.5 | 536.0 | 4.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 970.5 | 205.5 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,401.5 | 508.5 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,986.0 | 631.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,652.0 | 560.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,794.0 | 1,221.5 | 4.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,712.9 | 775.2 | 4.79× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,518.2 | 1,985.7 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,927.0 | 610.5 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,587.5 | 539.5 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 11,753.5 | 2,449.9 | 4.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,901.0 | 5,186.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,938.5 | 612.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,012.5 | 1,252.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,388.0 | 497.0 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 729.2 | 151.2 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,508.0 | 520.0 | 4.82× faster |
| split | 1,024 elements | 6,133.1 | 1,271.3 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,187.5 | 1,281.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,513.0 | 520.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,335.5 | 482.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,629.5 | 542.5 | 4.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,354.7 | 691.3 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,194.0 | 246.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,157.5 | 1,268.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,226.5 | 252.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,844.5 | 584.5 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,630.0 | 540.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,851.5 | 585.0 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,238.0 | 253.5 | 4.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,537.5 | 519.5 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,189.5 | 243.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,921.5 | 1,206.5 | 4.91× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,627.0 | 534.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,055.5 | 621.0 | 4.92× faster |
| array split | 1,024 elements | 5,736.0 | 1,164.5 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,948.5 | 1,207.0 | 4.93× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,123.7 | 3,673.8 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 745.9 | 151.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 737.2 | 149.2 | 4.94× faster |
| interp.unordered | 1,024 elements | 61,819.8 | 12,504.7 | 4.94× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,266.0 | 256.0 | 4.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,627.0 | 530.5 | 4.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,223.5 | 1,054.0 | 4.96× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,682.0 | 541.0 | 4.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,661.6 | 1,141.7 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,276.5 | 257.0 | 4.97× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,403.8 | 2,094.6 | 4.97× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,334.0 | 469.5 | 4.97× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,739.6 | 751.9 | 4.97× faster |
| outer | 3 elements | 1,771.1 | 356.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,605.0 | 523.5 | 4.98× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,259.5 | 1,257.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 540.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,727.5 | 546.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,539.5 | 308.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,389.5 | 478.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 210.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,666.5 | 533.0 | 5.00× faster |
| split | 3 elements | 5,442.1 | 1,086.9 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,612.0 | 521.5 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,753.0 | 549.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,490.5 | 496.5 | 5.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 747.2 | 148.9 | 5.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,509.0 | 1,297.0 | 5.02× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,283.5 | 454.5 | 5.02× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,410.0 | 479.5 | 5.03× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,606.0 | 518.0 | 5.03× faster |
| matmul | 3 elements | 829.9 | 164.9 | 5.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,506.5 | 498.0 | 5.03× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 1,883.1 | 373.9 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,039.0 | 206.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,077.5 | 1,204.5 | 5.05× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,735.5 | 542.0 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,877.0 | 569.5 | 5.05× faster |
| 2D vector addition | existing row, tuple as left operand | 762.0 | 150.7 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,708.0 | 535.5 | 5.06× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,436.5 | 481.5 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 785.8 | 155.2 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,972.0 | 1,179.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,774.0 | 546.5 | 5.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,199.4 | 630.2 | 5.08× faster |
| 2D vector addition | existing row, tuple as right operand | 756.1 | 148.9 | 5.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,731.6 | 1,128.5 | 5.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 765.8 | 150.6 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,581.5 | 507.5 | 5.09× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 735.3 | 144.5 | 5.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,861.5 | 562.0 | 5.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,599.5 | 510.5 | 5.09× faster |
| unique: return index | 512 elements | 15,159.8 | 2,976.0 | 5.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,639.5 | 518.0 | 5.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,563.0 | 502.5 | 5.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,804.0 | 549.5 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,680.5 | 525.0 | 5.11× faster |
| array split | 3 elements | 4,950.4 | 969.2 | 5.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,570.5 | 503.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 10,798.0 | 2,112.0 | 5.11× faster |
| 3D vector addition | existing row, tuple as left operand | 792.3 | 154.8 | 5.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,255.3 | 635.5 | 5.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 777.5 | 151.6 | 5.13× faster |
| 3D vector subtraction | existing row, tuple as right operand | 780.3 | 152.1 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,077.5 | 1,184.0 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,208.5 | 1,014.5 | 5.13× faster |
| deg2rad | 1,024 elements | 1,804.7 | 351.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,373.5 | 1,041.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,766.0 | 1,117.0 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,205.5 | 233.5 | 5.16× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,920.9 | 565.1 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,626.0 | 508.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,706.0 | 523.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,565.5 | 1,074.5 | 5.18× faster |
| meshgrid | two 3-element vectors | 10,096.7 | 1,949.3 | 5.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,544.0 | 491.0 | 5.18× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.5 | 520.5 | 5.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,963.5 | 570.5 | 5.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,814.2 | 1,696.5 | 5.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,390.6 | 5,265.2 | 5.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,366.5 | 7,949.5 | 5.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 807.3 | 155.1 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,496.0 | 1,055.5 | 5.21× faster |
| Array method: mean | 1,024 elements | 2,274.8 | 436.8 | 5.21× faster |
| zeros like: dtype=bool | 8 elements | 1,057.4 | 203.0 | 5.21× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 771.6 | 147.9 | 5.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,685.5 | 513.0 | 5.23× faster |
| 3D vector addition | existing row, tuple as right operand | 791.0 | 151.1 | 5.23× faster |
| radians | 1,024 elements | 1,818.9 | 347.4 | 5.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,565.5 | 489.5 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,981.5 | 1,139.5 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,740.5 | 522.0 | 5.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 803.8 | 153.1 | 5.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,605.5 | 495.5 | 5.26× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,320.0 | 4,623.0 | 5.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,628.0 | 499.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,449.5 | 460.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,618.5 | 491.0 | 5.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,393.2 | 261.0 | 5.34× faster |
| std | 1,024 elements | 10,577.5 | 1,980.4 | 5.34× faster |
| sinh | 1,024 elements | 13,886.3 | 2,591.3 | 5.36× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,498.0 | 466.0 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,706.5 | 504.0 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,623.5 | 488.5 | 5.37× faster |
| in-place right shift | 3 elements | 2,573.5 | 479.0 | 5.37× faster |
| arctan2 | 1,024 elements | 16,698.9 | 3,103.6 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,975.0 | 1,108.5 | 5.39× faster |
| searchsorted | 3 elements | 901.5 | 167.2 | 5.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,497.0 | 460.0 | 5.43× faster |
| Array method: sum | 3 elements | 565.4 | 104.1 | 5.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,476.5 | 455.5 | 5.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,534.0 | 465.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,234.0 | 959.5 | 5.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,671.5 | 489.5 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,825.5 | 517.0 | 5.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,854.5 | 522.0 | 5.47× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,602.0 | 474.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,790.5 | 507.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,914.5 | 529.0 | 5.51× faster |
| in-place right shift | 1,024 elements | 3,530.5 | 639.5 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,350.0 | 968.5 | 5.52× faster |
| zeros like: dtype=bool | 512 elements | 1,106.7 | 200.2 | 5.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,967.0 | 534.5 | 5.55× faster |
| argmax | 3 elements | 862.3 | 155.2 | 5.56× faster |
| argmin | 3 elements | 862.1 | 154.8 | 5.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,932.0 | 705.7 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,774.5 | 497.5 | 5.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,472.7 | 442.9 | 5.58× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,820.9 | 504.7 | 5.59× faster |
| argsort | 3 elements, non-monotonic | 1,132.4 | 202.0 | 5.61× faster |
| around | 3 elements | 971.7 | 173.0 | 5.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,849.5 | 7,272.0 | 5.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,661.5 | 471.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,871.5 | 505.5 | 5.68× faster |
| zeros like: dtype=int | 8 elements | 1,064.6 | 187.4 | 5.68× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,274.0 | 751.9 | 5.68× faster |
| integer operator.matmul | 3 elements, int64 | 814.1 | 142.8 | 5.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,071.2 | 3,694.8 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,833.0 | 494.0 | 5.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,894.5 | 502.5 | 5.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,774.0 | 481.5 | 5.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,135.0 | 11,759.3 | 5.79× faster |
| operator.matmul | 3 elements | 768.5 | 132.6 | 5.80× faster |
| zeros like: dtype=float | 8 elements | 1,074.6 | 184.9 | 5.81× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,760.5 | 474.5 | 5.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,885.5 | 11,816.8 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,392.0 | 921.0 | 5.85× faster |
| inner | 3 elements | 695.6 | 118.7 | 5.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,961.0 | 504.5 | 5.87× faster |
| isclose | 1,024 elements | 16,562.6 | 2,817.6 | 5.88× faster |
| zeros like: dtype=float | 512 elements | 1,289.3 | 219.3 | 5.88× faster |
| interp.periodic | 3 elements | 8,873.8 | 1,506.0 | 5.89× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,731.5 | 462.5 | 5.91× faster |
| Arguments: interp period | 8 elements | 9,672.3 | 1,636.5 | 5.91× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,631.0 | 443.0 | 5.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 895.3 | 150.7 | 5.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,371.5 | 2,584.5 | 5.95× faster |
| zeros like: dtype=int | 512 elements | 1,287.5 | 215.8 | 5.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,727.5 | 454.5 | 6.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,061.4 | 1,008.5 | 6.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,648.5 | 440.0 | 6.02× faster |
| Array method: all | 3 elements | 1,071.5 | 176.8 | 6.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,621.5 | 432.5 | 6.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,566.0 | 1,083.0 | 6.06× faster |
| Array method: mean | 3 elements | 1,850.2 | 304.7 | 6.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,712.0 | 445.0 | 6.09× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 72.8 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,311.0 | 867.5 | 6.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,948.6 | 806.3 | 6.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,783.3 | 10,036.9 | 6.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,663.7 | 1,404.4 | 6.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,258.7 | 3,250.8 | 6.23× faster |
| hstack | 3 elements | 1,282.1 | 205.2 | 6.25× faster |
| tile | 1,024 elements | 2,728.6 | 432.7 | 6.31× faster |
| ptp | 3 elements | 1,950.7 | 307.0 | 6.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,259.4 | 2,083.8 | 6.36× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,611.8 | 3,867.6 | 6.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,385.0 | 2,073.0 | 6.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,553.6 | 9,915.8 | 6.51× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,102.0 | 476.2 | 6.51× faster |
| ones like | 3 elements | 1,058.0 | 162.2 | 6.52× faster |
| sum | 1,024 elements | 1,608.0 | 243.9 | 6.59× faster |
| zeros like | 1,024 elements | 1,225.9 | 181.3 | 6.76× faster |
| Output reuse: all | 512 × 3, float64 | 8,527.2 | 1,258.6 | 6.78× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,923.5 | 5,447.7 | 6.78× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,734.8 | 249.5 | 6.95× faster |
| cumsum | 3 elements | 1,262.6 | 181.1 | 6.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,805.9 | 972.2 | 7.00× faster |
| isneginf | 3 elements | 1,208.1 | 172.3 | 7.01× faster |
| random.uniform | 3 elements | 1,738.6 | 245.9 | 7.07× faster |
| in-place bitwise and | 1,024 elements | 2,903.0 | 410.0 | 7.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,045.0 | 1,697.5 | 7.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,901.0 | 267.4 | 7.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,515.3 | 629.5 | 7.17× faster |
| allclose | 1,024 elements | 18,899.5 | 2,625.3 | 7.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,570.0 | 354.0 | 7.26× faster |
| indices | 2 × 2 | 2,253.8 | 310.1 | 7.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,540.5 | 349.5 | 7.27× faster |
| in-place bitwise or | 1,024 elements | 3,332.0 | 456.5 | 7.30× faster |
| Output reuse: sum | 8 × 3, float64 | 1,980.3 | 270.3 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,321.0 | 589.0 | 7.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,246.2 | 1,259.5 | 7.34× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,799.3 | 243.9 | 7.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,385.0 | 323.0 | 7.38× faster |
| ones | 3 elements | 795.1 | 107.5 | 7.40× faster |
| Output reuse: amin | 512 × 3, float64 | 18,952.1 | 2,552.2 | 7.43× faster |
| round | 3 elements | 967.6 | 129.9 | 7.45× faster |
| linspace | 1,024 elements | 5,588.2 | 749.4 | 7.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 34,597.6 | 4,549.5 | 7.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,762.7 | 620.8 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,515.5 | 587.5 | 7.69× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,364.8 | 177.0 | 7.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,435.0 | 574.5 | 7.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,680.5 | 345.5 | 7.76× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,604.1 | 206.5 | 7.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,703.5 | 604.4 | 7.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,580.5 | 331.0 | 7.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,679.0 | 727.5 | 7.81× faster |
| Output reuse: prod | 8 × 3, float64 | 1,883.6 | 239.9 | 7.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,491.5 | 315.0 | 7.91× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,684.2 | 591.9 | 7.91× faster |
| dot | 3 elements | 548.6 | 69.3 | 7.92× faster |
| mean | 1,024 elements | 2,502.5 | 316.0 | 7.92× faster |
| 3D vector dot product | pre-existing rows | 551.3 | 69.3 | 7.96× faster |
| 2D vector dot product | pre-existing rows | 550.6 | 69.2 | 7.96× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,935.2 | 242.6 | 7.98× faster |
| linspace: dtype=int64 | 8 samples | 6,135.5 | 767.3 | 8.00× faster |
| in-place bitwise or | 3 elements | 1,172.0 | 146.0 | 8.03× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,698.9 | 210.3 | 8.08× faster |
| diagflat | 32 elements | 4,338.2 | 536.2 | 8.09× faster |
| any | 3 elements | 1,741.8 | 215.0 | 8.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,041.3 | 2,473.1 | 8.10× faster |
| zeros like | 3 elements | 922.9 | 113.7 | 8.12× faster |
| nansum | 1,024 elements, finite/NaN | 7,195.1 | 876.7 | 8.21× faster |
| clip | 3 elements | 1,844.9 | 224.1 | 8.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,731.0 | 1,910.0 | 8.24× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,791.3 | 3,976.5 | 8.25× faster |
| Output reuse: amin | 8 × 3, float64 | 2,187.9 | 265.1 | 8.25× faster |
| Output reuse: amax | 8 × 3, float64 | 2,178.7 | 263.5 | 8.27× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,550.2 | 1,033.6 | 8.27× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,685.0 | 324.5 | 8.27× faster |
| Arguments: unique options | 512 elements | 32,448.6 | 3,865.4 | 8.39× faster |
| Arguments: prod dtype | 8 × 3, float64 | 4,455.9 | 530.3 | 8.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,997.4 | 594.3 | 8.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,532.5 | 418.5 | 8.44× faster |
| Output reuse: all | 8 × 3, float64 | 2,056.4 | 243.4 | 8.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,511.0 | 1,833.5 | 8.46× faster |
| Arguments: index range | 8 × 3, float64 | 5,337.0 | 628.8 | 8.49× faster |
| Output reuse: any | 8 × 3, float64 | 1,995.3 | 234.8 | 8.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,462.0 | 289.5 | 8.50× faster |
| prod | 3 elements | 1,317.6 | 153.8 | 8.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,612.0 | 304.5 | 8.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,544.5 | 1,810.0 | 8.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,622.5 | 3,298.5 | 8.68× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,828.5 | 324.5 | 8.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,592.5 | 1,783.5 | 8.74× faster |
| Output reuse: prod | 512 × 3, float64 | 8,675.1 | 990.4 | 8.76× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,320.5 | 3,444.0 | 8.80× faster |
| diagflat | 3 elements | 3,847.4 | 437.0 | 8.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,402.0 | 1,744.0 | 8.83× faster |
| unique: return index | 8 elements | 4,880.6 | 551.2 | 8.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,634.2 | 184.0 | 8.88× faster |
| Output reuse: amax | 512 × 3, float64 | 18,915.8 | 2,127.2 | 8.89× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,589.5 | 289.0 | 8.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,765.0 | 308.0 | 8.98× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,211.8 | 576.9 | 9.03× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,215.2 | 567.3 | 9.19× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,624.8 | 176.3 | 9.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,269.0 | 1,650.0 | 9.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,051.2 | 2,152.9 | 9.31× faster |
| 2D vector squared length | pre-existing rows | 595.7 | 63.9 | 9.32× faster |
| 3D vector squared length | pre-existing rows | 597.9 | 63.8 | 9.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,622.5 | 278.5 | 9.42× faster |
| squared length | 3 elements | 601.7 | 63.8 | 9.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,174.5 | 547.8 | 9.45× faster |
| isposinf | 3 elements | 1,582.7 | 167.0 | 9.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,908.3 | 2,304.5 | 9.51× faster |
| Arguments: argsort descending | 8 × 3, float64 | 3,785.5 | 396.9 | 9.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,439.5 | 2,233.9 | 9.60× faster |
| any | 1,024 elements | 2,064.9 | 215.0 | 9.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,144.5 | 2,198.9 | 9.62× faster |
| cumprod | 3 elements | 1,316.3 | 134.3 | 9.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 4,425.2 | 449.8 | 9.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,120.5 | 316.5 | 9.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 5,276.1 | 534.2 | 9.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,761.6 | 177.9 | 9.90× faster |
| linalg.det | 3 × 3 | 2,635.2 | 264.7 | 9.96× faster |
| linspace: dtype=float64 | 8 samples | 5,220.4 | 514.3 | 10.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 2,973.5 | 287.3 | 10.35× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,944.0 | 187.1 | 10.39× faster |
| linspace: dtype=bool | 8 samples | 5,677.5 | 545.8 | 10.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 3,092.2 | 294.1 | 10.51× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,077.1 | 194.6 | 10.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 3,070.3 | 281.8 | 10.90× faster |
| determinant | 3 × 3 | 3,253.7 | 296.0 | 10.99× faster |
| amax | 3 elements | 1,245.6 | 111.0 | 11.22× faster |
| amin | 3 elements | 1,282.0 | 112.3 | 11.42× faster |
| sum | 3 elements | 1,308.6 | 114.6 | 11.42× faster |
| linspace: endpoint=False | 8 samples | 4,438.4 | 386.8 | 11.47× faster |
| mean | 3 elements | 2,143.4 | 186.4 | 11.50× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,100.8 | 268.8 | 11.54× faster |
| linspace: retstep=True | 8 samples | 4,860.3 | 415.9 | 11.69× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,194.0 | 268.9 | 11.88× faster |
| tile | 3 elements | 2,282.5 | 191.7 | 11.91× faster |
| nansum | 3 elements, finite/NaN | 3,518.5 | 292.7 | 12.02× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,850.5 | 2,445.0 | 12.21× faster |
| roll | 1,024 elements | 6,042.2 | 491.3 | 12.30× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,275.0 | 346.8 | 12.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,418.5 | 195.6 | 12.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,264.0 | 342.3 | 12.46× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,115.8 | 21,562.2 | 12.67× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 6,888.1 | 541.1 | 12.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,983.5 | 2,182.5 | 12.82× faster |
| Output reuse: any | 512 × 3, float64 | 7,690.8 | 593.0 | 12.97× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,288.2 | 252.9 | 13.00× faster |
| unique: axis=0, return counts | 512 × 2 | 195,910.7 | 14,964.6 | 13.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 12,059.9 | 910.0 | 13.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,692.5 | 1,021.0 | 13.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,745.5 | 1,321.3 | 13.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,559.0 | 984.0 | 13.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,629.5 | 988.5 | 13.79× faster |
| unique: axis=0, return index | 512 × 2 | 206,247.8 | 14,862.1 | 13.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,032.7 | 218.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,729.0 | 1,048.0 | 14.05× faster |
| argwhere | 3 elements | 2,048.1 | 144.8 | 14.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,474.0 | 951.0 | 14.17× faster |
| 3D vector squared distance | pre-existing rows | 1,074.8 | 75.8 | 14.18× faster |
| random.randint | 3 elements | 4,056.3 | 284.9 | 14.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,736.8 | 4,265.0 | 14.24× faster |
| linalg.norm | 3 elements | 1,170.7 | 80.9 | 14.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,683.5 | 1,014.0 | 14.48× faster |
| Arguments: sort descending | 8 × 3, float64 | 5,891.2 | 405.4 | 14.53× faster |
| squared distance | 3 elements | 1,069.2 | 73.4 | 14.57× faster |
| 2D vector squared distance | pre-existing rows | 1,066.7 | 72.3 | 14.75× faster |
| all | 3 elements | 1,842.8 | 124.9 | 14.75× faster |
| 3D vector length (norm) | pre-existing rows | 1,202.3 | 80.9 | 14.86× faster |
| roll | 3 elements | 5,434.5 | 365.5 | 14.87× faster |
| unravel index | 1,024 elements | 15,545.9 | 1,042.0 | 14.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,100.6 | 15,354.6 | 14.92× faster |
| 2D vector length (norm) | pre-existing rows | 1,204.3 | 80.2 | 15.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,875.8 | 4,053.7 | 15.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,515.5 | 952.5 | 15.24× faster |
| 3D vector distance | pre-existing rows | 1,788.8 | 116.1 | 15.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,512.1 | 4,110.1 | 15.45× faster |
| 2D vector distance | pre-existing rows | 1,808.6 | 116.0 | 15.59× faster |
| distance | 3 elements | 1,808.4 | 115.7 | 15.63× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,770.2 | 4,079.0 | 15.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,738.5 | 937.5 | 15.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,269.6 | 4,072.5 | 15.78× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,682.3 | 169.6 | 15.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,410.2 | 4,007.7 | 15.82× faster |
| Output reuse: mean | 8 × 3, float64 | 4,337.1 | 272.7 | 15.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,316.6 | 4,027.0 | 15.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,367.5 | 330.0 | 16.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 5,759.1 | 349.1 | 16.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,894.8 | 3,612.8 | 17.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,107.0 | 764.0 | 17.16× faster |
| nanmin | 3 elements, finite/NaN | 2,384.8 | 138.9 | 17.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,995.1 | 3,597.6 | 17.23× faster |
| normalize | 3 elements | 2,038.7 | 117.9 | 17.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,800.0 | 738.5 | 17.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,312.5 | 305.5 | 17.39× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,985.6 | 3,550.2 | 17.46× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,250.8 | 3,545.7 | 17.56× faster |
| nanmax | 3 elements, finite/NaN | 2,427.7 | 136.9 | 17.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,271.0 | 747.0 | 17.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,677.5 | 706.0 | 17.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,064.8 | 281.8 | 17.97× faster |
| Output reuse: var | 8 × 3, float64 | 10,565.1 | 583.8 | 18.10× faster |
| 2D vector normalization | pre-existing rows | 2,150.2 | 117.7 | 18.27× faster |
| linspace | 3 elements | 4,606.0 | 248.4 | 18.54× faster |
| unique: return counts | 8 elements | 9,249.0 | 495.5 | 18.67× faster |
| 3D vector normalization | pre-existing rows | 2,213.7 | 118.0 | 18.76× faster |
| Output reuse: std | 8 × 3, float64 | 11,039.8 | 574.6 | 19.21× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 76,582.7 | 3,975.7 | 19.26× faster |
| Arguments: unique equal nan | 8 elements | 8,973.7 | 465.7 | 19.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,262.5 | 740.0 | 19.27× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,746.3 | 816.1 | 19.29× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,643.4 | 188.3 | 19.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,261.5 | 733.5 | 19.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,087.5 | 706.0 | 19.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,967.5 | 686.5 | 20.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,459.9 | 2,910.7 | 20.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,974.1 | 810.8 | 23.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,311.5 | 513.0 | 24.00× faster |
| Array protocol: contains | 3 int64 elements | 1,569.2 | 65.1 | 24.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,128.5 | 502.5 | 24.14× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,074.0 | 490.5 | 24.62× faster |
| Arguments: unique options | 8 elements | 18,918.0 | 761.3 | 24.85× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,762.3 | 424.8 | 25.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,995.5 | 507.5 | 25.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,876.5 | 463.0 | 25.65× faster |
| isclose | 3 elements | 13,312.9 | 504.5 | 26.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,560.0 | 468.5 | 26.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,496.5 | 491.0 | 27.49× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,219.6 | 2,091.9 | 27.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,277.2 | 2,069.0 | 28.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,835.7 | 466.7 | 29.65× faster |
| unique | 3 elements | 7,849.0 | 263.6 | 29.78× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,149.0 | 498.5 | 30.39× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,964.0 | 491.5 | 30.45× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,952.1 | 2,000.6 | 30.47× faster |
| std | 3 elements | 9,016.9 | 283.1 | 31.85× faster |
| allclose | 3 elements | 15,026.7 | 350.2 | 42.91× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,051.6 | 879.7 | 48.94× faster |
| unique: axis=0, return index | 8 × 2 | 33,351.3 | 649.6 | 51.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,505.2 | 883.1 | 59.46× faster |
| unique: axis=0, return counts | 8 × 2 | 39,668.7 | 665.4 | 59.62× faster |
| Arguments: std dtype | 8 × 3, float64 | 25,640.1 | 429.8 | 59.66× faster |
| Arguments: var correction | 8 × 3, float64 | 26,820.4 | 447.9 | 59.88× faster |
| Arguments: std correction | 8 × 3, float64 | 26,831.2 | 436.8 | 61.43× faster |
| cross | 3 elements | 15,682.7 | 126.7 | 123.78× faster |
| 3D vector cross product | pre-existing rows | 15,551.3 | 125.6 | 123.82× faster |
| Array protocol: repr | 3 int64 elements | 19,561.5 | 99.5 | 196.60× faster |
| coplanar | 4 points | 20,021.2 | 69.4 | 288.49× faster |
| coplanar | 1,024 points | 1,180,725.8 | 2,325.6 | 507.71× faster |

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
