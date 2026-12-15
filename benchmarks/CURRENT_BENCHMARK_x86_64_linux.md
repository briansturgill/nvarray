# nvarray full benchmark (x86_64, linux)

**2026-12-15 16:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1933/1997**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **4.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.rand **NumPy wins** | 1,024 elements | 6,199.2 | 12,335.6 | 1.99× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,791.0 | 3,364.0 | 1.88× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 838.7 | 1,355.5 | 1.62× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,771.0 | 12,462.7 | 1.60× slower |
| right shift **NumPy wins** | 1,024 elements | 775.6 | 1,167.6 | 1.51× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 788.7 | 1,160.1 | 1.47× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 844.9 | 1,173.7 | 1.39× slower |
| bincount **NumPy wins** | 1,024 elements | 1,279.6 | 1,765.3 | 1.38× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,134.5 | 2,794.5 | 1.31× slower |
| divide **NumPy wins** | 1,024 elements | 955.3 | 1,235.6 | 1.29× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,846.7 | 19,118.5 | 1.29× slower |
| true divide **NumPy wins** | 1,024 elements | 1,100.5 | 1,360.6 | 1.24× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,130.2 | 14,948.1 | 1.23× slower |
| isfinite **NumPy wins** | 1,024 elements | 601.8 | 712.5 | 1.18× slower |
| vecdot **NumPy wins** | 1,024 elements | 786.5 | 926.6 | 1.18× slower |
| left shift **NumPy wins** | 1,024 elements | 685.5 | 800.0 | 1.17× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 835.6 | 962.7 | 1.15× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,507.6 | 1,736.1 | 1.15× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,007.2 | 1,158.2 | 1.15× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,419.2 | 1,628.1 | 1.15× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 512 × 3, float64 | 1,384.3 | 1,573.3 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,481.5 | 20,804.0 | 1.13× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 860.6 | 967.1 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,934.5 | 19,015.5 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,464.5 | 20,668.0 | 1.12× slower |
| Array method: tolist **NumPy wins** | 3 elements | 126.5 | 140.5 | 1.11× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 600.3 | 665.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,119.5 | 28,954.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,099.0 | 18,952.0 | 1.11× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 846.2 | 935.0 | 1.10× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,082.8 | 2,297.4 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,179.0 | 28,701.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,039.0 | 18,486.5 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,026.0 | 18,461.5 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,925.5 | 29,190.5 | 1.08× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 517.8 | 561.2 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 734.8 | 793.9 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.6 | 89.1 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,728.0 | 19,055.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 88.8 | 1.07× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,665.6 | 14,615.3 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,748.5 | 18,923.0 | 1.07× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,214.7 | 68,313.0 | 1.06× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,136.4 | 68,172.5 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,834.0 | 21,021.0 | 1.06× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 628.6 | 665.6 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,749.5 | 20,816.5 | 1.05× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,430.3 | 1,496.2 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,537.5 | 28,757.0 | 1.04× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 522.1 | 545.0 | 1.04× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 634.2 | 658.9 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.6 | 85.4 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,088.5 | 8,342.9 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,078.1 | 8,327.6 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 82.7 | 85.0 | 1.03× slower |
| divmod **NumPy wins** | 1,024 elements | 10,175.0 | 10,376.9 | 1.02× slower |
| subtract **NumPy wins** | 1,024 elements | 909.3 | 923.8 | 1.02× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 649.9 | 658.8 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 519.6 | 525.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.4 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,223.0 | 18,407.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,329.5 | 18,438.5 | 1.01× slower |
| logical not **NumPy wins** | 1,024 elements | 1,091.1 | 1,097.3 | 1.01× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,152.4 | 1,158.3 | 1.01× slower |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,888.4 | 68,206.0 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,823.1 | 68,104.6 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.6 | 47.1 | 1.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 680.4 | 671.2 | 1.01× faster |
| integer less | 1,024 elements, int64 | 675.2 | 665.4 | 1.01× faster |
| integer greater | 1,024 elements, int64 | 675.9 | 664.9 | 1.02× faster |
| Output reuse: arcsin | 8 × 3, float64 | 537.8 | 527.1 | 1.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,946.5 | 4,841.0 | 1.02× faster |
| integer less equal | 1,024 elements, int64 | 679.5 | 665.0 | 1.02× faster |
| power | 1,024 elements | 16,803.2 | 16,426.1 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,700.6 | 22,179.2 | 1.02× faster |
| pow | 1,024 elements | 16,807.1 | 16,409.0 | 1.02× faster |
| Array method: astype | 1,024 elements | 785.2 | 762.9 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,078.4 | 24,360.3 | 1.03× faster |
| integer greater equal | 1,024 elements, int64 | 683.8 | 664.1 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,556.5 | 17,002.0 | 1.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,049.2 | 1,014.3 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,433.6 | 8,122.1 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,425.6 | 8,113.1 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,879.3 | 60,545.7 | 1.04× faster |
| fmin.different | 1,024 elements | 700.4 | 673.2 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,493.4 | 8,122.8 | 1.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,257.5 | 2,153.0 | 1.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,951.5 | 3,731.3 | 1.06× faster |
| unique | 1,024 elements | 10,155.9 | 9,572.3 | 1.06× faster |
| Output reuse: expm1 | 8 × 3, float64 | 562.1 | 528.2 | 1.06× faster |
| Output reuse: log2 | 8 × 3, float64 | 569.1 | 532.3 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 705.7 | 659.2 | 1.07× faster |
| Output reuse: sign | 512 × 3, float64 | 1,645.8 | 1,535.8 | 1.07× faster |
| Output reuse: log1p | 8 × 3, float64 | 584.2 | 544.5 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,516.0 | 20,030.5 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 213.0 | 198.0 | 1.08× faster |
| Output reuse: trunc | 512 × 3, float64 | 772.0 | 717.2 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 709.5 | 659.0 | 1.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 709.9 | 659.0 | 1.08× faster |
| fmin | 1,024 elements | 776.5 | 720.4 | 1.08× faster |
| trunc | 1,024 elements | 641.2 | 594.3 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,005.0 | 25,956.0 | 1.08× faster |
| in-place mod | 1,024 elements | 9,117.5 | 8,418.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,511.0 | 64,828.9 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,706.1 | 2,484.0 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.9 | 127.1 | 1.09× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,392.4 | 2,174.4 | 1.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,363.0 | 4,873.5 | 1.10× faster |
| integer operator.greater | 1,024 elements, int64 | 725.2 | 658.5 | 1.10× faster |
| Output reuse: less equal | 512 × 3, float64 | 851.2 | 770.2 | 1.11× faster |
| normalize | 1,024 elements | 2,820.0 | 2,551.6 | 1.11× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,236.4 | 1,117.4 | 1.11× faster |
| Array method: transpose | 1,024 elements | 238.0 | 214.5 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,610.0 | 3,247.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 286.9 | 257.7 | 1.11× faster |
| Array method: transpose | 3 elements | 238.2 | 213.4 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 656.6 | 586.0 | 1.12× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,132.6 | 16,119.1 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 139.2 | 123.4 | 1.13× faster |
| power | 3 elements | 424.8 | 374.3 | 1.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,566.5 | 3,141.0 | 1.14× faster |
| pow | 3 elements | 427.1 | 374.4 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 863.0 | 755.5 | 1.14× faster |
| around.decimals | 1,024 elements | 3,547.2 | 3,099.3 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 141.1 | 123.0 | 1.15× faster |
| round.decimals | 1,024 elements | 3,609.4 | 3,144.3 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 612.2 | 533.1 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.9 | 119.9 | 1.15× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,238.6 | 15,743.9 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,254.5 | 2,794.5 | 1.16× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 908.0 | 779.5 | 1.16× faster |
| logical and | 1,024 elements | 1,622.2 | 1,387.8 | 1.17× faster |
| fmax | 1,024 elements | 743.7 | 636.0 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 143.6 | 122.5 | 1.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,604.0 | 3,057.5 | 1.18× faster |
| Output reuse: signbit | 512 × 3, float64 | 615.9 | 522.1 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,210.5 | 5,258.0 | 1.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.5 | 4,815.5 | 1.18× faster |
| isinf | 1,024 elements | 588.6 | 497.1 | 1.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,739.0 | 4,844.0 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,604.3 | 1,352.8 | 1.19× faster |
| remainder | 3 elements | 401.5 | 338.3 | 1.19× faster |
| mod | 3 elements | 401.9 | 338.4 | 1.19× faster |
| floor divide | 1,024 elements | 9,110.5 | 7,643.4 | 1.19× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,140.1 | 1,794.7 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,229.5 | 6,883.5 | 1.20× faster |
| trunc | 3 elements | 375.3 | 313.5 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.0 | 146.1 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 414.5 | 345.9 | 1.20× faster |
| sign | 1,024 elements | 1,204.4 | 1,004.3 | 1.20× faster |
| interp | 1,024 elements | 7,321.8 | 6,104.3 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,033.8 | 8,364.3 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,851.5 | 3,202.5 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,173.5 | 5,113.5 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,797.5 | 3,142.5 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,160.1 | 8,393.2 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.5 | 88.5 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 496.6 | 406.6 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,548.5 | 6,994.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,908.0 | 3,180.5 | 1.23× faster |
| ceil | 1,024 elements | 692.7 | 562.0 | 1.23× faster |
| less equal | 1,024 elements | 555.9 | 451.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 801.1 | 648.5 | 1.24× faster |
| logical xor | 1,024 elements | 1,615.5 | 1,304.9 | 1.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,282.5 | 16,295.4 | 1.24× faster |
| square | 3 elements | 371.3 | 297.8 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,100.0 | 2,484.3 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,785.0 | 3,031.0 | 1.25× faster |
| less | 1,024 elements | 570.3 | 452.7 | 1.26× faster |
| Output reuse: negative | 512 × 3, float64 | 695.9 | 551.3 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,847.3 | 51,277.4 | 1.26× faster |
| maximum | 1,024 elements | 725.4 | 573.6 | 1.26× faster |
| minimum | 1,024 elements | 727.3 | 573.7 | 1.27× faster |
| equal | 1,024 elements | 574.4 | 453.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,888.0 | 3,055.5 | 1.27× faster |
| isnan | 1,024 elements | 566.5 | 444.1 | 1.28× faster |
| square | 1,024 elements | 618.1 | 483.8 | 1.28× faster |
| greater | 1,024 elements | 576.6 | 449.6 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,584.9 | 9,811.8 | 1.28× faster |
| count nonzero | 1,024 elements | 785.9 | 612.3 | 1.28× faster |
| Output reuse: invert | 512 × 3, int64 | 707.1 | 550.3 | 1.28× faster |
| Output reuse: square | 8 × 3, float64 | 400.2 | 311.3 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,409.8 | 45,330.9 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,762.9 | 9,858.5 | 1.29× faster |
| Output reuse: trunc | 8 × 3, float64 | 399.8 | 308.1 | 1.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.3 | 267.3 | 1.30× faster |
| greater equal | 1,024 elements | 580.5 | 445.2 | 1.30× faster |
| Array method: tolist | 1,024 elements | 18,265.9 | 13,956.4 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,779.7 | 9,759.8 | 1.31× faster |
| Output reuse: rint | 512 × 3, float64 | 773.0 | 587.2 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,335.3 | 1,011.8 | 1.32× faster |
| add | 1,024 elements | 746.5 | 564.9 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,289.5 | 6,271.0 | 1.32× faster |
| bitwise and | 1,024 elements | 715.1 | 540.8 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 919.0 | 694.5 | 1.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,143.5 | 2,375.5 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,940.0 | 2,977.0 | 1.32× faster |
| Output reuse: square | 512 × 3, float64 | 783.6 | 590.2 | 1.33× faster |
| signbit | 1,024 elements | 536.0 | 402.1 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,243.5 | 6,159.5 | 1.34× faster |
| not equal | 1,024 elements | 602.8 | 449.3 | 1.34× faster |
| integer true divide | 1,024 elements, int64 | 2,406.8 | 1,792.9 | 1.34× faster |
| integer divide | 1,024 elements, int64 | 2,415.0 | 1,796.2 | 1.34× faster |
| Array method: reshape | 1,024 elements | 208.5 | 155.0 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 785.9 | 584.1 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 910.5 | 675.5 | 1.35× faster |
| rint | 1,024 elements | 626.8 | 464.6 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 790.5 | 585.0 | 1.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 717.1 | 529.6 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.5 | 116.3 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.7 | 116.8 | 1.36× faster |
| floor divide | 3 elements | 423.8 | 311.9 | 1.36× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 728.6 | 534.3 | 1.36× faster |
| multiply | 1,024 elements | 767.5 | 562.5 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,692.5 | 1,240.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 1,421.6 | 1,040.7 | 1.37× faster |
| sqrt | 1,024 elements | 1,169.5 | 854.7 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,477.7 | 1,074.5 | 1.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,250.4 | 905.9 | 1.38× faster |
| random.randint | 1,024 elements | 11,394.1 | 8,191.6 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,175.0 | 15,223.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,940.5 | 2,829.5 | 1.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,483.2 | 1,781.5 | 1.39× faster |
| Output reuse: arccos | 8 × 3, float64 | 541.9 | 388.7 | 1.39× faster |
| squeeze | 1 × 3 | 280.4 | 200.8 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,725.5 | 6,242.5 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,391.0 | 15,281.5 | 1.40× faster |
| operator.floordiv | 1,024 elements | 8,352.3 | 5,941.5 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,676.0 | 15,400.5 | 1.41× faster |
| integer abs | 1,024 elements, int64 | 629.8 | 446.9 | 1.41× faster |
| integer absolute | 1,024 elements, int64 | 629.7 | 446.8 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,129.5 | 2,926.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,398.9 | 5,947.6 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,077.0 | 761.5 | 1.41× faster |
| hypot | 1,024 elements | 9,127.2 | 6,444.7 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,564.0 | 3,222.5 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 965.0 | 681.0 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,392.5 | 981.5 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,581.0 | 1,114.0 | 1.42× faster |
| Array method: ravel | 1,024 elements | 139.8 | 98.5 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,978.0 | 15,479.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,694.5 | 6,119.0 | 1.42× faster |
| Output reuse: cos | 8 × 3, float64 | 544.8 | 383.4 | 1.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,903.5 | 4,857.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,097.0 | 2,877.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,711.3 | 1,201.5 | 1.42× faster |
| Array method: ravel | 3 elements | 140.0 | 98.2 | 1.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 523.1 | 365.0 | 1.43× faster |
| random.seed | seed value | 1,395.3 | 972.3 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 768.0 | 534.6 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,559.0 | 3,173.0 | 1.44× faster |
| log | 1,024 elements | 6,063.3 | 4,219.8 | 1.44× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,500.4 | 1,044.1 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 557.4 | 387.4 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,021.0 | 709.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,493.0 | 3,121.5 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 238.3 | 165.3 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,684.5 | 2,554.0 | 1.44× faster |
| interp.periodic | 1,024 elements | 38,330.8 | 26,533.9 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,766.5 | 2,602.0 | 1.45× faster |
| Output reuse: sin | 8 × 3, float64 | 553.9 | 382.3 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,782.5 | 14,337.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,080.5 | 4,878.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,088.5 | 2,127.5 | 1.45× faster |
| integer operator.negative | 1,024 elements, int64 | 562.8 | 385.9 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,220.5 | 14,547.5 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,183.4 | 810.3 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,417.0 | 969.5 | 1.46× faster |
| floor | 1,024 elements | 611.3 | 417.9 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 562.1 | 383.9 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,558.0 | 1,063.5 | 1.46× faster |
| frombuffer.writable | 3 elements | 241.5 | 164.8 | 1.47× faster |
| float64 | scalar 3 | 133.7 | 91.1 | 1.47× faster |
| float64 | scalar 1,024 | 134.1 | 91.3 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,190.6 | 809.5 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 843.6 | 573.1 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,462.0 | 992.5 | 1.47× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 816.1 | 553.4 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,344.5 | 11,752.0 | 1.48× faster |
| integer maximum | 1,024 elements, int64 | 766.2 | 518.8 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,684.0 | 3,171.5 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,311.6 | 6,970.8 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,757.0 | 3,213.0 | 1.48× faster |
| fromiter | 1,024 elements | 19,860.2 | 13,409.8 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,761.5 | 14,671.5 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,060.0 | 12,166.5 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,696.5 | 2,485.0 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,765.5 | 3,203.5 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,621.1 | 17,222.4 | 1.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,738.5 | 4,525.0 | 1.49× faster |
| integer multiply | 1,024 elements, int64 | 791.8 | 531.6 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,386.5 | 928.0 | 1.49× faster |
| exp | 1,024 elements | 6,019.3 | 4,027.2 | 1.49× faster |
| atleast 1d | 1,024 elements | 243.6 | 162.8 | 1.50× faster |
| iterable | 1,024 elements | 124.6 | 83.2 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,897.5 | 2,602.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,795.5 | 4,532.0 | 1.50× faster |
| sqrt out | 512 elements | 794.9 | 530.0 | 1.50× faster |
| iterable | 3 elements | 125.3 | 83.5 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,042.4 | 694.0 | 1.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 821.8 | 546.7 | 1.50× faster |
| atleast 1d | 3 elements | 243.9 | 162.2 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,049.2 | 696.7 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,110.5 | 2,064.5 | 1.51× faster |
| Arguments: take clip | 8 × 3, float64 | 984.3 | 653.1 | 1.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,934.9 | 17,181.4 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,440.0 | 12,210.0 | 1.51× faster |
| Array method: reshape | 3 elements | 208.1 | 137.6 | 1.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,419.5 | 938.5 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,431.0 | 14,803.0 | 1.52× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,747.2 | 2,472.8 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,902.5 | 11,807.5 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,616.0 | 1,065.5 | 1.52× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,269.5 | 837.0 | 1.52× faster |
| frombuffer | 1,024 elements | 248.2 | 163.5 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,861.0 | 2,541.5 | 1.52× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,815.5 | 1,190.0 | 1.53× faster |
| concatenate | 1,024 elements | 1,034.9 | 677.0 | 1.53× faster |
| frombuffer | 3 elements | 250.8 | 164.0 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.5 | 900.5 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,378.5 | 900.5 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,314.5 | 5,419.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,629.9 | 2,365.7 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,877.5 | 3,177.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,410.0 | 5,463.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,142.0 | 740.9 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,946.5 | 4,491.0 | 1.55× faster |
| concatenate | 3 elements | 577.8 | 373.4 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,646.0 | 12,041.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 468.3 | 302.4 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,129.0 | 2,659.5 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,952.7 | 17,340.6 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.8 | 300.8 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,630.0 | 1,047.5 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,153.5 | 739.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,677.5 | 1,072.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,815.5 | 12,018.5 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,335.8 | 3,402.1 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.5 | 899.0 | 1.57× faster |
| negative | 1,024 elements | 552.7 | 350.8 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,098.0 | 2,601.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,479.0 | 12,306.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,544.5 | 12,343.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.5 | 938.5 | 1.59× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 886.5 | 1.59× faster |
| Arguments: take wrap | 8 × 3, float64 | 998.1 | 628.3 | 1.59× faster |
| zeros | 1,024 elements | 285.8 | 179.9 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 779.2 | 490.1 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,619.5 | 2,895.0 | 1.60× faster |
| flip | 1,024 elements | 411.7 | 257.7 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,544.5 | 2,844.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,152.0 | 719.5 | 1.60× faster |
| Array method: flatten | 3 elements | 252.2 | 157.2 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,737.0 | 4,822.5 | 1.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 843.6 | 525.5 | 1.61× faster |
| flip | 3 elements | 417.3 | 259.8 | 1.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,441.0 | 893.5 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.5 | 720.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,152.5 | 2,572.0 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,466.0 | 907.0 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 414.1 | 255.8 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,229.4 | 1,991.2 | 1.62× faster |
| Arguments: take clip | 512 × 3, float64 | 2,448.8 | 1,507.8 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,458.0 | 896.0 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.1 | 239.2 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,226.0 | 750.0 | 1.63× faster |
| Output reuse: log | 512 × 3, float64 | 8,827.7 | 5,388.2 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,492.0 | 3,351.0 | 1.64× faster |
| nvarray | 3 elements | 170.7 | 103.8 | 1.64× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,636.0 | 993.0 | 1.65× faster |
| Output reuse: isfinite | 512 × 3, float64 | 717.1 | 435.2 | 1.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,335.0 | 2,022.5 | 1.65× faster |
| empty | 3 elements | 168.6 | 102.2 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.5 | 707.0 | 1.65× faster |
| zeros | 3 elements | 170.8 | 103.4 | 1.65× faster |
| arange | 1,024 elements | 657.0 | 397.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,171.0 | 4,906.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 933.0 | 559.5 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.0 | 716.5 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,444.0 | 2,062.5 | 1.67× faster |
| where(condition): 1d | 8 elements | 372.6 | 223.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,187.0 | 709.5 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 715.1 | 427.3 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,147.2 | 682.6 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,234.0 | 10,245.5 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,436.0 | 2,636.5 | 1.68× faster |
| Array method: min | 1,024 elements | 750.2 | 444.4 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.5 | 715.5 | 1.69× faster |
| diagonal | 1 × 3 | 608.8 | 359.5 | 1.69× faster |
| var | 1,024 elements | 10,286.4 | 6,066.8 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 702.0 | 1.70× faster |
| ndim | 1,024 elements | 179.4 | 105.7 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,155.5 | 14,230.5 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,254.0 | 13,083.5 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,283.5 | 14,850.5 | 1.70× faster |
| diagonal | 32 × 32 | 611.5 | 358.4 | 1.71× faster |
| logical or | 1,024 elements | 1,623.1 | 950.2 | 1.71× faster |
| ndim | 3 elements | 180.9 | 105.8 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.5 | 711.5 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,810.5 | 1,639.5 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,011.0 | 2,921.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,323.0 | 3,681.0 | 1.72× faster |
| array | 3 elements | 320.0 | 185.9 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,586.5 | 2,079.5 | 1.72× faster |
| copysign | 3 elements | 397.5 | 230.4 | 1.73× faster |
| take | 1,024 elements | 2,294.0 | 1,326.2 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 417.0 | 241.0 | 1.73× faster |
| Output reuse: exp | 512 × 3, float64 | 8,667.8 | 5,007.3 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,612.0 | 3,813.5 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,221.0 | 1,856.0 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.5 | 742.0 | 1.74× faster |
| Output reuse: add | 512 × 3, float64 | 1,033.2 | 594.9 | 1.74× faster |
| indices | 32 × 32 | 3,284.1 | 1,890.5 | 1.74× faster |
| Arguments: tobytes order | 512 × 3, float64 | 913.6 | 525.0 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.5 | 725.5 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,472.0 | 13,426.5 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,061.5 | 14,333.0 | 1.75× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,131.4 | 645.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,245.0 | 709.0 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 717.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,974.0 | 2,830.0 | 1.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,249.0 | 710.0 | 1.76× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,035.0 | 588.2 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,245.0 | 707.0 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,917.5 | 9,606.0 | 1.76× faster |
| fabs | 3 elements | 365.1 | 207.3 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,319.0 | 4,716.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,696.5 | 2,093.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,019.5 | 14,699.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,641.5 | 2,617.5 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 439.6 | 247.8 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,742.0 | 2,670.5 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,864.7 | 1,613.2 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,235.0 | 695.0 | 1.78× faster |
| Arguments: bincount weights | 8 elements | 500.0 | 281.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,691.5 | 2,635.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.5 | 703.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,015.0 | 2,255.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,762.0 | 2,674.5 | 1.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,535.8 | 861.9 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 616.5 | 1.78× faster |
| in-place floor divide | 1,024 elements | 2,042.0 | 1,144.5 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,015.0 | 2,250.0 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 405.5 | 227.0 | 1.79× faster |
| size | 3 elements | 218.4 | 122.2 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,042.5 | 2,261.0 | 1.79× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,228.7 | 1,245.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,374.5 | 4,678.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,991.5 | 2,229.5 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,211.5 | 12,947.5 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,221.0 | 681.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,559.5 | 2,540.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,619.5 | 2,572.5 | 1.80× faster |
| integer operator.subtract | 1,024 elements, int64 | 762.5 | 424.3 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,927.0 | 10,531.0 | 1.80× faster |
| subtract | 3 elements | 382.7 | 212.9 | 1.80× faster |
| multiply | 3 elements | 369.6 | 205.6 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.0 | 719.5 | 1.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,895.9 | 1,053.2 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,035.0 | 13,351.5 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.5 | 701.5 | 1.80× faster |
| empty like | 3 elements | 280.9 | 155.9 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,245.5 | 1,801.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 933.5 | 518.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,205.0 | 10,099.5 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,432.5 | 3,566.0 | 1.80× faster |
| size | 1,024 elements | 219.1 | 121.2 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,242.0 | 686.5 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 424.5 | 234.5 | 1.81× faster |
| bincount | 3 elements | 348.2 | 192.3 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,064.5 | 2,243.0 | 1.81× faster |
| in-place power | 1,024 elements | 859.0 | 474.0 | 1.81× faster |
| fmin | 3 elements | 429.6 | 236.4 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,478.5 | 11,808.5 | 1.82× faster |
| integer operator.add | 1,024 elements, int64 | 775.9 | 426.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,066.0 | 10,478.5 | 1.82× faster |
| Output reuse: stack | 512 × 3, float64 | 7,258.6 | 3,989.0 | 1.82× faster |
| fromiter | 3 elements | 568.3 | 312.3 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.5 | 700.0 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 988.0 | 542.5 | 1.82× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,138.0 | 1,173.5 | 1.82× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,122.7 | 2,807.9 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,381.5 | 10,073.5 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 411.5 | 225.5 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,147.4 | 628.5 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.4 | 239.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,817.0 | 1,541.5 | 1.83× faster |
| Array method: all | 1,024 elements | 1,259.8 | 689.2 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.0 | 692.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,539.5 | 3,570.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,770.0 | 1,509.0 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 2,565.9 | 1,395.3 | 1.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,827.0 | 1,536.5 | 1.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,204.5 | 1,740.4 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,033.0 | 561.0 | 1.84× faster |
| where | 1,024 elements | 1,683.0 | 913.8 | 1.84× faster |
| var | 3 elements | 8,748.6 | 4,739.0 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,040.5 | 2,187.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,057.0 | 2,736.5 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 989.1 | 535.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,259.5 | 2,303.5 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,954.5 | 2,137.5 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,323.2 | 6,656.7 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,003.0 | 2,699.5 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,294.0 | 697.5 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,077.5 | 11,886.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,021.0 | 2,702.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,941.5 | 2,119.5 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,294.0 | 695.5 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 454.2 | 244.1 | 1.86× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 415.0 | 223.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,256.0 | 1,749.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,825.0 | 2,591.5 | 1.86× faster |
| fmax | 3 elements | 438.5 | 235.4 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 607.0 | 1.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,149.6 | 615.5 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,338.5 | 9,276.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,695.0 | 11,593.5 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,843.5 | 2,053.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,287.0 | 687.5 | 1.87× faster |
| Array method: max | 1,024 elements | 750.9 | 401.1 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,423.0 | 2,362.5 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,281.5 | 684.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,558.5 | 2,433.0 | 1.87× faster |
| arcsinh | 3 elements | 401.1 | 213.9 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 422.0 | 225.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,759.5 | 2,535.5 | 1.88× faster |
| atleast 2d | 3 elements | 475.1 | 252.9 | 1.88× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,311.0 | 1,229.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,856.0 | 2,577.0 | 1.88× faster |
| searchsorted | 1,024 elements | 13,716.9 | 7,254.5 | 1.89× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 994.5 | 525.6 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,325.5 | 11,798.0 | 1.89× faster |
| empty | 1,024 elements | 220.5 | 116.3 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,799.5 | 3,058.0 | 1.90× faster |
| add | 3 elements | 395.5 | 208.4 | 1.90× faster |
| integer operator.absolute | 1,024 elements, int64 | 827.4 | 435.9 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,902.5 | 3,108.0 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 671.5 | 353.5 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,059.5 | 2,663.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,249.0 | 2,235.0 | 1.90× faster |
| invert | 1,024 elements | 565.9 | 297.0 | 1.91× faster |
| atleast 2d | 1,024 elements | 482.1 | 253.0 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,289.5 | 676.5 | 1.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 387.4 | 203.0 | 1.91× faster |
| rint | 3 elements | 360.9 | 189.1 | 1.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,200.5 | 1,676.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,194.5 | 2,719.5 | 1.91× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 680.0 | 356.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,561.0 | 817.0 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,462.5 | 763.5 | 1.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.5 | 551.5 | 1.92× faster |
| Array method: copy | 3 elements | 242.9 | 126.7 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,003.5 | 4,693.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,290.5 | 3,799.5 | 1.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.5 | 565.0 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,968.3 | 14,033.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,034.0 | 4,700.5 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,623.5 | 2,924.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,287.0 | 2,749.0 | 1.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.5 | 682.5 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,883.5 | 2,017.5 | 1.92× faster |
| operator.xor | 1,024 elements | 758.8 | 394.2 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,674.0 | 2,946.5 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,325.0 | 687.5 | 1.93× faster |
| Output reuse: radians | 8 × 3, float64 | 420.7 | 218.0 | 1.93× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 674.5 | 349.5 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,206.0 | 1,657.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,362.0 | 3,802.5 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,545.5 | 798.0 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,215.5 | 627.5 | 1.94× faster |
| sin out | 8 elements | 449.9 | 232.1 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,339.5 | 691.0 | 1.94× faster |
| Output reuse: concatenate | 8 × 3, float64 | 794.3 | 409.7 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,826.5 | 10,701.5 | 1.95× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,750.0 | 2,439.1 | 1.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.5 | 2,142.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,515.5 | 2,318.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,369.5 | 2,242.0 | 1.95× faster |
| nvarray | 1,024 elements | 329.4 | 168.9 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,890.0 | 3,019.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,371.5 | 2,239.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,126.5 | 1,599.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,477.5 | 2,289.5 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,340.5 | 2,218.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,224.0 | 2,670.0 | 1.96× faster |
| fmin.different | 3 elements | 389.7 | 199.0 | 1.96× faster |
| column stack | 1,024 elements | 2,603.0 | 1,327.8 | 1.96× faster |
| bitwise invert | 1,024 elements | 584.4 | 298.0 | 1.96× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.5 | 555.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,833.0 | 1,444.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,937.0 | 3,021.0 | 1.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,059.0 | 538.5 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,571.5 | 2,324.5 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,574.0 | 1,815.5 | 1.97× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,345.0 | 683.0 | 1.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,276.0 | 1,663.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 290.0 | 147.2 | 1.97× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.5 | 534.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,167.5 | 1,606.0 | 1.97× faster |
| expm1 | 3 elements | 377.6 | 191.4 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,075.0 | 2,571.5 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,501.0 | 2,782.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,070.5 | 10,651.5 | 1.98× faster |
| bitwise or | 1,024 elements | 711.2 | 359.4 | 1.98× faster |
| Output reuse: divide | 8 × 3, float64 | 651.7 | 329.3 | 1.98× faster |
| log1p | 3 elements | 383.3 | 193.5 | 1.98× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 543.0 | 1.98× faster |
| bitwise xor | 1,024 elements | 714.0 | 359.1 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,673.5 | 2,347.5 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,124.0 | 564.0 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,196.0 | 2,105.0 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,412.0 | 1,711.0 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,336.0 | 669.0 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,652.4 | 2,328.1 | 2.00× faster |
| logical xor | 3 elements | 383.0 | 191.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,920.0 | 960.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,353.0 | 11,174.0 | 2.00× faster |
| log10 | 3 elements | 386.4 | 193.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,352.5 | 675.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,025.0 | 1,508.5 | 2.01× faster |
| divide | 3 elements | 357.2 | 178.1 | 2.01× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,036.0 | 2,012.0 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 657.5 | 2.01× faster |
| empty like | 1,024 elements | 311.4 | 155.2 | 2.01× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.5 | 542.5 | 2.01× faster |
| abs | 1,024 elements | 593.2 | 295.4 | 2.01× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.5 | 546.5 | 2.01× faster |
| sinh | 3 elements | 424.3 | 211.1 | 2.01× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,352.0 | 672.5 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,267.5 | 1,127.5 | 2.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,063.5 | 1,521.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,231.5 | 1,604.0 | 2.01× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,053.0 | 522.5 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,421.5 | 1,697.0 | 2.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.0 | 547.5 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,139.5 | 1,554.5 | 2.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,375.5 | 1,669.0 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 661.0 | 326.8 | 2.02× faster |
| array split | 1,024 elements | 5,967.5 | 2,949.7 | 2.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.5 | 533.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,493.0 | 11,076.0 | 2.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,331.7 | 655.5 | 2.03× faster |
| arcsin | 3 elements | 372.6 | 183.3 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,370.0 | 2,149.5 | 2.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 544.5 | 2.03× faster |
| log2 | 3 elements | 376.3 | 184.9 | 2.04× faster |
| bitwise not | 1,024 elements | 604.9 | 297.2 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,382.5 | 2,643.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,305.0 | 2,603.0 | 2.04× faster |
| log | 3 elements | 372.7 | 182.7 | 2.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,039.0 | 509.0 | 2.04× faster |
| true divide | 3 elements | 372.9 | 182.6 | 2.04× faster |
| cumprod | 1,024 elements | 5,196.3 | 2,544.0 | 2.04× faster |
| arctan | 3 elements | 373.8 | 183.0 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,748.0 | 1,831.0 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 528.0 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,165.5 | 569.0 | 2.05× faster |
| logical or | 3 elements | 388.1 | 189.4 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,757.5 | 1,833.0 | 2.05× faster |
| prod | 1,024 elements | 2,353.5 | 1,146.1 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,714.0 | 1,808.0 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,984.0 | 1,451.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,481.5 | 2,663.0 | 2.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,076.1 | 1,977.2 | 2.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 754.0 | 365.7 | 2.06× faster |
| arange | 3 elements | 355.4 | 172.2 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,002.5 | 2,423.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,130.0 | 1,514.5 | 2.07× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 752.7 | 364.2 | 2.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 653.8 | 316.3 | 2.07× faster |
| nonzero | 1,024 elements | 2,890.5 | 1,397.6 | 2.07× faster |
| exp | 3 elements | 375.7 | 181.6 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.5 | 1,843.5 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,123.5 | 1,991.5 | 2.07× faster |
| Output reuse: multiply | 8 × 3, float64 | 649.4 | 313.6 | 2.07× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 754.4 | 364.2 | 2.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.5 | 569.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,201.5 | 1,544.0 | 2.07× faster |
| integer add | 1,024 elements, int64 | 729.7 | 351.8 | 2.07× faster |
| absolute | 1,024 elements | 613.3 | 295.6 | 2.07× faster |
| 3D vector subtraction | pre-existing rows | 409.7 | 197.3 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 408.4 | 196.5 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.1 | 197.7 | 2.08× faster |
| Arguments: interp period | 512 elements | 16,488.4 | 7,913.9 | 2.08× faster |
| 3D vector addition | pre-existing rows | 413.9 | 198.5 | 2.09× faster |
| 2D vector component-wise multiplication | pre-existing rows | 410.7 | 196.9 | 2.09× faster |
| integer divmod | 3 elements, int64 | 930.5 | 446.1 | 2.09× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,413.4 | 677.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,879.0 | 1,378.5 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,164.5 | 557.5 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,182.5 | 1,523.5 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.5 | 529.5 | 2.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,259.0 | 2,036.5 | 2.09× faster |
| 2D vector addition | pre-existing rows | 413.2 | 197.4 | 2.09× faster |
| Output reuse: add | 8 × 3, float64 | 666.7 | 318.5 | 2.09× faster |
| degrees | 3 elements | 338.1 | 161.5 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,202.0 | 2,007.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,524.5 | 2,159.0 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 742.5 | 353.9 | 2.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.5 | 534.5 | 2.10× faster |
| arctan2 | 3 elements | 417.2 | 198.8 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,776.5 | 846.5 | 2.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,683.0 | 1,749.5 | 2.11× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,148.6 | 1,495.6 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,182.0 | 5,784.5 | 2.11× faster |
| integer subtract | 1,024 elements, int64 | 737.1 | 350.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,364.0 | 646.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 540.5 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,426.0 | 672.6 | 2.12× faster |
| operator.divmod | 3 elements | 978.8 | 461.5 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,615.0 | 2,174.5 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,021.0 | 1,422.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.0 | 519.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,966.5 | 2,336.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,278.0 | 2,007.5 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,441.5 | 675.9 | 2.13× faster |
| deg2rad | 3 elements | 342.6 | 160.6 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,701.0 | 1,264.0 | 2.14× faster |
| split | 1,024 elements | 6,463.5 | 3,024.3 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.0 | 546.5 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,595.0 | 2,147.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,333.0 | 1,556.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,174.5 | 2,416.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 505.0 | 2.14× faster |
| rad2deg | 3 elements | 345.5 | 161.0 | 2.15× faster |
| signbit | 3 elements | 366.0 | 170.5 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,156.0 | 538.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,806.5 | 3,169.5 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,352.5 | 2,023.5 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,463.3 | 679.8 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,862.5 | 2,258.0 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 506.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,216.0 | 2,420.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,668.0 | 2,162.0 | 2.16× faster |
| argmax | 1,024 elements | 1,117.8 | 517.3 | 2.16× faster |
| radians | 3 elements | 346.6 | 160.4 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,345.5 | 622.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,789.5 | 2,213.5 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.5 | 502.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,313.0 | 605.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,272.0 | 1,968.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 418.3 | 192.3 | 2.18× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 551.5 | 2.18× faster |
| Array method: astype | 3 elements | 310.3 | 142.6 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,716.0 | 1,248.0 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.0 | 561.5 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,029.0 | 931.0 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,169.0 | 535.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,838.0 | 1,755.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,061.0 | 485.0 | 2.19× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,453.3 | 1,120.4 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,889.5 | 2,231.0 | 2.19× faster |
| Output reuse: rint | 8 × 3, float64 | 387.8 | 176.9 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 396.6 | 180.6 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,911.0 | 870.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,019.7 | 7,744.1 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,830.5 | 2,196.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,718.0 | 1,235.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.0 | 564.5 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,896.0 | 2,222.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.0 | 538.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,382.5 | 4,256.5 | 2.20× faster |
| integer remainder | 3 elements, int64 | 395.5 | 179.3 | 2.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 494.5 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,729.5 | 1,234.0 | 2.21× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.5 | 554.0 | 2.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,781.9 | 5,323.5 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,187.5 | 1,439.5 | 2.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,352.0 | 610.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,057.5 | 22,579.5 | 2.22× faster |
| copy | 3 elements | 429.1 | 193.5 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 664.7 | 299.3 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 394.7 | 177.2 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,385.5 | 4,211.5 | 2.23× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,142.5 | 961.3 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,553.5 | 2,043.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,457.5 | 22,636.0 | 2.23× faster |
| array equiv | 1,024 elements | 1,911.2 | 855.1 | 2.24× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.0 | 562.5 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,453.4 | 649.8 | 2.24× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,620.5 | 724.0 | 2.24× faster |
| isfinite | 3 elements | 379.6 | 169.4 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 486.5 | 2.24× faster |
| isnan | 3 elements | 380.4 | 169.7 | 2.24× faster |
| Output reuse: ceil | 8 × 3, float64 | 402.4 | 179.5 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,843.0 | 822.0 | 2.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,189.5 | 1,422.5 | 2.24× faster |
| isinf | 3 elements | 381.1 | 169.9 | 2.24× faster |
| Array method: copy | 1,024 elements | 428.2 | 190.8 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.5 | 533.5 | 2.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,967.8 | 2,211.2 | 2.25× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,625.0 | 2,502.5 | 2.25× faster |
| flatnonzero | 1,024 elements | 3,382.0 | 1,503.4 | 2.25× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,491.6 | 2,439.7 | 2.25× faster |
| Output reuse: signbit | 8 × 3, float64 | 394.4 | 175.2 | 2.25× faster |
| integer not equal | 3 elements, int64 | 377.6 | 167.5 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.5 | 532.0 | 2.25× faster |
| integer mod | 3 elements, int64 | 404.7 | 179.2 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.5 | 536.0 | 2.26× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 814.5 | 360.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,199.0 | 529.0 | 2.27× faster |
| array split | 3 elements | 5,193.8 | 2,290.3 | 2.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,790.0 | 1,670.0 | 2.27× faster |
| array equal | 1,024 elements | 1,666.4 | 734.2 | 2.27× faster |
| copysign | 1,024 elements | 1,265.3 | 557.4 | 2.27× faster |
| Output reuse: negative | 8 × 3, float64 | 395.9 | 174.4 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,763.0 | 1,655.0 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.0 | 578.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,795.5 | 1,226.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.5 | 523.0 | 2.28× faster |
| Output reuse: invert | 8 × 3, int64 | 387.7 | 170.0 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 4,114.6 | 1,801.5 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 638.5 | 279.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,305.0 | 8,007.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,873.0 | 1,256.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,021.0 | 2,195.5 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 396.8 | 173.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,035.0 | 8,316.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,154.0 | 504.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,873.5 | 1,690.5 | 2.29× faster |
| integer less equal | 3 elements, int64 | 377.7 | 164.8 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,819.5 | 1,666.5 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.5 | 565.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,458.5 | 10,666.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.5 | 559.0 | 2.29× faster |
| integer greater | 3 elements, int64 | 380.6 | 165.8 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,001.5 | 8,275.5 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,350.0 | 587.5 | 2.30× faster |
| integer less | 3 elements, int64 | 379.4 | 165.1 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 715.0 | 311.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,886.5 | 1,255.5 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 378.8 | 164.6 | 2.30× faster |
| integer equal | 3 elements, int64 | 377.0 | 163.8 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.0 | 568.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,168.5 | 507.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,508.0 | 1,088.0 | 2.31× faster |
| integer power | 3 elements, int64 | 375.8 | 163.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,416.0 | 1,914.0 | 2.31× faster |
| right shift | 3 elements | 391.8 | 169.8 | 2.31× faster |
| integer pow | 3 elements, int64 | 376.4 | 163.1 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 479.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,763.5 | 1,626.5 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.5 | 566.5 | 2.32× faster |
| Output reuse: isinf | 8 × 3, float64 | 414.0 | 178.5 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,714.0 | 1,601.0 | 2.32× faster |
| bitwise xor | 3 elements | 378.6 | 163.2 | 2.32× faster |
| Output reuse: isnan | 8 × 3, float64 | 412.2 | 177.6 | 2.32× faster |
| bitwise and | 3 elements | 379.8 | 163.6 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.0 | 541.0 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,971.5 | 2,139.0 | 2.32× faster |
| floor | 3 elements | 349.7 | 150.3 | 2.33× faster |
| bitwise or | 3 elements | 378.0 | 162.4 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 666.0 | 286.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,270.5 | 545.5 | 2.33× faster |
| ceil | 3 elements | 351.1 | 150.7 | 2.33× faster |
| hypot | 3 elements | 392.6 | 168.3 | 2.33× faster |
| left shift | 3 elements | 382.2 | 163.8 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,646.1 | 11,406.8 | 2.34× faster |
| sqrt out | 8 elements | 386.2 | 165.2 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,927.5 | 1,679.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 858.0 | 366.5 | 2.34× faster |
| integer absolute | 3 elements, int64 | 341.9 | 146.0 | 2.34× faster |
| integer abs | 3 elements, int64 | 343.0 | 146.4 | 2.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,819.5 | 1,629.5 | 2.34× faster |
| not equal | 3 elements | 390.6 | 166.6 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 652.0 | 278.0 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.5 | 551.0 | 2.35× faster |
| equal | 3 elements | 392.1 | 167.1 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,154.5 | 492.0 | 2.35× faster |
| copy | 1,024 elements | 661.3 | 281.7 | 2.35× faster |
| Output reuse: abs | 8 × 3, float64 | 403.1 | 171.7 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,634.0 | 7,936.0 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,046.6 | 1,721.2 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,030.5 | 1,287.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,890.0 | 10,990.0 | 2.36× faster |
| integer operator.equal | 3 elements, int64 | 405.7 | 172.2 | 2.36× faster |
| Output reuse: right shift | 8 × 3, int64 | 752.9 | 319.5 | 2.36× faster |
| Output reuse: positive | 8 × 3, float64 | 401.8 | 170.5 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,040.0 | 2,138.0 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,955.0 | 1,253.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 662.5 | 281.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,279.5 | 542.5 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.5 | 530.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,798.0 | 1,607.5 | 2.36× faster |
| less | 3 elements | 390.8 | 165.2 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.0 | 537.5 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.0 | 543.5 | 2.37× faster |
| less equal | 3 elements | 390.0 | 164.6 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,424.0 | 2,288.5 | 2.37× faster |
| greater equal | 3 elements | 391.8 | 165.1 | 2.37× faster |
| Output reuse: isfinite | 8 × 3, float64 | 437.2 | 184.1 | 2.37× faster |
| transpose | 1 × 3 | 359.2 | 151.0 | 2.38× faster |
| nonzero | 3 elements | 503.7 | 211.5 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.0 | 484.5 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 722.5 | 303.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,306.0 | 547.5 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,364.0 | 2,243.5 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,409.0 | 589.0 | 2.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 754.1 | 315.2 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 731.0 | 305.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,005.0 | 3,345.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,190.5 | 10,931.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,792.5 | 1,999.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 852.5 | 355.5 | 2.40× faster |
| squared distance | 1,024 elements | 1,818.3 | 757.7 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,334.5 | 10,554.5 | 2.40× faster |
| transpose | 16 × 64 | 361.9 | 150.7 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,815.0 | 755.5 | 2.40× faster |
| vstack | 1,024 elements | 2,339.8 | 973.2 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 398.0 | 165.3 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,807.0 | 7,394.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,018.0 | 1,251.0 | 2.41× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,338.0 | 554.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 845.0 | 350.0 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 670.0 | 277.5 | 2.41× faster |
| divmod | 3 elements | 926.4 | 382.6 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,119.0 | 3,349.0 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,363.0 | 560.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 870.0 | 357.5 | 2.43× faster |
| unravel index | 3 elements | 766.6 | 315.0 | 2.43× faster |
| shape | 3 elements | 203.0 | 83.4 | 2.43× faster |
| Output reuse: fabs | 8 × 3, float64 | 415.2 | 170.5 | 2.44× faster |
| 2D vector component-wise division | pre-existing rows | 397.7 | 163.3 | 2.44× faster |
| diff | 1,024 elements | 2,205.8 | 905.7 | 2.44× faster |
| split | 3 elements | 5,737.5 | 2,353.1 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 419.4 | 172.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,841.0 | 755.0 | 2.44× faster |
| shape | 1,024 elements | 204.1 | 83.7 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,183.0 | 485.0 | 2.44× faster |
| integer multiply | 3 elements, int64 | 376.3 | 154.2 | 2.44× faster |
| integer add | 3 elements, int64 | 377.2 | 154.4 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,407.1 | 984.9 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.0 | 470.0 | 2.44× faster |
| integer power | 1,024 elements, int64 | 2,407.3 | 984.6 | 2.44× faster |
| tan | 3 elements | 362.5 | 148.2 | 2.45× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,328.3 | 10,758.0 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 553.7 | 226.1 | 2.45× faster |
| greater | 3 elements | 405.7 | 165.6 | 2.45× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 326.5 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 892.4 | 364.1 | 2.45× faster |
| integer subtract | 3 elements, int64 | 379.4 | 154.4 | 2.46× faster |
| sin | 3 elements | 358.1 | 145.7 | 2.46× faster |
| logical and | 3 elements | 387.5 | 157.5 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,009.0 | 2,442.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,547.5 | 1,847.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,151.0 | 1,280.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,316.5 | 2,158.0 | 2.46× faster |
| result type | 1,024 elements | 183.5 | 74.4 | 2.47× faster |
| isscalar | 3 elements | 679.6 | 275.5 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 391.3 | 158.5 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 375.5 | 152.1 | 2.47× faster |
| result type | 3 elements | 183.6 | 74.2 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 834.0 | 337.0 | 2.47× faster |
| operator.floordiv | 3 elements | 429.2 | 173.3 | 2.48× faster |
| isscalar | 1,024 elements | 682.4 | 275.3 | 2.48× faster |
| interp.unordered | 3 elements | 786.0 | 317.0 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,418.5 | 975.3 | 2.48× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,139.0 | 1,264.5 | 2.48× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 785.0 | 315.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 884.0 | 355.0 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,836.5 | 1,540.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,157.0 | 9,694.5 | 2.49× faster |
| arctan | 1,024 elements | 6,206.9 | 2,490.7 | 2.49× faster |
| minimum | 3 elements | 396.6 | 159.1 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,311.5 | 526.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,333.0 | 534.5 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,639.0 | 5,063.5 | 2.50× faster |
| reshape | 1,024 elements | 625.3 | 250.3 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 838.0 | 335.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 892.0 | 356.5 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,473.2 | 987.9 | 2.50× faster |
| log1p | 1,024 elements | 8,326.9 | 3,325.7 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.5 | 562.5 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,278.0 | 509.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,227.0 | 9,657.5 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,080.1 | 828.6 | 2.51× faster |
| maximum | 3 elements | 395.4 | 157.5 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,406.5 | 9,318.5 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 689.0 | 274.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 842.5 | 335.0 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 374.1 | 148.4 | 2.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,897.5 | 3,524.2 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 837.8 | 331.1 | 2.53× faster |
| arcsin | 1,024 elements | 6,192.6 | 2,443.6 | 2.53× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,043.0 | 8,302.5 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 692.0 | 273.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,352.0 | 2,111.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,549.0 | 2,188.0 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 893.5 | 352.0 | 2.54× faster |
| random.rand | 3 elements | 513.1 | 202.0 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.0 | 523.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,330.5 | 1,700.0 | 2.55× faster |
| repeat | 1,024 elements | 2,826.4 | 1,108.6 | 2.55× faster |
| arccos | 3 elements | 354.5 | 139.0 | 2.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,333.5 | 522.5 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,349.0 | 528.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,623.0 | 9,253.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,582.5 | 2,970.0 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 400.7 | 156.8 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,331.0 | 520.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,586.5 | 2,184.5 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,394.5 | 545.0 | 2.56× faster |
| Output reuse: vecdot | 8 × 3, float64 | 966.0 | 376.6 | 2.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,573.8 | 1,392.7 | 2.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,906.7 | 742.5 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,281.0 | 1,666.5 | 2.57× faster |
| integer operator.not equal | 3 elements, int64 | 402.3 | 156.5 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,658.0 | 1,811.0 | 2.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,337.5 | 520.0 | 2.57× faster |
| operator.right shift | 3 elements | 405.6 | 157.6 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,523.0 | 2,145.5 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,365.0 | 529.5 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,659.5 | 1,418.5 | 2.58× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,312.0 | 508.5 | 2.58× faster |
| integer operator.less equal | 3 elements, int64 | 405.9 | 157.3 | 2.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,931.0 | 9,659.0 | 2.58× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 697.0 | 270.0 | 2.58× faster |
| interp | 3 elements | 787.4 | 304.6 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,261.0 | 1,261.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,272.0 | 1,651.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,389.5 | 536.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,671.5 | 2,188.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,353.0 | 1,292.0 | 2.60× faster |
| matmul | 1,024 elements | 876.6 | 337.6 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,693.0 | 2,192.5 | 2.60× faster |
| operator.xor | 3 elements | 409.8 | 157.8 | 2.60× faster |
| integer operator.greater equal | 3 elements, int64 | 407.8 | 156.9 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,789.5 | 1,841.0 | 2.60× faster |
| integer operator.less | 3 elements, int64 | 408.2 | 156.9 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,338.5 | 1,667.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,687.5 | 1,800.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,275.5 | 489.5 | 2.61× faster |
| integer operator.bitwise and | 3 elements, int64 | 408.2 | 156.6 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,311.5 | 1,652.5 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,107.5 | 6,937.0 | 2.61× faster |
| integer positive | 3 elements, int64 | 343.6 | 131.5 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 692.5 | 265.0 | 2.61× faster |
| in-place right shift | 1,024 elements | 1,331.0 | 509.0 | 2.61× faster |
| invert | 3 elements | 340.7 | 130.2 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,359.5 | 1,665.0 | 2.62× faster |
| log2 | 1,024 elements | 7,413.0 | 2,830.8 | 2.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,206.5 | 9,625.5 | 2.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,080.6 | 794.3 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,401.5 | 1,680.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,349.5 | 515.0 | 2.62× faster |
| dot | 1,024 elements | 613.6 | 234.1 | 2.62× faster |
| integer operator.bitwise or | 3 elements, int64 | 408.4 | 155.8 | 2.62× faster |
| unique: return counts | 512 elements | 12,316.6 | 4,695.1 | 2.62× faster |
| operator.left shift | 3 elements | 412.9 | 157.3 | 2.62× faster |
| integer operator.greater | 3 elements, int64 | 410.6 | 156.4 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,381.5 | 526.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 868.5 | 330.5 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,396.0 | 531.0 | 2.63× faster |
| Array method: flatten | 1,024 elements | 525.6 | 199.6 | 2.63× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,814.1 | 4,100.2 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,503.0 | 4,739.0 | 2.64× faster |
| bitwise invert | 3 elements | 342.5 | 129.8 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.0 | 547.5 | 2.64× faster |
| Arguments: index range | 512 × 3, float64 | 26,576.6 | 10,054.7 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,230.0 | 465.0 | 2.65× faster |
| Output reuse: round | 8 × 3, float64 | 971.0 | 366.8 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,472.5 | 556.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,302.0 | 491.0 | 2.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,857.1 | 4,847.9 | 2.65× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,351.5 | 509.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.0 | 538.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,169.5 | 2,700.5 | 2.65× faster |
| logical not | 3 elements | 348.1 | 131.1 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,413.0 | 1,660.5 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,631.0 | 2,118.5 | 2.66× faster |
| around.decimals | 3 elements | 2,248.9 | 845.6 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,426.5 | 1,661.0 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,229.9 | 3,461.7 | 2.67× faster |
| round.decimals | 3 elements | 2,303.5 | 863.8 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.5 | 528.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,288.0 | 2,352.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,667.0 | 1,371.5 | 2.67× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,961.5 | 7,087.5 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,654.5 | 2,112.0 | 2.68× faster |
| positive | 3 elements | 352.9 | 131.6 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,662.5 | 1,365.5 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.5 | 525.0 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,480.0 | 2,041.5 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 481.4 | 179.2 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,289.5 | 480.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,390.5 | 2,006.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,492.0 | 2,415.5 | 2.69× faster |
| Array protocol: iter | 1,024 int64 elements | 28,913.3 | 10,745.5 | 2.69× faster |
| integer minimum | 3 elements, int64 | 384.2 | 142.7 | 2.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,413.5 | 524.5 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,447.0 | 2,019.5 | 2.70× faster |
| argmin | 1,024 elements | 1,112.6 | 412.4 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.0 | 526.5 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 408.6 | 150.9 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,535.0 | 5,730.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,669.5 | 4,297.5 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,150.5 | 423.5 | 2.72× faster |
| sign | 3 elements | 354.1 | 130.3 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,537.0 | 6,817.5 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,146.5 | 1,524.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,350.5 | 496.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,245.5 | 1,558.5 | 2.72× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,475.3 | 541.4 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,304.0 | 478.5 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,391.0 | 5,641.5 | 2.73× faster |
| argwhere | 1,024 elements | 5,102.6 | 1,869.7 | 2.73× faster |
| frombuffer.offset | 3 elements | 489.7 | 179.1 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,972.5 | 6,934.0 | 2.74× faster |
| integer maximum | 3 elements, int64 | 387.3 | 141.4 | 2.74× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,951.5 | 712.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,380.5 | 1,598.0 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,339.5 | 488.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 881.0 | 321.0 | 2.74× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,459.3 | 531.3 | 2.75× faster |
| integer negative | 3 elements, int64 | 363.4 | 132.3 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,790.0 | 1,379.5 | 2.75× faster |
| fliplr | 3 elements | 345.7 | 125.8 | 2.75× faster |
| diag | 3 elements | 967.3 | 351.9 | 2.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,917.0 | 5,418.5 | 2.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,463.5 | 9,611.0 | 2.75× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.7 | 149.5 | 2.75× faster |
| bitwise not | 3 elements | 358.9 | 130.3 | 2.75× faster |
| integer operator.multiply | 3 elements, int64 | 405.4 | 147.0 | 2.76× faster |
| vstack | 3 elements | 1,741.1 | 630.7 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,392.0 | 504.0 | 2.76× faster |
| arccos | 1,024 elements | 6,339.8 | 2,290.7 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,777.5 | 1,364.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,380.5 | 498.0 | 2.77× faster |
| integer operator.add | 3 elements, int64 | 408.0 | 147.0 | 2.78× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,095.5 | 5,435.0 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.5 | 1,387.5 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,073.5 | 2,906.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.0 | 1,383.5 | 2.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,433.0 | 515.5 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,362.5 | 489.0 | 2.79× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,394.0 | 500.0 | 2.79× faster |
| fliplr | 1,024 elements | 346.2 | 124.1 | 2.79× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,485.4 | 532.0 | 2.79× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,553.8 | 3,421.0 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,388.5 | 497.0 | 2.79× faster |
| integer divide | 3 elements, int64 | 839.2 | 300.1 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,961.5 | 6,778.5 | 2.80× faster |
| in-place mod | 3 elements | 922.0 | 329.5 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 568.7 | 203.2 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,826.0 | 1,363.5 | 2.81× faster |
| integer true divide | 3 elements, int64 | 842.8 | 299.9 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,293.0 | 460.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,383.5 | 1,558.0 | 2.81× faster |
| column stack | 3 elements | 1,592.3 | 564.9 | 2.82× faster |
| count nonzero | 3 elements | 277.6 | 98.3 | 2.82× faster |
| ptp | 1,024 elements | 2,369.8 | 838.4 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,379.5 | 488.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,412.5 | 498.0 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,503.9 | 528.5 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,468.0 | 1,921.0 | 2.85× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,455.5 | 9,994.0 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,755.0 | 2,723.0 | 2.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,202.9 | 4,277.9 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,524.0 | 2,285.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 793.4 | 277.8 | 2.86× faster |
| Arguments: unique equal nan | 512 elements | 10,734.5 | 3,750.8 | 2.86× faster |
| squared length | 1,024 elements | 657.9 | 229.7 | 2.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,165.8 | 753.5 | 2.87× faster |
| broadcast arrays | 1,024 elements | 1,051.6 | 365.8 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,771.0 | 2,699.0 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,427.0 | 495.0 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,423.0 | 493.0 | 2.89× faster |
| operator.matmul | 1,024 elements | 863.8 | 298.9 | 2.89× faster |
| reshape | 3 elements | 672.5 | 232.7 | 2.89× faster |
| in-place bitwise xor | 1,024 elements | 1,201.0 | 415.5 | 2.89× faster |
| inner | 1,024 elements | 827.9 | 286.1 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,495.0 | 2,243.5 | 2.90× faster |
| array equiv | 3 elements | 1,519.8 | 524.9 | 2.90× faster |
| broadcast arrays | 3 elements | 1,047.4 | 361.7 | 2.90× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,428.1 | 492.9 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,477.0 | 1,543.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,903.0 | 2,378.0 | 2.90× faster |
| 3D vector absolute value | pre-existing rows | 353.3 | 121.7 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,006.1 | 346.3 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,668.0 | 1,605.0 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,206.9 | 414.9 | 2.91× faster |
| 2D vector absolute value | pre-existing rows | 353.4 | 121.4 | 2.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,605.2 | 893.2 | 2.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,913.0 | 1,341.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,304.0 | 447.0 | 2.92× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,201.4 | 2,467.5 | 2.92× faster |
| diag | 32 elements | 1,302.7 | 445.0 | 2.93× faster |
| sqrt | 3 elements | 342.9 | 117.1 | 2.93× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,489.5 | 7,316.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,957.5 | 1,687.5 | 2.94× faster |
| absolute | 3 elements | 358.5 | 121.7 | 2.95× faster |
| expm1 | 1,024 elements | 7,437.7 | 2,523.1 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,833.5 | 1,632.5 | 2.96× faster |
| abs | 3 elements | 359.7 | 121.1 | 2.97× faster |
| negative | 3 elements | 361.8 | 121.8 | 2.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,935.5 | 1,661.0 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 365.5 | 123.0 | 2.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,475.4 | 3,180.9 | 2.98× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,944.0 | 1,324.0 | 2.98× faster |
| isneginf | 1,024 elements | 1,739.3 | 583.6 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,872.0 | 1,297.0 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,394.0 | 466.0 | 2.99× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,557.0 | 7,194.5 | 3.00× faster |
| 2D vector unary plus | pre-existing rows | 368.8 | 123.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,904.5 | 1,299.0 | 3.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 662.5 | 220.3 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,453.5 | 483.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,349.0 | 447.5 | 3.01× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,510.5 | 1,495.0 | 3.02× faster |
| moveaxis | 1 × 3 | 2,095.5 | 693.2 | 3.02× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,330.0 | 439.5 | 3.03× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,930.8 | 637.7 | 3.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,896.5 | 1,282.5 | 3.04× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,633.5 | 1,524.5 | 3.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,849.1 | 607.9 | 3.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,914.0 | 1,615.0 | 3.04× faster |
| distance | 1,024 elements | 2,446.8 | 803.3 | 3.05× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 366.5 | 120.3 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,984.5 | 1,305.5 | 3.05× faster |
| around | 1,024 elements | 1,363.5 | 446.5 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,011.5 | 1,313.5 | 3.05× faster |
| in-place bitwise or | 1,024 elements | 1,222.0 | 399.0 | 3.06× faster |
| moveaxis | 16 × 64 | 2,107.5 | 687.8 | 3.06× faster |
| cos | 3 elements | 443.1 | 144.5 | 3.07× faster |
| linspace: dtype=bool | 512 samples | 6,189.3 | 2,017.7 | 3.07× faster |
| Output reuse: minimum | 8 × 3, float64 | 678.6 | 221.1 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,862.5 | 1,582.0 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,352.5 | 440.0 | 3.07× faster |
| integer positive | 1,024 elements, int64 | 605.5 | 196.9 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,315.5 | 427.5 | 3.08× faster |
| bool | scalar 3 | 257.9 | 83.8 | 3.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,438.3 | 1,763.6 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 884.2 | 286.6 | 3.09× faster |
| integer operator.positive | 3 elements, int64 | 380.1 | 123.2 | 3.09× faster |
| array equal | 3 elements | 1,276.6 | 413.6 | 3.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,416.5 | 1,430.5 | 3.09× faster |
| Arguments: searchsorted right | 512 elements | 939.9 | 304.3 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,877.5 | 1,252.5 | 3.10× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,161.0 | 375.0 | 3.10× faster |
| bool | scalar 1,024 | 258.6 | 83.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,364.5 | 440.5 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,197.7 | 706.3 | 3.11× faster |
| linspace: dtype=int64 | 512 samples | 6,967.0 | 2,235.4 | 3.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,558.0 | 3,696.5 | 3.13× faster |
| stack | 1,024 elements | 2,586.8 | 825.8 | 3.13× faster |
| Output reuse: argmin | 8 × 3, float64 | 903.8 | 288.3 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,176.1 | 693.6 | 3.14× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 789.0 | 251.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 1,469.5 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 2,267.3 | 720.3 | 3.15× faster |
| all | 1,024 elements | 1,995.6 | 631.4 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,923.5 | 3,446.5 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,890.9 | 595.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,265.5 | 3,859.0 | 3.18× faster |
| Output reuse: argmax | 8 × 3, float64 | 917.8 | 288.4 | 3.18× faster |
| Array method: prod | 3 elements | 647.4 | 203.3 | 3.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,581.9 | 810.1 | 3.19× faster |
| eye | 2 × 2 | 1,044.5 | 327.7 | 3.19× faster |
| flatnonzero | 3 elements | 944.2 | 295.8 | 3.19× faster |
| Array protocol: contains | 1,024 int64 elements | 1,824.4 | 569.1 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,690.0 | 3,644.0 | 3.21× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,787.7 | 556.6 | 3.21× faster |
| Array method: sum | 1,024 elements | 807.2 | 251.1 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,475.0 | 3,880.5 | 3.21× faster |
| round | 1,024 elements | 1,292.8 | 401.6 | 3.22× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,880.1 | 584.0 | 3.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,392.0 | 432.0 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,176.8 | 985.8 | 3.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 681.0 | 211.2 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,605.5 | 3,906.5 | 3.23× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,470.0 | 455.0 | 3.23× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 685.0 | 212.0 | 3.23× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,028.6 | 937.3 | 3.23× faster |
| integer operator.positive | 1,024 elements, int64 | 608.3 | 188.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,709.5 | 3,614.5 | 3.24× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,464.0 | 451.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,538.0 | 3,549.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 5,585.2 | 1,717.2 | 3.25× faster |
| nanmax | 1,024 elements, finite/NaN | 2,910.7 | 893.3 | 3.26× faster |
| integer operator.negative | 3 elements, int64 | 409.1 | 125.3 | 3.26× faster |
| in-place floor divide | 3 elements | 987.0 | 302.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,750.0 | 3,901.0 | 3.27× faster |
| full | 1,024 elements | 964.8 | 294.6 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,547.5 | 1,384.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.5 | 1,396.0 | 3.29× faster |
| log10 | 1,024 elements | 9,352.9 | 2,840.4 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.5 | 1,387.5 | 3.29× faster |
| Output reuse: fmin | 8 × 3, float64 | 682.3 | 207.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,782.0 | 3,570.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.5 | 1,389.5 | 3.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,536.0 | 767.0 | 3.31× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,639.1 | 4,118.1 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,114.0 | 336.0 | 3.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 687.4 | 207.2 | 3.32× faster |
| cumsum | 1,024 elements | 3,881.1 | 1,168.2 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,966.5 | 3,598.5 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,582.0 | 1,375.5 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,617.0 | 3,784.5 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,604.5 | 1,680.5 | 3.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,938.2 | 880.6 | 3.34× faster |
| trace | 32 × 32 | 1,060.8 | 317.8 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,617.5 | 1,380.5 | 3.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,930.4 | 875.6 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,587.5 | 1,665.5 | 3.35× faster |
| Output reuse: not equal | 8 × 3, float64 | 655.7 | 195.2 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,613.0 | 1,669.0 | 3.36× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,359.0 | 403.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.5 | 1,340.5 | 3.37× faster |
| Array method: any | 3 elements | 1,102.6 | 326.8 | 3.37× faster |
| Arguments: index range | 8 × 3, float64 | 2,074.6 | 613.9 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,527.0 | 1,338.5 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,663.0 | 1,669.5 | 3.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 698.3 | 205.7 | 3.39× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,433.8 | 716.9 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,974.0 | 3,527.0 | 3.39× faster |
| isposinf | 1,024 elements | 2,196.0 | 646.5 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,890.5 | 1,144.0 | 3.40× faster |
| eye | 32 × 32 | 1,452.0 | 426.3 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,165.5 | 3,571.5 | 3.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,442.0 | 1,890.5 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,223.0 | 3,286.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,509.0 | 3,370.0 | 3.42× faster |
| 3D vector negation | pre-existing rows | 392.1 | 114.7 | 3.42× faster |
| Output reuse: equal | 8 × 3, float64 | 654.3 | 191.3 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,161.5 | 339.5 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,119.0 | 3,538.5 | 3.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,146.0 | 626.0 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,435.0 | 1,293.5 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,404.5 | 3,323.5 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 648.9 | 188.5 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,308.0 | 3,274.0 | 3.45× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,073.5 | 6,101.0 | 3.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,180.4 | 920.4 | 3.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,187.5 | 632.5 | 3.46× faster |
| 2D vector negation | pre-existing rows | 394.7 | 114.1 | 3.46× faster |
| trace | 1 × 3 | 1,040.8 | 300.5 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,748.5 | 8,008.5 | 3.46× faster |
| ix  | 1,024 elements | 1,853.6 | 534.8 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,237.0 | 3,240.5 | 3.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 654.6 | 188.7 | 3.47× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,077.1 | 1,750.5 | 3.47× faster |
| rollaxis | 1 × 3 | 614.2 | 176.8 | 3.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 662.9 | 190.7 | 3.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,009.0 | 1,439.5 | 3.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,442.5 | 1,850.5 | 3.48× faster |
| full like | 1,024 elements | 1,189.4 | 341.5 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,632.5 | 2,765.5 | 3.48× faster |
| Output reuse: less equal | 8 × 3, float64 | 647.9 | 186.0 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,692.1 | 1,059.0 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,606.0 | 5,623.0 | 3.49× faster |
| take | 3 elements | 856.9 | 245.6 | 3.49× faster |
| ravel multi index | 3 elements | 907.0 | 259.7 | 3.49× faster |
| Output reuse: positive | 512 × 3, float64 | 1,025.9 | 293.3 | 3.50× faster |
| Output reuse: cos | 512 × 3, float64 | 10,709.6 | 3,059.2 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,252.0 | 357.0 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,813.5 | 5,646.5 | 3.51× faster |
| in-place left shift | 1,024 elements | 1,231.0 | 349.0 | 3.53× faster |
| rollaxis | 16 × 64 | 621.5 | 176.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,855.5 | 1,091.5 | 3.53× faster |
| degrees | 1,024 elements | 1,740.2 | 492.6 | 3.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,552.0 | 1,571.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,740.5 | 3,886.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,982.0 | 1,408.5 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,600.0 | 3,843.0 | 3.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,617.3 | 1,021.9 | 3.54× faster |
| cross | 1,024 × 3 | 22,780.2 | 6,431.1 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,923.6 | 543.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,700.0 | 3,298.5 | 3.55× faster |
| diff | 3 elements | 1,834.3 | 516.2 | 3.55× faster |
| nanmin | 1,024 elements, finite/NaN | 2,852.1 | 802.6 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,052.5 | 1,140.0 | 3.55× faster |
| sin out | 512 elements | 4,061.4 | 1,138.5 | 3.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,898.5 | 532.0 | 3.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,372.0 | 664.5 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,571.5 | 1,280.0 | 3.57× faster |
| int64 | scalar 3 | 290.9 | 81.4 | 3.57× faster |
| intp | scalar 3 | 291.0 | 81.3 | 3.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,510.5 | 6,009.5 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,661.0 | 3,815.0 | 3.58× faster |
| Output reuse: greater | 8 × 3, float64 | 678.3 | 189.3 | 3.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,256.0 | 629.5 | 3.58× faster |
| rad2deg | 1,024 elements | 1,749.3 | 487.8 | 3.59× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,128.0 | 592.5 | 3.59× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,495.0 | 694.5 | 3.59× faster |
| sin | 1,024 elements | 6,799.7 | 1,891.7 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,491.0 | 3,752.5 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,061.0 | 1,129.0 | 3.60× faster |
| int64 | scalar 1,024 | 291.3 | 80.9 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,105.5 | 584.5 | 3.60× faster |
| where(condition): 2d | 512 × 2 | 5,434.3 | 1,506.4 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,052.0 | 6,112.5 | 3.61× faster |
| intp | scalar 1,024 | 291.8 | 80.8 | 3.61× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,383.5 | 383.0 | 3.61× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,289.3 | 908.6 | 3.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,423.1 | 669.3 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,338.0 | 645.5 | 3.62× faster |
| in-place power | 3 elements | 503.5 | 139.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 810.4 | 223.7 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,322.5 | 641.0 | 3.62× faster |
| Output reuse: sin | 512 × 3, float64 | 10,301.9 | 2,840.5 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,960.0 | 3,572.5 | 3.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,315.0 | 638.0 | 3.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,338.0 | 644.0 | 3.63× faster |
| ix  | 3 elements | 1,874.4 | 516.2 | 3.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,285.5 | 629.0 | 3.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,189.5 | 602.5 | 3.63× faster |
| linspace: retstep=True | 512 samples | 5,174.5 | 1,423.8 | 3.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,618.4 | 993.7 | 3.64× faster |
| Array method: min | 3 elements | 588.9 | 161.7 | 3.64× faster |
| cos | 1,024 elements | 8,968.5 | 2,460.4 | 3.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,246.0 | 616.0 | 3.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,319.5 | 636.0 | 3.65× faster |
| expand dims | 3 elements | 1,287.5 | 352.2 | 3.66× faster |
| Array method: max | 3 elements | 581.2 | 158.8 | 3.66× faster |
| stack | 3 elements | 1,796.4 | 489.4 | 3.67× faster |
| in-place bitwise and | 1,024 elements | 1,244.5 | 339.0 | 3.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,315.0 | 630.5 | 3.67× faster |
| hstack | 1,024 elements | 2,004.4 | 545.4 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,846.0 | 1,587.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,917.5 | 3,505.5 | 3.68× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,254.5 | 610.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,131.5 | 3,012.5 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 581.5 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,095.5 | 566.5 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,730.0 | 1,548.5 | 3.70× faster |
| amin | 1,024 elements | 1,464.3 | 395.5 | 3.70× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,558.5 | 690.5 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,359.0 | 635.5 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 4,661.2 | 1,251.5 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,055.0 | 3,504.5 | 3.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,358.0 | 632.5 | 3.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,626.5 | 704.5 | 3.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,373.5 | 635.5 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,443.5 | 654.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,793.5 | 747.5 | 3.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,191.5 | 585.5 | 3.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,153.0 | 574.5 | 3.75× faster |
| expand dims | 1,024 elements | 1,322.0 | 352.7 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,446.5 | 652.5 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,373.5 | 633.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,443.5 | 651.5 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 644.0 | 3.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,789.5 | 5,803.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,255.0 | 600.5 | 3.76× faster |
| Arguments: searchsorted right | 8 elements | 903.4 | 240.4 | 3.76× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,291.0 | 609.5 | 3.76× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,187.0 | 581.5 | 3.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.5 | 1,342.5 | 3.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,280.5 | 606.0 | 3.76× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,443.4 | 2,501.4 | 3.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 849.1 | 224.4 | 3.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,447.0 | 646.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,285.0 | 603.0 | 3.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,393.5 | 631.5 | 3.79× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,733.0 | 1,512.5 | 3.79× faster |
| Output reuse: tan | 512 × 3, float64 | 11,098.8 | 2,927.8 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,065.0 | 2,917.5 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,167.5 | 3,470.5 | 3.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,376.0 | 624.5 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,314.0 | 608.0 | 3.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,425.5 | 637.0 | 3.81× faster |
| Array protocol: iter | 3 int64 elements | 576.2 | 151.2 | 3.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,082.0 | 546.0 | 3.81× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,269.0 | 595.0 | 3.81× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,556.0 | 408.0 | 3.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,269.5 | 595.0 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,567.1 | 2,507.2 | 3.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,282.0 | 598.0 | 3.82× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,246.0 | 588.5 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 844.7 | 221.2 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,754.5 | 1,768.0 | 3.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,109.0 | 551.5 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 858.4 | 224.0 | 3.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,348.5 | 3,475.8 | 3.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,386.0 | 621.0 | 3.84× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,372.5 | 617.0 | 3.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,725.3 | 968.3 | 3.85× faster |
| Output reuse: sum | 512 × 3, float64 | 9,035.7 | 2,346.1 | 3.85× faster |
| full | 3 elements | 708.3 | 183.9 | 3.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,291.5 | 594.5 | 3.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,248.0 | 583.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,390.0 | 619.5 | 3.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,552.0 | 661.0 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,303.5 | 596.5 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,206.5 | 312.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,188.5 | 1,341.5 | 3.87× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,509.5 | 390.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,432.0 | 628.0 | 3.87× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,205.5 | 569.5 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,328.5 | 601.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,366.5 | 610.5 | 3.88× faster |
| outer | 1,024 elements | 12,048.8 | 3,108.1 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,318.0 | 597.5 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,019.0 | 1,293.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,691.0 | 693.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,290.0 | 588.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 872.4 | 223.7 | 3.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,280.0 | 584.0 | 3.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,456.0 | 629.0 | 3.90× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,136.3 | 546.0 | 3.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,594.0 | 662.0 | 3.92× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,604.2 | 409.3 | 3.92× faster |
| unique: return index | 512 elements | 14,607.5 | 3,726.9 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 865.4 | 220.4 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 883.9 | 224.8 | 3.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,170.5 | 551.5 | 3.94× faster |
| identity | 2 × 2 | 1,388.6 | 352.8 | 3.94× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,420.5 | 614.5 | 3.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,485.5 | 630.5 | 3.94× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,343.5 | 594.0 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,426.0 | 614.9 | 3.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,462.0 | 624.0 | 3.95× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,474.5 | 627.0 | 3.95× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,523.5 | 638.5 | 3.95× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,202.0 | 556.5 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 894.4 | 225.9 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 888.1 | 224.1 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 879.9 | 222.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 857.8 | 215.9 | 3.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 900.2 | 226.2 | 3.98× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,311.0 | 580.5 | 3.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,321.5 | 583.0 | 3.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,442.0 | 612.5 | 3.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,318.5 | 581.0 | 3.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,308.0 | 578.0 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 896.6 | 224.2 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,373.5 | 593.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 886.5 | 221.3 | 4.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,429.0 | 604.5 | 4.02× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,349.5 | 584.0 | 4.02× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,138.7 | 282.4 | 4.03× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,198.0 | 545.0 | 4.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,236.5 | 552.0 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 912.5 | 225.1 | 4.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,472.0 | 609.5 | 4.06× faster |
| broadcast shapes | 1,024 elements | 1,112.6 | 274.2 | 4.06× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 881.0 | 217.0 | 4.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,395.0 | 589.5 | 4.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,352.5 | 579.0 | 4.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 541.0 | 4.07× faster |
| broadcast shapes | 3 elements | 1,115.0 | 274.1 | 4.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,385.5 | 583.0 | 4.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,257.0 | 551.0 | 4.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,501.0 | 609.0 | 4.11× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,613.1 | 2,095.8 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,468.0 | 600.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,824.5 | 3,593.5 | 4.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,490.5 | 603.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,388.5 | 1,305.5 | 4.13× faster |
| fabs | 1,024 elements | 1,757.9 | 425.6 | 4.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,462.0 | 596.0 | 4.13× faster |
| tan | 1,024 elements | 8,116.4 | 1,964.8 | 4.13× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,365.5 | 572.5 | 4.13× faster |
| linalg.det | 32 × 32 | 9,588.0 | 2,320.2 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,617.5 | 1,359.0 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,173.5 | 283.6 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,675.5 | 1,129.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,499.0 | 602.5 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,502.5 | 1,085.5 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,439.5 | 588.0 | 4.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,429.0 | 585.0 | 4.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,507.0 | 603.5 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,352.5 | 325.5 | 4.16× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 581.5 | 4.16× faster |
| positive | 1,024 elements | 823.4 | 197.9 | 4.16× faster |
| full like | 3 elements | 879.1 | 211.2 | 4.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,306.5 | 554.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,166.0 | 280.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,359.0 | 566.0 | 4.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,949.6 | 707.7 | 4.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,511.5 | 602.5 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,349.5 | 323.5 | 4.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,407.5 | 576.5 | 4.18× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,311.0 | 553.0 | 4.18× faster |
| determinant | 32 × 32 | 9,567.9 | 2,288.5 | 4.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,264.0 | 541.5 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,402.0 | 1,289.5 | 4.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,499.5 | 596.5 | 4.19× faster |
| amax | 1,024 elements | 1,478.0 | 352.4 | 4.19× faster |
| meshgrid | two 32-element vectors | 11,371.6 | 2,705.5 | 4.20× faster |
| broadcast to | 1,024 elements | 2,086.1 | 496.2 | 4.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,305.0 | 547.5 | 4.21× faster |
| deg2rad | 1,024 elements | 1,737.6 | 412.6 | 4.21× faster |
| ones | 1,024 elements | 1,080.7 | 256.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,260.0 | 1,247.5 | 4.22× faster |
| identity | 32 × 32 | 1,895.4 | 448.4 | 4.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,906.5 | 686.5 | 4.23× faster |
| radians | 1,024 elements | 1,749.5 | 412.8 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,363.0 | 557.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,477.0 | 584.0 | 4.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,527.5 | 1,301.5 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,606.5 | 1,319.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,328.5 | 546.0 | 4.26× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,408.5 | 564.5 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,803.5 | 422.2 | 4.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,267.0 | 530.5 | 4.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,787.3 | 6,007.3 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,292.5 | 534.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,471.0 | 575.5 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,480.5 | 574.5 | 4.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,410.9 | 1,947.3 | 4.32× faster |
| clip | 1,024 elements | 2,416.6 | 559.2 | 4.32× faster |
| Array method: any | 1,024 elements | 1,415.4 | 326.6 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,454.5 | 565.5 | 4.34× faster |
| repeat | 3 elements | 856.9 | 197.4 | 4.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,435.0 | 560.0 | 4.35× faster |
| broadcast to | 3 elements | 2,039.0 | 468.2 | 4.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,466.0 | 565.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,418.5 | 1,240.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,368.0 | 1,225.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,501.5 | 1,025.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,550.5 | 581.0 | 4.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,344.5 | 532.5 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,394.0 | 543.5 | 4.40× faster |
| matmul | 3 elements | 756.8 | 171.0 | 4.43× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,846.1 | 416.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,426.0 | 547.0 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,398.4 | 765.3 | 4.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,313.0 | 1,421.5 | 4.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,320.8 | 745.5 | 4.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,423.5 | 544.0 | 4.45× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,506.5 | 562.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,306.5 | 1,187.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,953.0 | 1,107.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,404.0 | 1,205.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,648.5 | 1,260.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,542.0 | 1,234.5 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,990.0 | 665.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,485.0 | 552.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,119.0 | 248.5 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,429.0 | 535.0 | 4.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,863.2 | 630.6 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,255.0 | 276.0 | 4.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,868.8 | 630.8 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,110.5 | 244.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,027.0 | 1,104.5 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,264.5 | 1,155.5 | 4.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,119.5 | 1,123.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,216.0 | 1,144.0 | 4.56× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,263.5 | 277.0 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,249.5 | 2,027.4 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,013.0 | 1,097.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,873.0 | 1,066.5 | 4.57× faster |
| vecdot | 3 elements | 709.2 | 155.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,497.5 | 545.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,328.0 | 508.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,646.0 | 1,012.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,430.5 | 1,176.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,052.0 | 1,092.0 | 4.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,781.9 | 384.7 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,600.5 | 1,208.0 | 4.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,744.9 | 591.9 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,806.5 | 6,192.5 | 4.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,889.5 | 6,184.5 | 4.67× faster |
| ones like | 1,024 elements | 1,376.2 | 293.8 | 4.68× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,545.5 | 543.2 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,139.0 | 243.0 | 4.69× faster |
| Output reuse: std | 512 × 3, float64 | 29,744.0 | 6,338.4 | 4.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,366.3 | 715.9 | 4.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,765.0 | 1,013.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,232.5 | 1,111.5 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,148.0 | 243.5 | 4.71× faster |
| where | 3 elements | 784.9 | 166.1 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,140.0 | 241.0 | 4.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,115.2 | 1,080.5 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 710.7 | 149.6 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,950.5 | 1,250.0 | 4.76× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,037.5 | 5,252.5 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 694.4 | 145.5 | 4.77× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,784.9 | 792.9 | 4.77× faster |
| 2D vector addition | existing row, tuple as right operand | 702.2 | 147.1 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,919.5 | 609.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,674.0 | 558.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,125.0 | 234.5 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 11,448.5 | 2,378.0 | 4.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,948.0 | 612.0 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 869.5 | 180.5 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 711.2 | 146.9 | 4.84× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,592.0 | 535.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,141.0 | 235.0 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 727.3 | 149.4 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 728.5 | 149.4 | 4.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,297.0 | 1,083.1 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 728.4 | 148.3 | 4.91× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 885.0 | 180.0 | 4.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 994.6 | 202.2 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 934.5 | 4.92× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,023.6 | 6,099.3 | 4.92× faster |
| 3D vector addition | existing row, tuple as right operand | 728.9 | 148.0 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,158.5 | 235.0 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 723.7 | 146.7 | 4.93× faster |
| Arguments: std correction | 512 × 3, float64 | 29,694.6 | 6,008.5 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 740.9 | 149.9 | 4.94× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,232.0 | 249.0 | 4.95× faster |
| Output reuse: var | 512 × 3, float64 | 28,722.3 | 5,765.1 | 4.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,492.8 | 700.9 | 4.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 728.4 | 145.9 | 4.99× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 705.9 | 141.1 | 5.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,136.8 | 6,020.1 | 5.01× faster |
| outer | 3 elements | 1,746.8 | 347.8 | 5.02× faster |
| 3D vector addition | existing row, tuple as left operand | 760.1 | 151.2 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 744.6 | 148.1 | 5.03× faster |
| Array method: mean | 1,024 elements | 2,229.1 | 442.4 | 5.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,265.0 | 251.0 | 5.04× faster |
| interp.unordered | 1,024 elements | 61,677.7 | 12,210.7 | 5.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,074.5 | 1,004.5 | 5.05× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 904.5 | 179.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,128.5 | 222.5 | 5.07× faster |
| array | 1,024 elements | 30,232.1 | 5,894.2 | 5.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 759.2 | 147.6 | 5.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 921.5 | 179.0 | 5.15× faster |
| meshgrid | two 3-element vectors | 10,335.1 | 1,998.2 | 5.17× faster |
| Arguments: var correction | 512 × 3, float64 | 28,989.9 | 5,595.0 | 5.18× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,339.8 | 258.3 | 5.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,894.2 | 5,567.7 | 5.19× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,237.5 | 5,627.8 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,478.5 | 1,246.5 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,936.5 | 948.5 | 5.20× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,672.1 | 512.7 | 5.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,359.0 | 4,667.5 | 5.22× faster |
| zeros like: dtype=bool | 8 elements | 1,053.0 | 201.3 | 5.23× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 745.5 | 142.4 | 5.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,348.5 | 1,015.5 | 5.27× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,967.4 | 749.5 | 5.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,165.5 | 7,772.5 | 5.30× faster |
| integer operator.matmul | 3 elements, int64 | 778.3 | 146.7 | 5.31× faster |
| searchsorted | 3 elements | 890.8 | 167.8 | 5.31× faster |
| arctan2 | 1,024 elements | 16,710.8 | 3,131.6 | 5.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 972.5 | 181.0 | 5.37× faster |
| linspace | 1,024 elements | 5,355.7 | 996.5 | 5.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,395.3 | 1,374.0 | 5.38× faster |
| sinh | 1,024 elements | 13,900.0 | 2,561.3 | 5.43× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,412.0 | 440.2 | 5.48× faster |
| around | 3 elements | 957.9 | 173.9 | 5.51× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 988.5 | 179.0 | 5.52× faster |
| Array method: all | 3 elements | 965.0 | 174.6 | 5.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,806.4 | 1,575.4 | 5.59× faster |
| Array method: sum | 3 elements | 575.2 | 102.7 | 5.60× faster |
| zeros like: dtype=bool | 512 elements | 1,125.1 | 200.2 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,055.3 | 187.3 | 5.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,072.9 | 899.1 | 5.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,526.2 | 11,962.4 | 5.64× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,218.1 | 12,062.5 | 5.66× faster |
| argsort | 3 elements, non-monotonic | 1,139.9 | 201.5 | 5.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,830.5 | 7,204.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 1,066.7 | 188.1 | 5.67× faster |
| zeros like: dtype=float | 512 elements | 1,276.2 | 222.6 | 5.73× faster |
| Arguments: interp period | 8 elements | 9,207.6 | 1,597.5 | 5.76× faster |
| zeros like: dtype=int | 512 elements | 1,279.4 | 221.3 | 5.78× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,849.3 | 492.7 | 5.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,060.9 | 3,639.5 | 5.79× faster |
| interp.periodic | 3 elements | 8,923.4 | 1,541.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,286.0 | 390.0 | 5.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,526.5 | 10,472.8 | 5.87× faster |
| argmax | 3 elements | 906.4 | 153.9 | 5.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,923.7 | 3,886.6 | 5.90× faster |
| argmin | 3 elements | 890.5 | 150.6 | 5.91× faster |
| operator.matmul | 3 elements | 798.1 | 133.2 | 5.99× faster |
| Array method: mean | 3 elements | 1,849.8 | 306.8 | 6.03× faster |
| inner | 3 elements | 727.9 | 120.4 | 6.05× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,898.1 | 1,633.7 | 6.06× faster |
| isclose | 1,024 elements | 17,049.8 | 2,813.7 | 6.06× faster |
| in-place left shift | 3 elements | 909.5 | 150.0 | 6.06× faster |
| 2D vector cross product | pre-existing rows | 444.0 | 72.9 | 6.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,331.5 | 381.0 | 6.12× faster |
| in-place right shift | 3 elements | 897.0 | 146.5 | 6.12× faster |
| sum | 1,024 elements | 1,554.6 | 253.7 | 6.13× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,010.1 | 973.1 | 6.18× faster |
| ptp | 3 elements | 1,978.8 | 319.4 | 6.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,558.5 | 10,242.3 | 6.21× faster |
| std | 1,024 elements | 10,933.6 | 1,761.4 | 6.21× faster |
| tile | 1,024 elements | 2,824.9 | 448.6 | 6.30× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,264.5 | 359.5 | 6.30× faster |
| Output reuse: sum | 8 × 3, float64 | 1,864.8 | 294.9 | 6.32× faster |
| Array protocol: repr | 1,024 int64 elements | 30,049.3 | 4,748.4 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,241.8 | 352.2 | 6.37× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,976.0 | 2,035.1 | 6.38× faster |
| hstack | 3 elements | 1,202.8 | 188.1 | 6.39× faster |
| in-place bitwise or | 3 elements | 888.0 | 138.0 | 6.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,143.2 | 640.9 | 6.46× faster |
| in-place bitwise xor | 3 elements | 912.0 | 140.5 | 6.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,307.0 | 1,431.5 | 6.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,700.5 | 567.5 | 6.52× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,349.5 | 358.5 | 6.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,697.0 | 563.5 | 6.56× faster |
| allclose | 1,024 elements | 19,116.7 | 2,913.5 | 6.56× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,807.8 | 274.4 | 6.59× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,596.6 | 392.9 | 6.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,804.0 | 572.0 | 6.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,454.5 | 369.0 | 6.65× faster |
| Output reuse: all | 512 × 3, float64 | 8,302.3 | 1,247.6 | 6.65× faster |
| in-place bitwise and | 3 elements | 947.5 | 142.0 | 6.67× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,658.6 | 247.9 | 6.69× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,622.2 | 240.7 | 6.74× faster |
| random.uniform | 3 elements | 1,677.4 | 247.8 | 6.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,911.8 | 5,440.5 | 6.78× faster |
| nansum | 1,024 elements, finite/NaN | 7,011.1 | 1,032.8 | 6.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,186.1 | 613.5 | 6.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.0 | 340.0 | 6.83× faster |
| ravel multi index | 1,024 elements | 5,847.2 | 853.3 | 6.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,438.5 | 1,666.5 | 6.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,199.7 | 4,688.8 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,245.0 | 326.5 | 6.88× faster |
| round | 3 elements | 908.5 | 132.1 | 6.88× faster |
| Arguments: unique options | 512 elements | 31,197.3 | 4,515.2 | 6.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,530.0 | 364.5 | 6.94× faster |
| zeros like | 1,024 elements | 1,251.9 | 178.0 | 7.03× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 9,592.0 | 1,362.5 | 7.04× faster |
| ones like | 3 elements | 1,133.9 | 160.9 | 7.05× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,340.1 | 611.3 | 7.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,855.2 | 2,793.6 | 7.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,871.5 | 401.0 | 7.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,249.5 | 314.0 | 7.16× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,563.7 | 217.4 | 7.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,411.0 | 335.0 | 7.20× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,277.9 | 177.4 | 7.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,242.2 | 588.7 | 7.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,833.6 | 251.1 | 7.30× faster |
| mean | 1,024 elements | 2,512.1 | 343.7 | 7.31× faster |
| any | 3 elements | 1,719.4 | 234.8 | 7.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.5 | 313.0 | 7.32× faster |
| indices | 2 × 2 | 2,286.2 | 311.4 | 7.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,477.5 | 200.8 | 7.36× faster |
| Output reuse: all | 8 × 3, float64 | 1,867.5 | 253.7 | 7.36× faster |
| Output reuse: amin | 8 × 3, float64 | 2,042.7 | 277.5 | 7.36× faster |
| ones | 3 elements | 802.1 | 108.8 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,401.5 | 324.5 | 7.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 293.0 | 7.47× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,833.7 | 245.0 | 7.48× faster |
| Output reuse: amax | 8 × 3, float64 | 2,060.2 | 274.5 | 7.51× faster |
| linspace: dtype=int64 | 8 samples | 5,682.3 | 754.8 | 7.53× faster |
| cumsum | 3 elements | 1,355.7 | 179.4 | 7.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,852.9 | 245.1 | 7.56× faster |
| isneginf | 3 elements | 1,254.6 | 165.7 | 7.57× faster |
| dot | 3 elements | 519.8 | 68.0 | 7.64× faster |
| clip | 3 elements | 1,775.5 | 230.5 | 7.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,034.5 | 392.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,961.5 | 898.0 | 7.75× faster |
| prod | 3 elements | 1,258.7 | 161.3 | 7.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,704.9 | 598.3 | 7.86× faster |
| diagflat | 32 elements | 4,201.7 | 530.4 | 7.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,346.5 | 295.5 | 7.94× faster |
| 3D vector dot product | pre-existing rows | 545.6 | 67.7 | 8.06× faster |
| zeros like | 3 elements | 946.4 | 117.4 | 8.06× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,945.5 | 2,447.2 | 8.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,218.5 | 3,329.0 | 8.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,575.5 | 1,888.5 | 8.25× faster |
| 2D vector dot product | pre-existing rows | 563.4 | 68.1 | 8.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,267.0 | 1,837.5 | 8.31× faster |
| diagflat | 3 elements | 3,610.8 | 433.0 | 8.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,248.0 | 1,825.0 | 8.36× faster |
| unique: return index | 8 elements | 4,647.3 | 553.6 | 8.39× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,461.5 | 172.8 | 8.46× faster |
| Output reuse: amin | 512 × 3, float64 | 18,969.5 | 2,239.7 | 8.47× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,875.4 | 574.2 | 8.49× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,833.8 | 567.1 | 8.52× faster |
| Output reuse: amax | 512 × 3, float64 | 18,942.7 | 2,217.9 | 8.54× faster |
| 3D vector squared length | pre-existing rows | 564.0 | 66.0 | 8.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,227.5 | 1,772.5 | 8.59× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,734.8 | 549.4 | 8.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,299.5 | 1,765.5 | 8.67× faster |
| any | 1,024 elements | 2,040.6 | 234.8 | 8.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,223.0 | 1,731.0 | 8.79× faster |
| 2D vector squared length | pre-existing rows | 578.4 | 65.2 | 8.87× faster |
| linalg.det | 3 × 3 | 2,326.7 | 261.8 | 8.89× faster |
| determinant | 3 × 3 | 2,337.1 | 261.6 | 8.93× faster |
| squared length | 3 elements | 593.1 | 66.0 | 8.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,613.2 | 2,213.7 | 9.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,448.2 | 2,194.9 | 9.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,271.8 | 2,280.4 | 9.33× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,983.1 | 961.0 | 9.35× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,679.4 | 179.4 | 9.36× faster |
| cumprod | 3 elements | 1,281.6 | 136.3 | 9.40× faster |
| isposinf | 3 elements | 1,571.2 | 166.5 | 9.44× faster |
| linspace: dtype=float64 | 8 samples | 4,838.9 | 511.0 | 9.47× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,591.3 | 168.0 | 9.47× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,090.5 | 3,057.0 | 9.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,823.4 | 191.4 | 9.53× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,916.3 | 299.0 | 9.75× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,936.5 | 299.6 | 9.80× faster |
| Output reuse: prod | 512 × 3, float64 | 8,717.0 | 888.3 | 9.81× faster |
| linspace: dtype=bool | 8 samples | 5,290.2 | 537.2 | 9.85× faster |
| linspace: endpoint=False | 8 samples | 3,880.7 | 382.9 | 10.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,957.5 | 191.7 | 10.21× faster |
| Output reuse: any | 512 × 3, float64 | 7,721.2 | 745.8 | 10.35× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,895.1 | 179.0 | 10.59× faster |
| mean | 3 elements | 2,158.6 | 199.5 | 10.82× faster |
| linspace: retstep=True | 8 samples | 4,438.9 | 409.1 | 10.85× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,752.7 | 247.5 | 11.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,394.2 | 5,323.0 | 11.35× faster |
| unravel index | 1,024 elements | 15,425.9 | 1,359.3 | 11.35× faster |
| nansum | 3 elements, finite/NaN | 3,589.2 | 315.3 | 11.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,924.5 | 343.2 | 11.44× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,405.0 | 5,251.9 | 11.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,956.9 | 343.4 | 11.52× faster |
| amin | 3 elements | 1,256.4 | 109.0 | 11.53× faster |
| sum | 3 elements | 1,295.8 | 112.1 | 11.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,346.1 | 5,270.1 | 11.64× faster |
| amax | 3 elements | 1,288.9 | 110.3 | 11.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,318.0 | 1,050.5 | 11.73× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,100.0 | 5,341.4 | 11.81× faster |
| tile | 3 elements | 2,294.2 | 193.1 | 11.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,416.5 | 5,310.5 | 11.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,779.9 | 1,311.0 | 12.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,625.0 | 5,277.6 | 12.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,890.0 | 5,260.1 | 12.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,013.4 | 5,008.7 | 12.18× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,265.7 | 4,985.5 | 12.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,800.5 | 1,038.0 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,522.0 | 1,010.0 | 12.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,616.6 | 4,959.8 | 12.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,133.1 | 4,930.4 | 12.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,467.0 | 989.0 | 12.61× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,440.3 | 21,191.8 | 12.81× faster |
| roll | 1,024 elements | 6,266.3 | 484.0 | 12.95× faster |
| argwhere | 3 elements | 1,848.0 | 141.9 | 13.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,435.0 | 1,028.0 | 13.07× faster |
| linalg.norm | 3 elements | 1,043.3 | 79.8 | 13.07× faster |
| unique: axis=0, return counts | 512 × 2 | 194,790.3 | 14,787.4 | 13.17× faster |
| Output reuse: mean | 8 × 3, float64 | 3,919.7 | 295.0 | 13.29× faster |
| 3D vector length (norm) | pre-existing rows | 1,069.4 | 79.8 | 13.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,910.5 | 366.0 | 13.42× faster |
| all | 3 elements | 1,675.4 | 123.6 | 13.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,970.0 | 218.8 | 13.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,665.5 | 1,004.5 | 13.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,725.5 | 347.0 | 13.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,686.0 | 997.5 | 13.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,542.0 | 986.5 | 13.73× faster |
| 3D vector distance | pre-existing rows | 1,633.1 | 118.0 | 13.84× faster |
| 2D vector length (norm) | pre-existing rows | 1,090.6 | 78.6 | 13.88× faster |
| 3D vector squared distance | pre-existing rows | 1,042.2 | 75.0 | 13.90× faster |
| unique: axis=0, return index | 512 × 2 | 203,989.1 | 14,582.4 | 13.99× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,819.3 | 5,266.7 | 14.02× faster |
| distance | 3 elements | 1,654.1 | 117.7 | 14.05× faster |
| 2D vector distance | pre-existing rows | 1,639.3 | 116.4 | 14.08× faster |
| random.randint | 3 elements | 3,990.5 | 282.5 | 14.13× faster |
| squared distance | 3 elements | 1,068.7 | 75.4 | 14.17× faster |
| 2D vector squared distance | pre-existing rows | 1,069.4 | 73.7 | 14.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,364.4 | 3,928.2 | 14.86× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,997.4 | 15,113.4 | 15.09× faster |
| roll | 3 elements | 5,586.2 | 364.0 | 15.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,170.0 | 792.5 | 15.36× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,551.3 | 165.5 | 15.42× faster |
| normalize | 3 elements | 1,851.4 | 118.8 | 15.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,005.5 | 770.0 | 15.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,085.0 | 757.5 | 15.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,702.3 | 289.2 | 16.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,004.5 | 734.0 | 16.35× faster |
| 2D vector normalization | pre-existing rows | 1,912.2 | 116.4 | 16.43× faster |
| 3D vector normalization | pre-existing rows | 1,938.0 | 117.9 | 16.44× faster |
| linspace | 3 elements | 4,104.8 | 249.5 | 16.45× faster |
| Output reuse: var | 8 × 3, float64 | 9,722.9 | 585.2 | 16.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,908.5 | 772.0 | 16.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,724.5 | 755.5 | 16.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,826.0 | 755.5 | 16.98× faster |
| Output reuse: std | 8 × 3, float64 | 10,193.2 | 592.9 | 17.19× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,230.9 | 187.9 | 17.19× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,764.3 | 840.7 | 17.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,046.0 | 734.0 | 17.77× faster |
| nanmax | 3 elements, finite/NaN | 2,462.7 | 137.0 | 17.98× faster |
| unique: return counts | 8 elements | 8,804.9 | 489.8 | 17.98× faster |
| nanmin | 3 elements, finite/NaN | 2,473.3 | 136.9 | 18.07× faster |
| Arguments: unique equal nan | 8 elements | 8,415.2 | 450.2 | 18.69× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,079.2 | 522.6 | 19.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,927.5 | 554.5 | 19.71× faster |
| Arguments: var correction | 8 × 3, float64 | 9,881.1 | 490.9 | 20.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,366.9 | 2,722.7 | 21.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,605.5 | 503.1 | 21.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,418.0 | 541.0 | 21.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,618.4 | 2,715.8 | 21.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,624.0 | 542.5 | 21.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,964.0 | 511.0 | 21.46× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,007.2 | 465.6 | 21.49× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,015.7 | 2,676.1 | 22.05× faster |
| Arguments: std correction | 8 × 3, float64 | 10,578.4 | 474.9 | 22.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,615.4 | 467.4 | 22.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,244.4 | 790.1 | 23.09× faster |
| Array protocol: contains | 3 int64 elements | 1,545.0 | 66.7 | 23.16× faster |
| Arguments: unique options | 8 elements | 17,849.6 | 739.2 | 24.15× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,477.5 | 499.0 | 25.01× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,495.5 | 481.5 | 25.95× faster |
| isclose | 3 elements | 13,007.3 | 500.9 | 25.97× faster |
| unique | 3 elements | 7,370.0 | 266.4 | 27.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,978.5 | 495.0 | 28.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,154.5 | 490.0 | 28.89× faster |
| std | 3 elements | 9,445.8 | 280.1 | 33.72× faster |
| allclose | 3 elements | 14,969.3 | 357.8 | 41.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,790.8 | 847.8 | 49.29× faster |
| unique: axis=0, return index | 8 × 2 | 31,896.6 | 642.9 | 49.61× faster |
| unique: axis=0, return counts | 8 × 2 | 38,286.4 | 658.9 | 58.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,163.0 | 869.5 | 58.84× faster |
| 3D vector cross product | pre-existing rows | 14,588.1 | 126.6 | 115.23× faster |
| cross | 3 elements | 14,900.1 | 126.5 | 117.79× faster |
| Array protocol: repr | 3 int64 elements | 19,466.4 | 103.6 | 187.90× faster |
| coplanar | 4 points | 20,071.5 | 68.1 | 294.74× faster |
| coplanar | 1,024 points | 1,123,973.1 | 2,324.7 | 483.49× faster |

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
