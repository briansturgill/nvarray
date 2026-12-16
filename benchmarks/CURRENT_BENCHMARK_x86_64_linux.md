# nvarray full benchmark (x86_64, linux)

**2026-12-15 19:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1934/1997**
Median nvarray vs NumPy: **2.61× faster** · Average nvarray vs NumPy: **4.50× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.rand **NumPy wins** | 1,024 elements | 6,147.4 | 12,315.1 | 2.00× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 839.6 | 1,352.0 | 1.61× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,045.0 | 3,263.7 | 1.60× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,969.4 | 12,473.6 | 1.57× slower |
| right shift **NumPy wins** | 1,024 elements | 786.5 | 1,167.7 | 1.48× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 802.5 | 1,165.2 | 1.45× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,988.0 | 2,810.5 | 1.41× slower |
| unique **NumPy wins** | 1,024 elements | 10,419.7 | 14,680.9 | 1.41× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 829.7 | 1,161.5 | 1.40× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,684.0 | 2,308.0 | 1.37× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,960.4 | 18,629.9 | 1.25× slower |
| isfinite **NumPy wins** | 1,024 elements | 596.4 | 731.7 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,517.0 | 22,338.5 | 1.21× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 799.0 | 960.3 | 1.20× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,723.0 | 19,830.0 | 1.19× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,792.0 | 19,834.5 | 1.18× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,478.7 | 1,738.9 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,552.0 | 21,756.0 | 1.17× slower |
| left shift **NumPy wins** | 1,024 elements | 685.1 | 802.4 | 1.17× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 824.6 | 963.7 | 1.17× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,408.2 | 1,628.0 | 1.16× slower |
| vecdot **NumPy wins** | 1,024 elements | 744.0 | 851.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,055.0 | 19,266.5 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,122.0 | 19,227.5 | 1.12× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,404.7 | 1,573.7 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,980.0 | 29,080.5 | 1.12× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,908.5 | 69,741.2 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,740.5 | 21,781.5 | 1.10× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 503.3 | 555.3 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,099.5 | 28,697.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,956.0 | 19,588.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,923.0 | 19,547.5 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,844.0 | 21,585.0 | 1.09× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 499.9 | 542.2 | 1.08× slower |
| log1p **NumPy wins** | 3 elements | 514.3 | 557.0 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,045.0 | 29,254.0 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,191.1 | 68,918.0 | 1.07× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,650.5 | 14,614.3 | 1.07× slower |
| trunc **NumPy wins** | 3 elements | 375.0 | 400.7 | 1.07× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 626.9 | 665.5 | 1.06× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 596.2 | 629.2 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,124.1 | 12,776.2 | 1.05× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 753.6 | 793.6 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,487.0 | 28,858.5 | 1.05× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 662.1 | 693.6 | 1.05× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 630.9 | 659.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.7 | 86.4 | 1.04× slower |
| minimum **NumPy wins** | 1,024 elements | 686.2 | 716.9 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 86.4 | 1.04× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 643.9 | 667.4 | 1.04× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 664.4 | 686.4 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,061.1 | 1,095.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.0 | 86.4 | 1.03× slower |
| divmod **NumPy wins** | 1,024 elements | 10,178.3 | 10,414.0 | 1.02× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 630.8 | 645.1 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,596.8 | 70,074.4 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 511.3 | 522.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,441.5 | 18,786.5 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,505.5 | 18,771.0 | 1.01× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,124.9 | 1,132.4 | 1.01× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 665.1 | 666.9 | 1.00× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 524.3 | 525.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 46.9 | 1.00× slower |
| integer less equal | 1,024 elements, int64 | 671.6 | 667.4 | 1.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,876.1 | 3,847.9 | 1.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 664.4 | 659.5 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 672.4 | 667.1 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.4 | 46.9 | 1.01× faster |
| Output reuse: log2 | 8 × 3, float64 | 534.3 | 528.6 | 1.01× faster |
| power | 1,024 elements | 16,715.2 | 16,393.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,600.1 | 22,132.9 | 1.02× faster |
| pow | 1,024 elements | 16,750.9 | 16,395.2 | 1.02× faster |
| integer multiply | 1,024 elements, int64 | 762.0 | 742.7 | 1.03× faster |
| integer operator.absolute | 1,024 elements, int64 | 641.2 | 622.2 | 1.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 72,066.7 | 69,718.7 | 1.03× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.7 | 542.4 | 1.04× faster |
| normalize | 1,024 elements | 2,627.4 | 2,517.7 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,466.3 | 67,377.4 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,771.0 | 16,969.0 | 1.05× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 868.5 | 829.0 | 1.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 549.5 | 524.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,784.2 | 59,883.1 | 1.05× faster |
| integer operator.less | 1,024 elements, int64 | 693.0 | 659.9 | 1.05× faster |
| Output reuse: trunc | 512 × 3, float64 | 755.5 | 718.5 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 699.1 | 661.3 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 698.6 | 659.3 | 1.06× faster |
| Output reuse: power | 512 × 3, float64 | 25,075.2 | 23,654.6 | 1.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 818.0 | 768.2 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 703.6 | 660.6 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 217.3 | 203.9 | 1.07× faster |
| Array method: tolist | 3 elements | 125.0 | 117.2 | 1.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 826.1 | 774.4 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,816.8 | 12,799.3 | 1.08× faster |
| trunc | 1,024 elements | 648.1 | 598.4 | 1.08× faster |
| Output reuse: signbit | 512 × 3, float64 | 599.9 | 552.3 | 1.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,374.5 | 26,054.0 | 1.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,801.0 | 19,951.5 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,621.0 | 3,308.0 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,258.0 | 7,519.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,742.5 | 2,488.1 | 1.10× faster |
| in-place mod | 1,024 elements | 9,122.0 | 8,264.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,457.0 | 7,624.5 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,485.1 | 7,644.1 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,490.9 | 7,639.4 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,506.4 | 7,635.4 | 1.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.2 | 357.6 | 1.12× faster |
| isinf | 1,024 elements | 584.0 | 521.8 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.5 | 124.5 | 1.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,455.7 | 2,185.1 | 1.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 596.3 | 530.3 | 1.12× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,057.5 | 16,032.1 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 140.3 | 124.5 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 886.0 | 785.0 | 1.13× faster |
| power | 3 elements | 421.7 | 373.1 | 1.13× faster |
| add | 1,024 elements | 782.3 | 691.7 | 1.13× faster |
| pow | 3 elements | 422.4 | 373.4 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.0 | 120.7 | 1.14× faster |
| bincount | 1,024 elements | 1,283.3 | 1,130.5 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.9 | 120.5 | 1.14× faster |
| mod | 1,024 elements | 8,093.5 | 7,107.9 | 1.14× faster |
| remainder | 1,024 elements | 8,084.7 | 7,087.1 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.6 | 120.8 | 1.16× faster |
| isnan | 1,024 elements | 563.8 | 487.4 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.3 | 152.1 | 1.16× faster |
| logical and | 1,024 elements | 1,618.6 | 1,389.6 | 1.16× faster |
| Array method: tobytes | 3 elements | 107.0 | 91.7 | 1.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,226.0 | 2,764.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 305.3 | 261.3 | 1.17× faster |
| fmax | 1,024 elements | 737.5 | 631.2 | 1.17× faster |
| remainder | 3 elements | 401.1 | 342.6 | 1.17× faster |
| Array method: transpose | 1,024 elements | 238.7 | 203.5 | 1.17× faster |
| floor divide | 1,024 elements | 9,018.2 | 7,665.9 | 1.18× faster |
| Array method: transpose | 3 elements | 237.8 | 202.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,480.5 | 3,792.0 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,197.0 | 5,237.5 | 1.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,642.0 | 3,074.5 | 1.18× faster |
| subtract | 1,024 elements | 671.4 | 565.8 | 1.19× faster |
| equal | 1,024 elements | 546.8 | 459.4 | 1.19× faster |
| fmin | 1,024 elements | 781.9 | 655.8 | 1.19× faster |
| around.decimals | 1,024 elements | 3,738.1 | 3,134.1 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,606.7 | 1,346.3 | 1.19× faster |
| maximum | 1,024 elements | 683.7 | 571.4 | 1.20× faster |
| fmin.different | 1,024 elements | 733.0 | 610.9 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,141.5 | 5,090.5 | 1.21× faster |
| Array method: astype | 1,024 elements | 783.5 | 648.9 | 1.21× faster |
| square | 3 elements | 372.5 | 308.1 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,164.5 | 8,403.5 | 1.21× faster |
| mod | 3 elements | 411.8 | 340.2 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,131.0 | 8,368.9 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.2 | 645.3 | 1.21× faster |
| less equal | 1,024 elements | 550.3 | 452.9 | 1.22× faster |
| round.decimals | 1,024 elements | 3,780.0 | 3,085.0 | 1.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,192.5 | 1,788.1 | 1.23× faster |
| logical xor | 1,024 elements | 1,613.3 | 1,310.5 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 383.7 | 309.7 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,879.5 | 3,124.5 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 3,087.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,887.5 | 3,105.5 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,015.7 | 811.1 | 1.25× faster |
| less | 1,024 elements | 564.5 | 450.2 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,666.0 | 2,922.5 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,079.7 | 856.0 | 1.26× faster |
| Output reuse: rint | 512 × 3, float64 | 735.5 | 581.3 | 1.27× faster |
| signbit | 1,024 elements | 535.7 | 423.3 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,516.6 | 9,874.5 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 510.6 | 402.8 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 907.5 | 714.0 | 1.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.8 | 307.3 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,338.8 | 51,302.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,166.5 | 2,485.9 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,668.7 | 46,032.1 | 1.27× faster |
| floor divide | 3 elements | 409.0 | 320.0 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 924.0 | 721.5 | 1.28× faster |
| not equal | 1,024 elements | 574.3 | 448.4 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,332.9 | 1,811.3 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 985.5 | 763.5 | 1.29× faster |
| Output reuse: floor | 512 × 3, float64 | 754.2 | 583.4 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,609.0 | 9,732.4 | 1.30× faster |
| count nonzero | 1,024 elements | 784.5 | 605.1 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 759.6 | 585.8 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,257.6 | 967.6 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,397.8 | 1,075.0 | 1.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.1 | 268.0 | 1.30× faster |
| greater | 1,024 elements | 748.9 | 574.6 | 1.30× faster |
| integer add | 1,024 elements, int64 | 697.7 | 533.7 | 1.31× faster |
| Arguments: take clip | 512 × 3, float64 | 2,439.6 | 1,863.5 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,895.5 | 2,975.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 208.2 | 158.9 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,620.8 | 9,625.9 | 1.31× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 962.0 | 730.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,883.0 | 2,939.5 | 1.32× faster |
| Output reuse: round | 512 × 3, float64 | 1,364.2 | 1,032.0 | 1.32× faster |
| take | 1,024 elements | 2,390.7 | 1,802.5 | 1.33× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,349.2 | 1,017.1 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 784.3 | 590.6 | 1.33× faster |
| divide | 1,024 elements | 960.9 | 723.4 | 1.33× faster |
| greater equal | 1,024 elements | 682.5 | 513.6 | 1.33× faster |
| true divide | 1,024 elements | 966.5 | 722.9 | 1.34× faster |
| square | 1,024 elements | 652.7 | 486.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.7 | 116.7 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.9 | 524.1 | 1.34× faster |
| sqrt | 1,024 elements | 1,149.9 | 854.7 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,930.0 | 2,919.0 | 1.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 688.8 | 509.3 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.3 | 117.0 | 1.35× faster |
| Output reuse: cos | 8 × 3, float64 | 524.1 | 387.3 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,721.4 | 1,270.5 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,457.1 | 1,074.6 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,516.5 | 6,250.5 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,859.5 | 15,247.0 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,190.9 | 867.8 | 1.37× faster |
| Array method: ravel | 1,024 elements | 139.6 | 101.5 | 1.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,202.9 | 871.5 | 1.38× faster |
| Array method: ravel | 3 elements | 139.6 | 101.1 | 1.38× faster |
| Output reuse: arccos | 8 × 3, float64 | 533.5 | 385.7 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,105.0 | 796.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,547.5 | 6,149.5 | 1.39× faster |
| Output reuse: floor divide | 8 × 3, float64 | 804.7 | 578.4 | 1.39× faster |
| squeeze | 1 × 3 | 279.8 | 201.1 | 1.39× faster |
| sign | 1,024 elements | 1,190.5 | 853.3 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,490.5 | 6,080.0 | 1.40× faster |
| hypot | 1,024 elements | 9,074.3 | 6,491.0 | 1.40× faster |
| random.randint | 1,024 elements | 11,989.5 | 8,576.1 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,611.5 | 6,156.5 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,612.0 | 2,582.0 | 1.40× faster |
| Array method: prod | 1,024 elements | 1,691.8 | 1,207.4 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 525.4 | 373.7 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 539.4 | 383.6 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,716.5 | 15,412.5 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,842.5 | 14,771.5 | 1.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,195.5 | 845.2 | 1.41× faster |
| multiply | 1,024 elements | 726.6 | 513.5 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,321.7 | 5,872.8 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,900.5 | 6,274.0 | 1.42× faster |
| integer floor divide | 1,024 elements, int64 | 8,349.3 | 5,878.0 | 1.42× faster |
| rint | 1,024 elements | 649.7 | 456.7 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,074.0 | 14,806.5 | 1.42× faster |
| random.seed | seed value | 1,388.8 | 975.6 | 1.42× faster |
| ndim | 3 elements | 179.5 | 125.9 | 1.43× faster |
| bitwise not | 1,024 elements | 551.7 | 386.2 | 1.43× faster |
| bitwise invert | 1,024 elements | 551.6 | 386.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,803.5 | 1,260.5 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 550.7 | 383.2 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,610.5 | 1,120.5 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,211.0 | 6,406.5 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 235.2 | 163.3 | 1.44× faster |
| frombuffer.writable | 3 elements | 235.2 | 163.1 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,780.2 | 3,310.5 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,181.0 | 2,895.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,069.0 | 2,804.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,470.0 | 1,011.0 | 1.45× faster |
| integer operator.invert | 1,024 elements, int64 | 553.5 | 380.5 | 1.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,198.2 | 3,559.7 | 1.46× faster |
| ceil | 1,024 elements | 615.5 | 421.4 | 1.46× faster |
| sqrt out | 512 elements | 771.6 | 527.7 | 1.46× faster |
| invert | 1,024 elements | 565.9 | 386.3 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.0 | 997.0 | 1.47× faster |
| Output reuse: power | 8 × 3, float64 | 1,026.4 | 699.9 | 1.47× faster |
| Arguments: take clip | 8 × 3, float64 | 998.6 | 680.9 | 1.47× faster |
| float64 | scalar 1,024 | 133.9 | 91.3 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,622.5 | 2,469.5 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,631.5 | 1,112.0 | 1.47× faster |
| interp | 1,024 elements | 7,325.3 | 4,979.2 | 1.47× faster |
| Output reuse: invert | 512 × 3, int64 | 646.1 | 439.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,716.5 | 2,525.0 | 1.47× faster |
| integer minimum | 1,024 elements, int64 | 798.8 | 541.3 | 1.48× faster |
| integer maximum | 1,024 elements, int64 | 787.9 | 533.5 | 1.48× faster |
| Output reuse: sin | 8 × 3, float64 | 560.6 | 377.3 | 1.49× faster |
| Array method: reshape | 3 elements | 211.5 | 142.3 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,683.0 | 1,128.5 | 1.49× faster |
| concatenate | 1,024 elements | 1,013.5 | 678.8 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,594.5 | 3,077.0 | 1.49× faster |
| atleast 1d | 3 elements | 243.3 | 162.9 | 1.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,198.0 | 2,810.5 | 1.49× faster |
| float64 | scalar 3 | 134.2 | 89.8 | 1.49× faster |
| atleast 1d | 1,024 elements | 242.6 | 162.2 | 1.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 785.5 | 524.8 | 1.50× faster |
| fromiter | 1,024 elements | 19,826.4 | 13,242.7 | 1.50× faster |
| floor | 1,024 elements | 632.2 | 422.1 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,268.3 | 6,851.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 991.5 | 661.1 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,273.2 | 3,515.7 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,524.6 | 1,015.8 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,656.0 | 1,103.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,612.5 | 3,069.5 | 1.50× faster |
| integer absolute | 3 elements, int64 | 492.6 | 327.1 | 1.51× faster |
| iterable | 1,024 elements | 126.4 | 83.9 | 1.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,603.1 | 16,982.1 | 1.51× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,693.0 | 1,121.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,723.0 | 3,127.5 | 1.51× faster |
| abs | 1,024 elements | 574.4 | 380.3 | 1.51× faster |
| iterable | 3 elements | 127.0 | 84.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,688.5 | 3,100.5 | 1.51× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 919.5 | 607.0 | 1.51× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,798.5 | 1,187.0 | 1.52× faster |
| integer operator.negative | 1,024 elements, int64 | 572.7 | 377.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,789.0 | 2,493.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,931.5 | 3,228.5 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,384.7 | 1,559.8 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,441.0 | 941.5 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 957.3 | 624.8 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,396.6 | 1,558.4 | 1.54× faster |
| Arguments: fromiter count | 8 Python integers | 689.6 | 447.8 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,822.5 | 2,482.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,554.5 | 1,009.0 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 468.7 | 304.2 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,476.0 | 11,336.5 | 1.54× faster |
| Array method: min | 1,024 elements | 689.3 | 447.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.3 | 303.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,424.5 | 923.5 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,201.5 | 13,743.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,657.0 | 10,795.5 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,427.0 | 924.5 | 1.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,611.0 | 2,336.0 | 1.55× faster |
| frombuffer | 1,024 elements | 247.9 | 159.9 | 1.55× faster |
| Arguments: take wrap | 8 × 3, float64 | 986.4 | 636.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,275.5 | 2,111.0 | 1.55× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,082.0 | 696.8 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,443.5 | 929.5 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,952.0 | 3,183.5 | 1.56× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,087.8 | 698.9 | 1.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 824.3 | 529.4 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,563.5 | 1,004.0 | 1.56× faster |
| concatenate | 3 elements | 578.6 | 370.7 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,968.0 | 11,503.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.2 | 256.2 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,221.0 | 13,569.0 | 1.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,512.5 | 2,241.0 | 1.57× faster |
| zeros | 1,024 elements | 291.1 | 185.6 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,579.0 | 1,005.5 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,241.0 | 2,061.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,070.5 | 13,998.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,502.0 | 949.0 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 967.4 | 610.0 | 1.59× faster |
| integer operator.add | 1,024 elements, int64 | 832.0 | 523.8 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,026.0 | 2,529.0 | 1.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,505.0 | 945.0 | 1.59× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,459.5 | 915.0 | 1.60× faster |
| indices | 32 × 32 | 3,174.2 | 1,989.9 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 785.8 | 492.3 | 1.60× faster |
| in-place floor divide | 1,024 elements | 2,027.0 | 1,269.5 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,429.0 | 12,165.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,392.5 | 13,383.5 | 1.60× faster |
| nvarray | 3 elements | 169.2 | 105.8 | 1.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,477.0 | 1,544.4 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,813.5 | 11,699.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,433.0 | 12,075.5 | 1.61× faster |
| frombuffer | 3 elements | 258.5 | 160.3 | 1.61× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,324.0 | 821.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,069.6 | 662.7 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.2 | 240.5 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,068.5 | 2,517.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.5 | 938.0 | 1.62× faster |
| flip | 1,024 elements | 419.3 | 258.9 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 693.7 | 428.0 | 1.62× faster |
| bitwise and | 1,024 elements | 685.5 | 422.7 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,885.5 | 11,645.0 | 1.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 844.3 | 520.4 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 976.2 | 600.9 | 1.62× faster |
| flip | 3 elements | 420.1 | 258.1 | 1.63× faster |
| absolute | 1,024 elements | 621.3 | 380.2 | 1.63× faster |
| bitwise xor | 1,024 elements | 690.2 | 421.7 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,516.5 | 2,758.0 | 1.64× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 675.9 | 412.5 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.0 | 734.0 | 1.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,693.5 | 2,251.5 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 741.5 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.5 | 734.5 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,934.0 | 10,899.5 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,535.5 | 933.0 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.5 | 745.5 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 725.9 | 439.3 | 1.65× faster |
| bitwise or | 1,024 elements | 693.6 | 419.2 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,615.0 | 2,783.5 | 1.66× faster |
| empty | 3 elements | 167.0 | 100.7 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 976.0 | 588.0 | 1.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,242.5 | 748.5 | 1.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,286.0 | 3,785.5 | 1.66× faster |
| zeros | 3 elements | 196.8 | 118.3 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 683.7 | 410.8 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,818.6 | 5,293.1 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,144.0 | 4,877.5 | 1.67× faster |
| ndim | 1,024 elements | 179.3 | 107.3 | 1.67× faster |
| fromiter | 3 elements | 532.2 | 317.8 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,390.5 | 2,023.0 | 1.68× faster |
| operator.xor | 1,024 elements | 695.9 | 415.1 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,014.5 | 4,767.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,452.8 | 2,050.7 | 1.68× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,238.0 | 735.0 | 1.68× faster |
| Array method: max | 1,024 elements | 689.0 | 408.3 | 1.69× faster |
| array | 3 elements | 318.9 | 188.9 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,240.5 | 733.5 | 1.69× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 957.5 | 566.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,205.0 | 10,152.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,414.2 | 1,419.9 | 1.70× faster |
| empty | 1,024 elements | 197.5 | 116.1 | 1.70× faster |
| logical or | 1,024 elements | 1,621.6 | 952.0 | 1.70× faster |
| var | 1,024 elements | 10,234.9 | 6,008.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,188.5 | 3,631.5 | 1.70× faster |
| where(condition): 1d | 8 elements | 372.8 | 218.4 | 1.71× faster |
| diagonal | 32 × 32 | 607.7 | 356.0 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 736.5 | 430.9 | 1.71× faster |
| diagonal | 1 × 3 | 610.9 | 357.4 | 1.71× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,360.0 | 795.5 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,255.5 | 731.0 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.0 | 715.0 | 1.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,139.2 | 1,818.8 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 714.0 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.0 | 731.0 | 1.73× faster |
| copysign | 1,024 elements | 1,278.3 | 738.6 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,228.0 | 1,285.5 | 1.73× faster |
| copysign | 3 elements | 395.8 | 228.3 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,802.3 | 2,192.8 | 1.73× faster |
| interp.periodic | 1,024 elements | 38,144.7 | 21,977.7 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,230.5 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,026.0 | 586.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,585.0 | 2,047.5 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 638.5 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,646.9 | 4,922.9 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,910.0 | 2,222.0 | 1.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,218.8 | 2,394.7 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,661.0 | 2,645.5 | 1.76× faster |
| exp | 1,024 elements | 6,046.2 | 3,430.3 | 1.76× faster |
| integer absolute | 1,024 elements, int64 | 1,127.6 | 639.4 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,936.0 | 9,572.5 | 1.77× faster |
| size | 3 elements | 217.8 | 123.1 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.0 | 734.5 | 1.77× faster |
| add | 3 elements | 369.7 | 208.2 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,284.0 | 723.0 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,040.5 | 3,958.7 | 1.78× faster |
| multiply | 3 elements | 369.5 | 207.6 | 1.78× faster |
| subtract | 3 elements | 368.5 | 207.0 | 1.78× faster |
| size | 1,024 elements | 218.0 | 122.4 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 731.0 | 1.79× faster |
| in-place power | 1,024 elements | 830.0 | 464.0 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.5 | 734.0 | 1.79× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.5 | 744.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 447.0 | 249.5 | 1.79× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,150.8 | 1,758.1 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,288.5 | 2,391.0 | 1.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 926.2 | 514.6 | 1.80× faster |
| empty like | 3 elements | 285.5 | 158.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,064.0 | 2,808.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.0 | 703.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 398.4 | 220.7 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 503.8 | 278.9 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,908.5 | 12,119.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,674.0 | 2,030.5 | 1.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.5 | 741.5 | 1.81× faster |
| fmax | 3 elements | 427.3 | 235.6 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 716.5 | 1.81× faster |
| Output reuse: take | 8 × 3, float64 | 1,531.5 | 844.0 | 1.81× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,147.5 | 2,285.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,192.0 | 2,859.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,252.5 | 3,443.0 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 441.0 | 242.8 | 1.82× faster |
| fabs | 3 elements | 361.1 | 198.7 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.5 | 534.0 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 2,935.3 | 1,613.7 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,862.5 | 2,672.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,919.5 | 4,901.5 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,093.0 | 2,248.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,670.0 | 4,762.5 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,657.0 | 14,088.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,301.0 | 714.0 | 1.82× faster |
| fmin | 3 elements | 430.3 | 235.8 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,721.5 | 13,545.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,406.5 | 13,919.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,304.0 | 713.0 | 1.83× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,052.9 | 575.4 | 1.83× faster |
| Array method: copy | 3 elements | 242.8 | 132.4 | 1.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,294.0 | 2,886.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,979.0 | 13,619.5 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,983.0 | 9,801.5 | 1.83× faster |
| bincount | 3 elements | 353.0 | 192.4 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,971.0 | 2,705.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,336.0 | 12,147.0 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,279.5 | 695.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,667.5 | 4,702.5 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 457.5 | 248.0 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.8 | 204.2 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,662.5 | 3,068.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,540.5 | 11,666.0 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,298.0 | 702.5 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,173.5 | 2,258.0 | 1.85× faster |
| var | 3 elements | 8,547.4 | 4,622.0 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 711.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,560.0 | 11,624.5 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,047.5 | 10,265.5 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,151.0 | 2,237.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,261.0 | 2,834.5 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 448.1 | 241.4 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,945.0 | 10,204.5 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,980.0 | 1,603.5 | 1.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,959.7 | 1,054.3 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,195.0 | 9,785.5 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,923.5 | 2,108.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,106.0 | 12,411.5 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.5 | 717.0 | 1.86× faster |
| Array method: all | 1,024 elements | 1,314.2 | 704.9 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,982.0 | 2,135.5 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,506.0 | 9,372.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,690.5 | 2,507.5 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,361.0 | 726.5 | 1.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 702.7 | 375.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,586.0 | 2,447.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,949.5 | 2,104.0 | 1.88× faster |
| sinh | 3 elements | 404.6 | 215.4 | 1.88× faster |
| atleast 2d | 1,024 elements | 479.9 | 255.4 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,598.0 | 3,505.5 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 471.5 | 250.5 | 1.88× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,312.5 | 1,228.5 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,372.5 | 729.0 | 1.88× faster |
| atleast 2d | 3 elements | 480.6 | 255.0 | 1.88× faster |
| Array method: flatten | 3 elements | 259.9 | 137.7 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,379.5 | 1,790.0 | 1.89× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 457.9 | 242.3 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,412.5 | 2,332.5 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 706.0 | 373.1 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,051.5 | 555.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,729.5 | 2,497.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 633.0 | 1.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 702.1 | 370.6 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.5 | 574.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,422.5 | 1,805.5 | 1.90× faster |
| Output reuse: concatenate | 8 × 3, float64 | 770.6 | 406.2 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,283.0 | 4,892.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,841.5 | 2,550.5 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,636.0 | 2,968.0 | 1.90× faster |
| sin out | 8 elements | 425.9 | 223.9 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,893.0 | 2,567.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,906.0 | 2,570.5 | 1.91× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 436.5 | 228.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,775.5 | 2,495.5 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,912.5 | 2,044.0 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,100.0 | 12,586.0 | 1.91× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 446.0 | 232.5 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,865.5 | 2,012.0 | 1.92× faster |
| Output reuse: divide | 8 × 3, float64 | 632.5 | 328.7 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,132.5 | 2,665.5 | 1.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,311.0 | 679.5 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,372.5 | 12,111.5 | 1.93× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,282.5 | 1,181.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,018.0 | 2,594.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,988.5 | 2,578.0 | 1.94× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 467.5 | 241.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,673.5 | 2,923.5 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,706.8 | 2,425.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,871.0 | 2,508.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,681.5 | 2,922.0 | 1.94× faster |
| negative | 1,024 elements | 581.2 | 298.7 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,388.5 | 12,014.5 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.5 | 822.0 | 1.95× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,567.5 | 805.0 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,368.0 | 702.0 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,290.0 | 1,685.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,318.5 | 3,746.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,457.0 | 2,278.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,969.5 | 1,517.0 | 1.96× faster |
| nvarray | 1,024 elements | 326.0 | 166.5 | 1.96× faster |
| rint | 3 elements | 361.4 | 184.5 | 1.96× faster |
| log | 1,024 elements | 9,101.4 | 4,643.5 | 1.96× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,179.5 | 601.0 | 1.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,373.0 | 698.5 | 1.97× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,428.5 | 726.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,259.0 | 2,673.0 | 1.97× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,452.5 | 738.0 | 1.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,283.5 | 1,667.5 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.1 | 202.5 | 1.97× faster |
| fmin.different | 3 elements | 389.6 | 197.6 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 638.7 | 323.4 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 288.1 | 145.7 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,589.0 | 803.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,192.0 | 2,624.0 | 1.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,189.0 | 2,115.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 396.2 | 199.9 | 1.98× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,745.0 | 5,925.1 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 605.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 399.4 | 201.3 | 1.98× faster |
| arctan2 | 3 elements | 400.0 | 201.4 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,260.5 | 1,640.0 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.5 | 551.0 | 1.99× faster |
| expm1 | 3 elements | 375.5 | 188.7 | 1.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,253.5 | 629.5 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 198.9 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.5 | 554.5 | 2.00× faster |
| Array method: copy | 1,024 elements | 412.0 | 206.4 | 2.00× faster |
| 2D vector addition | pre-existing rows | 398.9 | 199.8 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,252.0 | 3,630.5 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,219.0 | 2,109.5 | 2.00× faster |
| divide | 3 elements | 357.0 | 178.5 | 2.00× faster |
| true divide | 3 elements | 356.8 | 178.4 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,352.5 | 1,676.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.5 | 559.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 199.2 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,373.5 | 1,685.5 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,303.5 | 2,150.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,597.0 | 2,296.0 | 2.00× faster |
| degrees | 3 elements | 328.6 | 163.9 | 2.00× faster |
| log10 | 3 elements | 441.0 | 219.3 | 2.01× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,767.0 | 1,873.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,726.5 | 2,844.5 | 2.01× faster |
| rad2deg | 3 elements | 328.2 | 163.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,030.0 | 2,994.5 | 2.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,073.5 | 532.5 | 2.02× faster |
| logical xor | 3 elements | 381.9 | 189.4 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,498.0 | 2,725.0 | 2.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.0 | 557.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,981.5 | 2,961.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,787.5 | 2,864.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,528.0 | 10,653.0 | 2.02× faster |
| cumprod | 1,024 elements | 5,156.0 | 2,551.0 | 2.02× faster |
| Output reuse: multiply | 8 × 3, float64 | 640.9 | 316.9 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,647.5 | 2,298.0 | 2.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,053.0 | 2,498.0 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,357.0 | 670.0 | 2.03× faster |
| empty like | 1,024 elements | 317.2 | 156.4 | 2.03× faster |
| deg2rad | 3 elements | 328.6 | 162.0 | 2.03× faster |
| where(condition): 2d | 8 × 2 | 660.5 | 325.6 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,979.5 | 3,439.5 | 2.03× faster |
| column stack | 1,024 elements | 2,803.1 | 1,381.2 | 2.03× faster |
| radians | 3 elements | 328.1 | 160.9 | 2.04× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.9 | 319.2 | 2.04× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 721.0 | 353.5 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,031.2 | 1,973.8 | 2.04× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.5 | 551.0 | 2.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.5 | 543.5 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.5 | 559.0 | 2.04× faster |
| nonzero | 1,024 elements | 2,924.1 | 1,430.2 | 2.04× faster |
| logical or | 3 elements | 385.4 | 188.4 | 2.05× faster |
| arcsin | 3 elements | 373.3 | 182.3 | 2.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,440.8 | 6,070.4 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 1,437.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 1,435.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,719.5 | 2,296.0 | 2.06× faster |
| arange | 1,024 elements | 683.3 | 332.2 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,505.0 | 2,673.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,392.5 | 6,016.0 | 2.06× faster |
| prod | 1,024 elements | 2,352.4 | 1,141.8 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,412.5 | 685.5 | 2.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,393.0 | 675.0 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.0 | 547.0 | 2.06× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,311.5 | 1,119.0 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 547.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,076.5 | 2,456.5 | 2.07× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,320.2 | 1,122.5 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,798.0 | 3,285.5 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,617.0 | 2,229.5 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,809.5 | 3,286.5 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.0 | 552.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,526.5 | 1,700.0 | 2.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,212.5 | 584.5 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,674.0 | 2,249.5 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,919.5 | 1,405.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,581.0 | 2,204.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,550.0 | 2,186.5 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,621.0 | 2,220.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,386.7 | 665.6 | 2.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,755.7 | 13,314.5 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,394.0 | 668.6 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,811.5 | 1,826.5 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.0 | 656.5 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,525.0 | 1,688.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,278.5 | 1,568.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,197.5 | 2,485.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,025.5 | 1,446.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,413.0 | 2,106.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,559.0 | 2,174.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,966.0 | 937.0 | 2.10× faster |
| operator.divmod | 3 elements | 985.5 | 469.3 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 384.1 | 182.9 | 2.10× faster |
| Array method: flatten | 1,024 elements | 437.4 | 208.1 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,310.5 | 1,573.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,314.5 | 2,524.5 | 2.11× faster |
| arange | 3 elements | 354.1 | 167.5 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,319.0 | 2,515.5 | 2.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 62,704.9 | 29,639.3 | 2.12× faster |
| signbit | 3 elements | 363.4 | 171.6 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,375.0 | 649.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,393.0 | 2,542.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,621.0 | 2,177.5 | 2.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 711.1 | 334.7 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,962.5 | 2,805.5 | 2.13× faster |
| integer divmod | 3 elements, int64 | 954.4 | 448.4 | 2.13× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,044.5 | 960.5 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,716.5 | 10,196.0 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,981.0 | 929.0 | 2.13× faster |
| Array method: astype | 3 elements | 308.4 | 144.6 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.5 | 556.5 | 2.14× faster |
| nonzero | 3 elements | 505.8 | 236.6 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,427.9 | 667.8 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,826.0 | 10,204.5 | 2.14× faster |
| exp | 3 elements | 386.5 | 180.6 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,596.5 | 10,556.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,070.0 | 499.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,363.5 | 1,568.5 | 2.14× faster |
| integer remainder | 3 elements, int64 | 382.8 | 178.5 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 728.5 | 339.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,281.5 | 1,528.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,027.0 | 1,409.0 | 2.15× faster |
| integer mod | 3 elements, int64 | 383.9 | 178.6 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 403.6 | 187.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,089.0 | 1,898.5 | 2.15× faster |
| argmax | 1,024 elements | 1,115.0 | 516.7 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,106.5 | 2,829.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,606.0 | 1,670.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,402.0 | 2,501.5 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,180.5 | 1,934.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,539.0 | 2,099.5 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 744.0 | 344.0 | 2.16× faster |
| Output reuse: rint | 8 × 3, float64 | 375.2 | 173.4 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,791.0 | 1,751.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 517.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.7 | 178.5 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.5 | 519.0 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,403.1 | 2,491.3 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.0 | 562.5 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,578.5 | 727.0 | 2.17× faster |
| isfinite | 3 elements | 377.3 | 173.5 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,978.0 | 1,366.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,267.5 | 1,499.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,445.0 | 1,578.5 | 2.18× faster |
| copy | 3 elements | 427.9 | 195.8 | 2.19× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.6 | 173.6 | 2.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,367.5 | 12,053.6 | 2.19× faster |
| right shift | 3 elements | 362.8 | 165.8 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,774.5 | 2,181.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,289.5 | 1,502.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,770.5 | 1,720.5 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,858.0 | 2,216.5 | 2.19× faster |
| Output reuse: floor | 8 × 3, float64 | 387.6 | 176.8 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.5 | 511.5 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 511.5 | 2.19× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.0 | 587.0 | 2.20× faster |
| isinf | 3 elements | 377.5 | 171.9 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,852.5 | 2,209.0 | 2.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 708.7 | 322.6 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,287.5 | 586.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 507.5 | 2.20× faster |
| squared distance | 1,024 elements | 1,672.9 | 760.4 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.0 | 521.5 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.0 | 2,217.5 | 2.20× faster |
| transpose | 16 × 64 | 361.0 | 163.7 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,957.0 | 2,247.5 | 2.21× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.5 | 593.5 | 2.21× faster |
| bitwise xor | 3 elements | 364.3 | 165.1 | 2.21× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 574.0 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,474.0 | 667.5 | 2.21× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.5 | 170.4 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 399.7 | 180.9 | 2.21× faster |
| bitwise and | 3 elements | 363.4 | 164.4 | 2.21× faster |
| bitwise or | 3 elements | 364.1 | 164.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,614.5 | 2,083.5 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.5 | 565.5 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,519.0 | 685.0 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.4 | 176.7 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,181.5 | 22,576.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.5 | 562.0 | 2.22× faster |
| integer power | 3 elements, int64 | 363.0 | 163.1 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,905.5 | 8,044.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 366.1 | 164.4 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 563.0 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.0 | 519.0 | 2.23× faster |
| Output reuse: isinf | 8 × 3, float64 | 393.4 | 176.6 | 2.23× faster |
| integer pow | 3 elements, int64 | 363.0 | 162.9 | 2.23× faster |
| integer less equal | 3 elements, int64 | 368.2 | 165.2 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,344.0 | 603.0 | 2.23× faster |
| left shift | 3 elements | 368.0 | 165.1 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,875.5 | 2,187.0 | 2.23× faster |
| isnan | 3 elements | 377.6 | 169.3 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,593.4 | 7,438.3 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 578.0 | 2.23× faster |
| integer less | 3 elements, int64 | 365.2 | 163.6 | 2.23× faster |
| integer equal | 3 elements, int64 | 367.9 | 164.8 | 2.23× faster |
| ceil | 3 elements | 338.7 | 151.7 | 2.23× faster |
| floor | 3 elements | 338.9 | 151.6 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,429.5 | 22,545.5 | 2.24× faster |
| searchsorted | 1,024 elements | 13,750.6 | 6,145.8 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 366.4 | 163.7 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.0 | 514.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,684.5 | 2,091.5 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,355.5 | 1,497.0 | 2.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.5 | 2,038.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,808.0 | 2,143.5 | 2.24× faster |
| arctan | 3 elements | 1,022.4 | 455.6 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.0 | 595.5 | 2.25× faster |
| integer not equal | 3 elements, int64 | 368.8 | 163.9 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.0 | 573.5 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,087.5 | 1,370.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.5 | 562.5 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.0 | 517.5 | 2.26× faster |
| array equal | 1,024 elements | 1,636.6 | 724.4 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 758.5 | 335.5 | 2.26× faster |
| where | 1,024 elements | 1,726.6 | 763.4 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 378.0 | 167.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,892.0 | 2,161.0 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,434.5 | 1,516.5 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,476.0 | 651.6 | 2.27× faster |
| sqrt out | 8 elements | 370.0 | 163.3 | 2.27× faster |
| not equal | 3 elements | 377.1 | 166.4 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,363.5 | 1,483.5 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.5 | 576.5 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 390.2 | 172.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,874.0 | 825.5 | 2.27× faster |
| flatnonzero | 1,024 elements | 3,462.3 | 1,524.6 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,330.0 | 585.5 | 2.27× faster |
| less equal | 3 elements | 378.5 | 166.6 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 386.3 | 170.0 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.0 | 585.5 | 2.27× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,384.3 | 1,048.7 | 2.27× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,191.1 | 962.2 | 2.28× faster |
| hypot | 3 elements | 382.6 | 168.0 | 2.28× faster |
| Output reuse: negative | 8 × 3, float64 | 390.2 | 171.3 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,012.0 | 2,199.5 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,667.5 | 8,187.5 | 2.28× faster |
| greater | 3 elements | 391.1 | 171.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,829.0 | 1,679.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,293.5 | 566.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,878.5 | 1,696.5 | 2.29× faster |
| 3D vector component-wise division | pre-existing rows | 385.8 | 168.5 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,011.5 | 2,188.5 | 2.29× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,592.5 | 2,441.6 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,913.5 | 834.5 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.0 | 564.5 | 2.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 754.0 | 328.5 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 579.5 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.5 | 564.5 | 2.30× faster |
| equal | 3 elements | 384.5 | 166.9 | 2.30× faster |
| cos | 3 elements | 342.2 | 148.4 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,190.0 | 1,379.0 | 2.31× faster |
| tan | 3 elements | 343.8 | 148.4 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,732.5 | 1,176.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,572.0 | 1,968.0 | 2.32× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,011.8 | 1,722.2 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 385.2 | 165.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,958.5 | 2,127.5 | 2.33× faster |
| Array protocol: pickle | 3 int64 elements | 4,262.3 | 1,828.1 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,962.5 | 2,126.5 | 2.33× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 844.3 | 361.6 | 2.33× faster |
| integer add | 3 elements, int64 | 366.3 | 156.5 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,864.0 | 1,223.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 772.5 | 330.0 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,833.0 | 2,064.5 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,353.5 | 578.0 | 2.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.0 | 170.7 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 563.0 | 2.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.5 | 491.5 | 2.35× faster |
| operator.floordiv | 3 elements | 414.9 | 176.4 | 2.35× faster |
| sin | 3 elements | 341.6 | 145.0 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 569.0 | 2.36× faster |
| integer multiply | 3 elements, int64 | 367.3 | 155.6 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.5 | 555.0 | 2.36× faster |
| asarray | 1,024 elements | 204.7 | 86.6 | 2.36× faster |
| less | 3 elements | 391.0 | 165.3 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,338.0 | 1,833.5 | 2.37× faster |
| minimum | 3 elements | 381.0 | 161.0 | 2.37× faster |
| Output reuse: vecdot | 8 × 3, float64 | 938.3 | 396.3 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,333.0 | 561.5 | 2.37× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,466.5 | 11,133.7 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,503.0 | 632.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.5 | 567.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,806.5 | 1,180.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,053.0 | 1,703.0 | 2.38× faster |
| integer subtract | 3 elements, int64 | 369.8 | 155.2 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,053.5 | 2,120.5 | 2.38× faster |
| diff | 1,024 elements | 2,143.3 | 898.9 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,498.0 | 1,885.5 | 2.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.5 | 494.0 | 2.39× faster |
| arccos | 3 elements | 337.0 | 141.2 | 2.39× faster |
| maximum | 3 elements | 380.2 | 159.3 | 2.39× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,443.5 | 604.5 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,036.5 | 2,105.5 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,416.0 | 2,263.5 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,307.5 | 546.0 | 2.39× faster |
| copy | 1,024 elements | 637.9 | 266.2 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,841.0 | 7,442.5 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,397.0 | 1,417.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,424.0 | 2,257.5 | 2.40× faster |
| array equiv | 1,024 elements | 1,973.3 | 820.9 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,359.0 | 563.5 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 406.7 | 168.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,042.5 | 7,475.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,399.5 | 579.5 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,463.0 | 2,260.0 | 2.42× faster |
| shape | 1,024 elements | 203.3 | 84.1 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,402.5 | 2,231.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,861.0 | 1,181.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,379.0 | 569.0 | 2.42× faster |
| divmod | 3 elements | 938.0 | 386.9 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,416.5 | 1,820.5 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,183.0 | 10,792.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 673.5 | 277.5 | 2.43× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 777.0 | 320.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 806.8 | 331.6 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,404.5 | 1,808.5 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,433.5 | 2,230.0 | 2.44× faster |
| shape | 3 elements | 203.4 | 83.4 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,682.5 | 1,502.5 | 2.45× faster |
| result type | 3 elements | 184.1 | 75.1 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,934.5 | 789.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,170.5 | 3,330.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,300.5 | 10,312.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,627.5 | 7,587.5 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,536.0 | 10,390.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,251.5 | 3,354.0 | 2.46× faster |
| transpose | 1 × 3 | 361.2 | 146.8 | 2.46× faster |
| result type | 1,024 elements | 185.3 | 75.3 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 742.5 | 301.5 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,395.8 | 971.0 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 971.0 | 393.5 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,917.5 | 1,587.0 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,344.5 | 544.5 | 2.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,383.0 | 560.0 | 2.47× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 916.0 | 370.8 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,960.5 | 1,603.0 | 2.47× faster |
| log10 | 1,024 elements | 15,298.1 | 6,191.7 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,649.0 | 10,754.5 | 2.48× faster |
| operator.xor | 3 elements | 396.9 | 160.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 682.5 | 275.0 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,927.5 | 776.5 | 2.48× faster |
| vstack | 1,024 elements | 2,353.5 | 947.5 | 2.48× faster |
| bitwise not | 3 elements | 329.9 | 132.8 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 675.0 | 271.5 | 2.49× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,322.3 | 531.8 | 2.49× faster |
| bitwise invert | 3 elements | 329.8 | 132.6 | 2.49× faster |
| Array protocol: iter | 1,024 int64 elements | 29,494.2 | 11,849.8 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 752.5 | 302.0 | 2.49× faster |
| isscalar | 3 elements | 681.8 | 273.5 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 385.9 | 154.8 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,340.0 | 537.5 | 2.49× faster |
| isscalar | 1,024 elements | 681.4 | 273.1 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 376.1 | 150.7 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.6 | 157.7 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 701.5 | 281.0 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 395.2 | 158.3 | 2.50× faster |
| operator.right shift | 3 elements | 396.8 | 158.5 | 2.50× faster |
| integer pow | 1,024 elements, int64 | 2,473.3 | 987.6 | 2.50× faster |
| invert | 3 elements | 330.1 | 131.8 | 2.50× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.0 | 157.6 | 2.51× faster |
| integer power | 1,024 elements, int64 | 2,475.4 | 987.6 | 2.51× faster |
| integer operator.less | 3 elements, int64 | 395.1 | 157.6 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 394.5 | 157.3 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,164.6 | 862.2 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,787.5 | 1,508.0 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,571.5 | 625.5 | 2.51× faster |
| unravel index | 3 elements | 778.8 | 309.8 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.0 | 1,809.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 760.0 | 302.0 | 2.52× faster |
| positive | 3 elements | 334.3 | 132.8 | 2.52× faster |
| around.decimals | 3 elements | 2,218.7 | 881.3 | 2.52× faster |
| integer operator.less equal | 3 elements, int64 | 396.8 | 157.6 | 2.52× faster |
| logical and | 3 elements | 392.2 | 155.7 | 2.52× faster |
| operator.left shift | 3 elements | 399.5 | 158.5 | 2.52× faster |
| integer operator.equal | 3 elements, int64 | 397.8 | 157.7 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,106.5 | 438.0 | 2.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 61,433.5 | 24,287.5 | 2.53× faster |
| Output reuse: take | 512 × 3, float64 | 3,535.3 | 1,396.2 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,378.5 | 544.0 | 2.53× faster |
| sign | 3 elements | 341.5 | 134.7 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 949.5 | 374.5 | 2.54× faster |
| integer operator.not equal | 3 elements, int64 | 397.7 | 156.8 | 2.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.5 | 462.0 | 2.54× faster |
| integer positive | 3 elements, int64 | 337.6 | 132.9 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 938.5 | 369.0 | 2.54× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,483.5 | 583.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,634.5 | 1,821.0 | 2.55× faster |
| interp.unordered | 3 elements | 795.3 | 312.3 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,653.0 | 2,218.0 | 2.55× faster |
| greater equal | 3 elements | 428.1 | 167.9 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.0 | 1,801.0 | 2.55× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,481.0 | 579.5 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,012.5 | 1,177.0 | 2.56× faster |
| random.rand | 3 elements | 518.1 | 202.1 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,700.5 | 2,221.0 | 2.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,909.7 | 3,470.1 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,375.5 | 535.5 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 892.0 | 346.5 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,521.0 | 1,756.0 | 2.57× faster |
| in-place mod | 3 elements | 917.0 | 356.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,255.5 | 2,039.5 | 2.58× faster |
| logical not | 3 elements | 335.7 | 130.2 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,027.5 | 1,173.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 942.5 | 364.5 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,584.0 | 612.0 | 2.59× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,707.7 | 1,432.4 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,052.5 | 6,968.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 925.0 | 357.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,906.0 | 1,121.5 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,391.0 | 1,693.0 | 2.59× faster |
| log1p | 1,024 elements | 8,542.0 | 3,292.2 | 2.59× faster |
| unique: return counts | 512 elements | 12,527.9 | 4,826.6 | 2.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 698.5 | 269.0 | 2.60× faster |
| interp | 3 elements | 798.9 | 307.6 | 2.60× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,061.4 | 793.0 | 2.60× faster |
| arcsinh | 1,024 elements | 23,594.8 | 9,067.8 | 2.60× faster |
| in-place right shift | 1,024 elements | 1,360.0 | 522.5 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,411.0 | 1,694.5 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,519.0 | 583.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,411.5 | 2,076.0 | 2.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,033.4 | 780.0 | 2.61× faster |
| integer minimum | 3 elements, int64 | 373.8 | 143.3 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,387.0 | 531.5 | 2.61× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,509.3 | 578.3 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,736.0 | 2,961.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,458.5 | 2,089.0 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 602.5 | 230.5 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,442.5 | 1,698.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,413.5 | 9,331.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 336.0 | 128.4 | 2.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,075.0 | 8,049.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,381.5 | 527.5 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 911.5 | 348.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,020.5 | 2,679.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,084.0 | 1,176.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,421.0 | 2,067.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 959.0 | 365.5 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,455.0 | 554.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,454.0 | 9,317.0 | 2.62× faster |
| integer negative | 3 elements, int64 | 345.0 | 131.4 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,387.0 | 1,670.5 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,430.5 | 1,687.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,184.0 | 1,212.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,382.0 | 8,899.0 | 2.63× faster |
| Output reuse: round | 8 × 3, float64 | 944.4 | 359.1 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,399.5 | 1,671.0 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 395.2 | 150.1 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,407.0 | 1,673.5 | 2.63× faster |
| repeat | 1,024 elements | 2,856.2 | 1,082.2 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,753.0 | 2,937.5 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,427.0 | 1,675.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.5 | 1,210.5 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,825.5 | 1,825.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,872.5 | 2,219.0 | 2.65× faster |
| integer maximum | 3 elements, int64 | 374.9 | 141.6 | 2.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,431.5 | 540.5 | 2.65× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,390.5 | 525.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,112.0 | 1,173.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,878.5 | 2,212.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 895.5 | 337.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,543.5 | 8,855.0 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,344.5 | 9,530.5 | 2.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,094.0 | 1,161.5 | 2.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,983.5 | 2,619.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 905.5 | 339.5 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 745.5 | 279.5 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,401.0 | 525.0 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,217.7 | 3,449.4 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.0 | 535.5 | 2.68× faster |
| round.decimals | 3 elements | 2,255.9 | 842.8 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,502.0 | 560.5 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 930.0 | 347.0 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.0 | 523.0 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,508.5 | 562.0 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,682.0 | 2,113.0 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,982.5 | 9,283.5 | 2.69× faster |
| log2 | 3 elements | 620.5 | 230.3 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,526.5 | 1,680.0 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,849.0 | 6,994.5 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,748.5 | 1,388.5 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,684.0 | 2,104.0 | 2.70× faster |
| argmin | 1,024 elements | 1,117.2 | 413.2 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.5 | 1,402.5 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,792.3 | 3,988.7 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,319.5 | 1,593.5 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,621.0 | 1,704.0 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,592.0 | 6,849.0 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,924.1 | 1,812.7 | 2.72× faster |
| integer operator.multiply | 3 elements, int64 | 397.5 | 146.3 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,766.5 | 1,385.0 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,140.5 | 7,034.0 | 2.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,040.0 | 749.0 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,763.5 | 1,381.0 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,473.5 | 540.0 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,458.0 | 534.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,043.0 | 2,945.0 | 2.73× faster |
| frombuffer.offset | 3 elements | 479.7 | 175.5 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,338.5 | 1,586.5 | 2.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,833.6 | 4,688.5 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,117.0 | 1,504.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,746.5 | 1,367.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,346.0 | 1,217.5 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,041.0 | 1,467.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,397.0 | 506.0 | 2.76× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 756.0 | 273.5 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,490.5 | 539.0 | 2.77× faster |
| integer operator.subtract | 3 elements, int64 | 404.0 | 146.0 | 2.77× faster |
| abs | 3 elements | 342.3 | 123.7 | 2.77× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 729.5 | 263.5 | 2.77× faster |
| sort | 3 elements, non-monotonic | 795.5 | 287.3 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,393.5 | 2,309.0 | 2.77× faster |
| arcsin | 1,024 elements | 6,754.3 | 2,438.1 | 2.77× faster |
| frombuffer.offset | 1,024 elements | 487.3 | 175.8 | 2.77× faster |
| arccos | 1,024 elements | 6,345.6 | 2,287.2 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,822.5 | 1,377.5 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,402.0 | 504.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,441.0 | 2,315.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 342.9 | 123.2 | 2.78× faster |
| absolute | 3 elements | 342.9 | 123.2 | 2.78× faster |
| dot | 1,024 elements | 640.8 | 230.1 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,484.5 | 532.5 | 2.79× faster |
| integer true divide | 3 elements, int64 | 821.5 | 294.5 | 2.79× faster |
| integer operator.invert | 3 elements, int64 | 349.9 | 125.4 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,412.0 | 2,297.5 | 2.79× faster |
| negative | 3 elements | 343.6 | 123.1 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,072.0 | 6,831.0 | 2.79× faster |
| argwhere | 1,024 elements | 5,248.3 | 1,877.5 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.5 | 519.5 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,501.0 | 536.0 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 342.7 | 122.3 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,433.5 | 511.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,366.5 | 1,198.5 | 2.81× faster |
| count nonzero | 3 elements | 273.4 | 97.3 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,467.5 | 522.0 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,499.7 | 533.0 | 2.81× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,369.0 | 486.5 | 2.81× faster |
| matmul | 1,024 elements | 939.6 | 333.8 | 2.81× faster |
| ones | 1,024 elements | 1,065.1 | 378.2 | 2.82× faster |
| operator.matmul | 1,024 elements | 829.6 | 294.5 | 2.82× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,452.5 | 515.5 | 2.82× faster |
| sqrt | 3 elements | 327.1 | 116.0 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 354.5 | 125.6 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,922.0 | 1,389.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,455.0 | 1,574.0 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 354.2 | 125.0 | 2.83× faster |
| integer divide | 3 elements, int64 | 833.7 | 293.9 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,945.0 | 1,387.5 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,459.0 | 513.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,504.0 | 2,285.5 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,241.6 | 436.0 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 984.5 | 345.5 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,343.5 | 2,224.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,191.5 | 2.85× faster |
| reshape | 1,024 elements | 709.1 | 248.4 | 2.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.5 | 502.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,475.5 | 516.0 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 357.3 | 124.9 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,471.0 | 2,261.0 | 2.86× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,560.6 | 3,336.4 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,335.0 | 1,163.0 | 2.87× faster |
| integer operator.add | 3 elements, int64 | 471.2 | 163.9 | 2.87× faster |
| column stack | 3 elements | 1,695.1 | 587.4 | 2.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,437.0 | 7,428.5 | 2.89× faster |
| integer operator.negative | 3 elements, int64 | 362.0 | 125.4 | 2.89× faster |
| squared length | 1,024 elements | 656.3 | 227.0 | 2.89× faster |
| inner | 1,024 elements | 829.4 | 286.5 | 2.89× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,560.3 | 538.4 | 2.90× faster |
| ptp | 1,024 elements | 2,426.0 | 836.3 | 2.90× faster |
| integer operator.absolute | 3 elements, int64 | 351.1 | 120.9 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,570.0 | 1,572.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,420.5 | 488.5 | 2.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,694.5 | 7,453.5 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,155.2 | 737.3 | 2.92× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,557.0 | 532.6 | 2.92× faster |
| linspace: dtype=bool | 512 samples | 6,404.9 | 2,190.5 | 2.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,571.7 | 3,267.6 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,455.5 | 496.5 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 589.2 | 200.8 | 2.93× faster |
| isneginf | 1,024 elements | 1,709.1 | 581.4 | 2.94× faster |
| Output reuse: maximum | 8 × 3, float64 | 651.0 | 221.1 | 2.94× faster |
| fliplr | 3 elements | 356.6 | 121.1 | 2.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,452.9 | 492.9 | 2.95× faster |
| distance | 1,024 elements | 2,372.7 | 803.4 | 2.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,569.0 | 5,270.5 | 2.95× faster |
| broadcast arrays | 3 elements | 1,050.6 | 355.4 | 2.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,619.5 | 885.6 | 2.96× faster |
| fliplr | 1,024 elements | 358.6 | 121.1 | 2.96× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,944.5 | 5,038.5 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,876.5 | 4,332.5 | 2.97× faster |
| broadcast arrays | 1,024 elements | 1,055.7 | 354.9 | 2.97× faster |
| linspace: dtype=float64 | 512 samples | 5,826.9 | 1,956.9 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,865.5 | 4,320.0 | 2.98× faster |
| in-place floor divide | 3 elements | 980.5 | 329.0 | 2.98× faster |
| Array method: sum | 1,024 elements | 737.7 | 247.3 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.0 | 1,522.0 | 2.98× faster |
| diag | 3 elements | 1,041.4 | 348.7 | 2.99× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,243.2 | 4,426.4 | 2.99× faster |
| flatnonzero | 3 elements | 960.7 | 320.6 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 668.6 | 222.9 | 3.00× faster |
| log | 3 elements | 550.1 | 183.1 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,168.1 | 721.3 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,476.0 | 491.0 | 3.01× faster |
| linspace: dtype=int64 | 512 samples | 7,239.4 | 2,404.7 | 3.01× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,178.5 | 1,387.0 | 3.01× faster |
| vstack | 3 elements | 1,809.4 | 600.2 | 3.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,968.5 | 1,314.5 | 3.02× faster |
| where | 3 elements | 1,044.2 | 345.7 | 3.02× faster |
| Array protocol: contains | 1,024 int64 elements | 1,724.3 | 570.5 | 3.02× faster |
| where(condition): 2d | 512 × 2 | 5,528.3 | 1,826.9 | 3.03× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,147.9 | 708.9 | 3.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,567.5 | 516.5 | 3.03× faster |
| arctan | 1,024 elements | 9,569.2 | 3,152.5 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,521.0 | 501.0 | 3.04× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,382.5 | 454.5 | 3.04× faster |
| bool | scalar 3 | 255.7 | 83.8 | 3.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,462.5 | 479.0 | 3.05× faster |
| Arguments: index range | 512 × 3, float64 | 27,011.1 | 8,832.2 | 3.06× faster |
| integer operator.true divide | 3 elements, int64 | 861.6 | 281.7 | 3.06× faster |
| bool | scalar 1,024 | 255.7 | 83.5 | 3.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,555.1 | 3,762.7 | 3.07× faster |
| stack | 1,024 elements | 2,578.2 | 838.9 | 3.07× faster |
| in-place bitwise and | 1,024 elements | 1,212.5 | 394.5 | 3.07× faster |
| eye | 2 × 2 | 1,005.8 | 327.1 | 3.07× faster |
| nanmin | 1,024 elements, finite/NaN | 2,771.0 | 900.8 | 3.08× faster |
| expm1 | 1,024 elements | 7,449.7 | 2,418.4 | 3.08× faster |
| integer positive | 1,024 elements, int64 | 602.7 | 195.2 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 651.5 | 210.7 | 3.09× faster |
| array equiv | 3 elements | 1,529.0 | 492.3 | 3.11× faster |
| round | 1,024 elements | 1,252.8 | 403.3 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,588.5 | 1,473.5 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,488.5 | 477.5 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 651.4 | 208.7 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,871.3 | 599.0 | 3.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,908.5 | 4,769.5 | 3.13× faster |
| 3D vector negation | pre-existing rows | 364.8 | 116.7 | 3.13× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,526.8 | 806.1 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,082.1 | 345.2 | 3.13× faster |
| reshape | 3 elements | 724.5 | 231.1 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,491.0 | 475.5 | 3.14× faster |
| Array method: prod | 3 elements | 643.7 | 205.2 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 645.9 | 205.8 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,538.0 | 490.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,936.0 | 1,571.5 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,847.3 | 587.9 | 3.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,941.0 | 1,254.0 | 3.14× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,647.1 | 1,795.7 | 3.14× faster |
| in-place left shift | 1,024 elements | 1,249.5 | 397.0 | 3.15× faster |
| 2D vector negation | pre-existing rows | 365.1 | 115.8 | 3.15× faster |
| diag | 32 elements | 1,390.2 | 440.8 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,931.0 | 1,244.5 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,528.5 | 483.5 | 3.16× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,931.2 | 926.6 | 3.16× faster |
| nanmax | 1,024 elements, finite/NaN | 2,796.4 | 881.9 | 3.17× faster |
| Array method: min | 3 elements | 523.6 | 164.9 | 3.18× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 368.8 | 116.0 | 3.18× faster |
| Array method: max | 3 elements | 523.0 | 164.5 | 3.18× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,824.0 | 4,974.0 | 3.18× faster |
| linspace: retstep=True | 512 samples | 5,338.0 | 1,677.0 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,502.5 | 472.0 | 3.18× faster |
| all | 1,024 elements | 2,049.6 | 642.7 | 3.19× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,097.6 | 970.2 | 3.19× faster |
| Output reuse: less | 8 × 3, float64 | 608.5 | 190.3 | 3.20× faster |
| Output reuse: greater equal | 8 × 3, float64 | 609.3 | 190.4 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 10,793.9 | 3,371.2 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,957.5 | 1,231.0 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,157.0 | 1,601.5 | 3.22× faster |
| log2 | 1,024 elements | 12,060.9 | 3,741.2 | 3.22× faster |
| diff | 3 elements | 1,675.9 | 519.6 | 3.23× faster |
| Output reuse: stack | 8 × 3, float64 | 2,265.7 | 702.0 | 3.23× faster |
| moveaxis | 16 × 64 | 2,126.8 | 658.8 | 3.23× faster |
| full | 1,024 elements | 961.9 | 297.7 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,053.2 | 634.9 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,946.5 | 1,220.0 | 3.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 606.0 | 187.3 | 3.24× faster |
| full like | 1,024 elements | 1,114.1 | 344.2 | 3.24× faster |
| around | 1,024 elements | 1,445.4 | 445.9 | 3.24× faster |
| Output reuse: fmax | 8 × 3, float64 | 668.8 | 205.3 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,524.5 | 3,835.5 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,220.0 | 372.5 | 3.28× faster |
| integer operator.positive | 1,024 elements, int64 | 599.1 | 182.9 | 3.28× faster |
| trace | 32 × 32 | 1,021.1 | 311.0 | 3.28× faster |
| isposinf | 1,024 elements | 2,124.1 | 645.7 | 3.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,521.5 | 462.0 | 3.29× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,873.6 | 568.9 | 3.29× faster |
| Output reuse: equal | 8 × 3, float64 | 631.0 | 191.3 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,640.0 | 3,523.5 | 3.30× faster |
| Output reuse: not equal | 8 × 3, float64 | 648.9 | 196.1 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,902.5 | 3,596.0 | 3.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,913.5 | 577.4 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.0 | 1,390.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,642.0 | 1,400.0 | 3.32× faster |
| ones like | 1,024 elements | 1,377.1 | 415.1 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,678.5 | 3,821.5 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,477.0 | 445.0 | 3.32× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,440.5 | 434.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,613.0 | 3,492.5 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.5 | 1,383.5 | 3.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,637.5 | 1,388.0 | 3.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,645.0 | 1,389.5 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,146.5 | 1,239.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,483.5 | 443.0 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,466.0 | 437.5 | 3.35× faster |
| cumsum | 1,024 elements | 3,916.4 | 1,168.2 | 3.35× faster |
| rollaxis | 1 × 3 | 611.7 | 182.2 | 3.36× faster |
| Output reuse: greater | 8 × 3, float64 | 638.4 | 190.1 | 3.36× faster |
| Output reuse: positive | 512 × 3, float64 | 999.8 | 297.7 | 3.36× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,378.0 | 410.0 | 3.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,625.5 | 1,374.5 | 3.37× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,289.0 | 383.0 | 3.37× faster |
| in-place power | 3 elements | 468.0 | 139.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,838.5 | 1,437.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,635.5 | 3,750.5 | 3.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,801.9 | 534.3 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,590.0 | 3,432.0 | 3.38× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,107.2 | 2,104.5 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,477.5 | 1,028.9 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,687.0 | 1,679.5 | 3.39× faster |
| Output reuse: less equal | 8 × 3, float64 | 632.9 | 186.9 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,751.0 | 1,697.0 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,040.5 | 1,192.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,005.5 | 1,476.5 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,798.5 | 3,775.0 | 3.39× faster |
| rollaxis | 16 × 64 | 617.2 | 182.0 | 3.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,702.0 | 1,681.0 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,618.1 | 4,004.9 | 3.40× faster |
| trace | 1 × 3 | 992.1 | 291.7 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,780.0 | 1,696.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,552.5 | 455.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,154.8 | 630.9 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,799.5 | 1,404.5 | 3.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,458.5 | 426.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,013.0 | 1,170.5 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,501.5 | 437.0 | 3.44× faster |
| eye | 32 × 32 | 1,438.4 | 418.2 | 3.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,516.5 | 440.5 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 899.8 | 261.2 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,188.1 | 923.7 | 3.45× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,414.2 | 699.0 | 3.45× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,454.5 | 420.5 | 3.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,989.0 | 6,064.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,124.5 | 3,213.5 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,475.0 | 423.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,794.0 | 3,367.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,234.0 | 3,205.0 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,600.5 | 5,591.0 | 3.51× faster |
| Output reuse: argmax | 8 × 3, float64 | 917.5 | 261.2 | 3.51× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,272.0 | 362.0 | 3.51× faster |
| Array method: any | 3 elements | 1,192.5 | 338.8 | 3.52× faster |
| cross | 1,024 × 3 | 22,695.3 | 6,442.5 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,050.5 | 3,415.0 | 3.53× faster |
| sin out | 512 elements | 4,010.1 | 1,134.7 | 3.53× faster |
| sin | 1,024 elements | 6,830.3 | 1,931.3 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,309.0 | 369.5 | 3.54× faster |
| intp | scalar 3 | 289.6 | 81.7 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,566.5 | 6,068.0 | 3.55× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,931.9 | 543.5 | 3.55× faster |
| hstack | 1,024 elements | 1,866.6 | 525.1 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,629.0 | 1,583.5 | 3.55× faster |
| rad2deg | 1,024 elements | 1,724.1 | 484.6 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,609.0 | 1,575.0 | 3.56× faster |
| int64 | scalar 1,024 | 289.5 | 81.2 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,149.0 | 3,125.5 | 3.57× faster |
| int64 | scalar 3 | 289.7 | 81.2 | 3.57× faster |
| intp | scalar 1,024 | 289.6 | 81.1 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,194.5 | 3,411.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,336.5 | 3,450.5 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,615.0 | 3,801.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,677.5 | 3,258.0 | 3.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 733.1 | 204.4 | 3.59× faster |
| amin | 1,024 elements | 1,420.1 | 395.8 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,300.0 | 3,147.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,474.5 | 1,802.5 | 3.59× faster |
| degrees | 1,024 elements | 1,732.1 | 482.2 | 3.59× faster |
| Arguments: index range | 8 × 3, float64 | 2,269.4 | 631.7 | 3.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,628.4 | 731.4 | 3.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,923.0 | 5,543.5 | 3.59× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,314.2 | 1,756.0 | 3.60× faster |
| Output reuse: cos | 512 × 3, float64 | 10,652.0 | 2,959.9 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,372.0 | 380.5 | 3.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,442.5 | 1,783.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,518.0 | 3,739.0 | 3.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,294.4 | 911.1 | 3.62× faster |
| ix  | 1,024 elements | 1,941.2 | 536.0 | 3.62× faster |
| take | 3 elements | 895.4 | 247.2 | 3.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,478.0 | 408.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,884.0 | 1,348.0 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,039.0 | 6,077.5 | 3.63× faster |
| array equal | 3 elements | 1,441.9 | 397.6 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,770.0 | 7,642.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,642.5 | 3,730.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,902.0 | 3,796.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,593.5 | 3,161.5 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 818.8 | 222.2 | 3.68× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,615.0 | 5,858.5 | 3.69× faster |
| in-place bitwise xor | 1,024 elements | 1,220.0 | 330.0 | 3.70× faster |
| Arguments: searchsorted right | 512 elements | 1,112.3 | 300.8 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,839.0 | 2,931.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,718.5 | 1,273.5 | 3.71× faster |
| ravel multi index | 3 elements | 967.6 | 260.9 | 3.71× faster |
| cos | 1,024 elements | 7,556.8 | 2,037.0 | 3.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,496.5 | 403.0 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 570.9 | 153.5 | 3.72× faster |
| Output reuse: sin | 512 × 3, float64 | 10,263.5 | 2,747.0 | 3.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,533.5 | 409.5 | 3.74× faster |
| Output reuse: tan | 512 × 3, float64 | 11,072.4 | 2,955.7 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,608.0 | 1,228.5 | 3.75× faster |
| ix  | 3 elements | 1,949.3 | 519.4 | 3.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 836.6 | 222.2 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 828.7 | 219.9 | 3.77× faster |
| linspace: endpoint=False | 512 samples | 4,777.1 | 1,266.8 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,823.0 | 3,397.5 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,044.0 | 3,451.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,030.5 | 1,064.0 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,994.5 | 1,047.5 | 3.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,207.5 | 578.0 | 3.82× faster |
| stack | 3 elements | 1,842.4 | 482.1 | 3.82× faster |
| in-place bitwise or | 1,024 elements | 1,267.0 | 331.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,846.0 | 1,788.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,068.5 | 1,056.0 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,291.5 | 335.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,020.0 | 3,376.0 | 3.86× faster |
| fabs | 1,024 elements | 1,764.0 | 457.2 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 847.4 | 219.6 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,967.0 | 3,358.0 | 3.86× faster |
| identity | 2 × 2 | 1,357.8 | 351.3 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,007.0 | 1,033.0 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,752.3 | 967.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 869.0 | 223.8 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,582.9 | 2,467.9 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,041.5 | 2,842.5 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 861.7 | 221.6 | 3.89× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 836.4 | 214.8 | 3.89× faster |
| Output reuse: radians | 512 × 3, float64 | 2,406.4 | 615.9 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 866.9 | 221.8 | 3.91× faster |
| clip | 1,024 elements | 2,195.0 | 560.9 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 848.4 | 216.7 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,774.5 | 1,215.5 | 3.93× faster |
| amax | 1,024 elements | 1,402.6 | 355.0 | 3.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,430.5 | 615.0 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,788.0 | 1,459.5 | 3.97× faster |
| arcsinh | 3 elements | 914.4 | 230.5 | 3.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,644.5 | 1,170.0 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,160.5 | 1,299.5 | 3.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,133.4 | 536.6 | 3.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,057.5 | 1,268.5 | 3.99× faster |
| 3D vector addition | indexed row, tuple as left operand | 893.9 | 224.1 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,102.5 | 1,275.0 | 4.00× faster |
| linalg.det | 32 × 32 | 9,582.2 | 2,382.4 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 900.4 | 223.5 | 4.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,682.9 | 417.7 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 894.6 | 221.5 | 4.04× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,569.0 | 636.0 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,782.0 | 1,431.0 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,685.0 | 1,406.0 | 4.04× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,426.5 | 596.5 | 4.07× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,168.8 | 3,234.6 | 4.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,703.7 | 418.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,965.0 | 1,463.0 | 4.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,266.0 | 1,291.5 | 4.08× faster |
| outer | 1,024 elements | 12,597.8 | 3,089.1 | 4.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,064.6 | 994.3 | 4.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,641.5 | 643.5 | 4.10× faster |
| determinant | 32 × 32 | 9,584.4 | 2,333.8 | 4.11× faster |
| full like | 3 elements | 875.6 | 213.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,415.5 | 1,315.0 | 4.12× faster |
| meshgrid | two 32-element vectors | 11,922.7 | 2,885.3 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,527.5 | 1,337.5 | 4.13× faster |
| deg2rad | 1,024 elements | 1,729.3 | 417.9 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,451.0 | 591.0 | 4.15× faster |
| broadcast shapes | 3 elements | 1,134.9 | 273.6 | 4.15× faster |
| broadcast shapes | 1,024 elements | 1,132.9 | 272.9 | 4.15× faster |
| full | 3 elements | 690.5 | 166.3 | 4.15× faster |
| Output reuse: sum | 512 × 3, float64 | 9,105.4 | 2,190.5 | 4.16× faster |
| expand dims | 1,024 elements | 1,355.7 | 326.1 | 4.16× faster |
| expand dims | 3 elements | 1,351.4 | 324.9 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,313.5 | 555.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,101.0 | 1,221.5 | 4.18× faster |
| identity | 32 × 32 | 1,866.6 | 446.6 | 4.18× faster |
| radians | 1,024 elements | 1,736.9 | 415.3 | 4.18× faster |
| tan | 1,024 elements | 8,208.0 | 1,962.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,588.0 | 618.5 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,402.0 | 574.0 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,207.2 | 288.4 | 4.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,310.0 | 550.5 | 4.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,745.9 | 1,129.2 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,175.4 | 279.6 | 4.20× faster |
| positive | 1,024 elements | 807.8 | 191.9 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,287.5 | 1,254.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,616.5 | 1,330.0 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,178.5 | 515.5 | 4.23× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,356.5 | 556.5 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,568.0 | 604.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,368.5 | 557.5 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 8,728.3 | 2,054.3 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,327.5 | 1,253.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,482.0 | 583.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,330.5 | 547.0 | 4.26× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,369.5 | 555.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,466.0 | 576.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,667.0 | 1,323.5 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,278.5 | 532.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,396.5 | 559.0 | 4.29× faster |
| broadcast to | 1,024 elements | 2,114.0 | 492.8 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,390.5 | 556.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,502.0 | 581.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,474.5 | 575.0 | 4.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,213.8 | 281.5 | 4.31× faster |
| vecdot | 3 elements | 669.9 | 155.3 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,394.5 | 1,250.5 | 4.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,432.0 | 563.5 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,426.0 | 562.0 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,382.5 | 320.0 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,283.0 | 527.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,460.5 | 566.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,420.0 | 557.0 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,395.5 | 321.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,527.0 | 581.0 | 4.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,377.0 | 546.5 | 4.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,523.0 | 580.0 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,490.0 | 571.5 | 4.36× faster |
| broadcast to | 3 elements | 2,135.7 | 490.1 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,399.0 | 548.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,504.5 | 1,257.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,568.5 | 585.5 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,237.5 | 510.0 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 8,554.9 | 1,946.3 | 4.40× faster |
| repeat | 3 elements | 855.4 | 194.6 | 4.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,846.7 | 418.7 | 4.41× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,818.9 | 411.8 | 4.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,334.0 | 527.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.0 | 554.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,487.0 | 560.5 | 4.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,750.4 | 393.7 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,534.5 | 569.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,508.5 | 563.5 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,620.5 | 588.0 | 4.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 8,855.8 | 1,985.7 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,342.0 | 525.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,262.5 | 507.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,455.5 | 550.0 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,501.5 | 559.5 | 4.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,737.0 | 1,059.5 | 4.47× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,578.0 | 576.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,208.5 | 1,164.5 | 4.47× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,499.5 | 558.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,646.5 | 590.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,826.0 | 1,073.5 | 4.50× faster |
| Array method: any | 1,024 elements | 1,515.6 | 337.0 | 4.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,264.2 | 725.4 | 4.50× faster |
| interp.unordered | 1,024 elements | 61,186.4 | 13,583.4 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,392.0 | 531.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,426.5 | 538.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,284.0 | 1,172.0 | 4.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,104.9 | 1,131.7 | 4.51× faster |
| Arguments: searchsorted right | 8 elements | 1,081.8 | 239.7 | 4.51× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,248.0 | 498.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,428.5 | 537.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,412.0 | 533.5 | 4.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,308.2 | 731.7 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,332.0 | 515.5 | 4.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,923.5 | 646.0 | 4.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 679.3 | 150.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,481.0 | 1,209.5 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,531.0 | 1,434.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,499.0 | 548.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,377.0 | 520.5 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,674.5 | 1,023.5 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,414.5 | 528.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,548.5 | 1,212.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,381.5 | 1,175.5 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,413.0 | 526.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,551.5 | 1,209.5 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,494.0 | 543.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,393.0 | 521.0 | 4.59× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,521.5 | 548.5 | 4.60× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,494.0 | 2,061.1 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,385.5 | 1,167.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,663.5 | 575.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,516.0 | 543.0 | 4.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,891.5 | 624.0 | 4.63× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,502.4 | 539.9 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,275.0 | 490.5 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,413.5 | 519.5 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,356.5 | 506.5 | 4.65× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,496.1 | 536.4 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 706.9 | 151.9 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,602.0 | 557.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,578.0 | 552.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,209.5 | 473.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,451.0 | 524.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,490.0 | 532.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,406.5 | 513.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,982.5 | 1,062.0 | 4.69× faster |
| Output reuse: std | 512 × 3, float64 | 29,608.0 | 6,288.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,462.0 | 522.5 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 701.9 | 148.9 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,322.0 | 492.5 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,339.0 | 496.0 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 700.3 | 148.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,573.0 | 544.0 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 697.5 | 147.3 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,800.5 | 1,013.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,669.5 | 563.0 | 4.74× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,829.5 | 6,080.0 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,542.0 | 535.5 | 4.75× faster |
| 2D vector addition | existing row, tuple as left operand | 719.9 | 151.6 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,473.0 | 520.5 | 4.75× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,743.5 | 6,045.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,410.0 | 506.5 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 688.4 | 144.6 | 4.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,222.7 | 1,096.2 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,391.5 | 500.5 | 4.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 715.1 | 149.6 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,619.5 | 547.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,555.0 | 533.5 | 4.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,228.0 | 464.5 | 4.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,065.0 | 1,264.0 | 4.80× faster |
| 3D vector subtraction | existing row, tuple as left operand | 735.7 | 153.3 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,426.5 | 505.5 | 4.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,592.0 | 539.5 | 4.80× faster |
| Output reuse: var | 512 × 3, float64 | 28,529.0 | 5,937.8 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 724.3 | 150.6 | 4.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,571.5 | 534.5 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,859.0 | 1,009.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,459.0 | 510.5 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,288.5 | 475.0 | 4.82× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,613.5 | 541.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,258.5 | 467.5 | 4.83× faster |
| 3D vector addition | existing row, tuple as left operand | 739.7 | 153.1 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,256.5 | 260.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,490.0 | 515.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,558.5 | 529.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,482.0 | 512.5 | 4.84× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,707.7 | 559.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,592.5 | 535.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,509.0 | 517.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,433.5 | 500.5 | 4.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.7 | 203.6 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,595.0 | 532.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,654.0 | 544.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,469.5 | 506.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,475.0 | 507.0 | 4.88× faster |
| array | 1,024 elements | 29,755.5 | 6,088.4 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,143.5 | 1,052.0 | 4.89× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,519.0 | 514.5 | 4.90× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,580.5 | 525.5 | 4.91× faster |
| matmul | 3 elements | 818.6 | 166.5 | 4.92× faster |
| Arguments: std correction | 512 × 3, float64 | 29,555.0 | 6,005.8 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 735.9 | 149.4 | 4.93× faster |
| Arguments: var correction | 512 × 3, float64 | 28,301.1 | 5,742.7 | 4.93× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,874.4 | 6,057.4 | 4.93× faster |
| Array method: sum | 3 elements | 524.7 | 106.2 | 4.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,552.5 | 516.5 | 4.94× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,711.5 | 6,009.8 | 4.94× faster |
| 3D vector addition | existing row, tuple as right operand | 738.8 | 149.4 | 4.95× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,280.0 | 461.0 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 733.1 | 148.1 | 4.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,649.2 | 5,786.0 | 4.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,481.0 | 702.1 | 4.96× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,383.0 | 480.5 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,557.0 | 515.5 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,251.0 | 252.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,885.5 | 983.0 | 4.97× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,174.7 | 1,845.3 | 4.97× faster |
| unique: return index | 512 elements | 14,895.1 | 2,989.5 | 4.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 471.5 | 4.98× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,104.2 | 221.3 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,361.0 | 272.5 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 757.6 | 151.6 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,222.0 | 244.0 | 5.01× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,305.6 | 3,648.7 | 5.02× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.5 | 498.0 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,663.0 | 530.0 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,482.0 | 493.5 | 5.03× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,734.7 | 5,711.7 | 5.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,631.1 | 1,715.6 | 5.03× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,533.5 | 503.5 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,243.5 | 247.0 | 5.03× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,030.5 | 204.5 | 5.04× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,371.5 | 470.0 | 5.05× faster |
| array split | 1,024 elements | 5,638.8 | 1,116.7 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,525.0 | 500.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,702.5 | 930.5 | 5.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,586.0 | 511.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,189.0 | 1,025.0 | 5.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 732.0 | 144.5 | 5.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,373.5 | 468.5 | 5.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,802.0 | 5,090.8 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,533.0 | 499.5 | 5.07× faster |
| Array protocol: repr | 1,024 int64 elements | 30,207.3 | 5,937.2 | 5.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,925.9 | 770.8 | 5.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,028.9 | 790.5 | 5.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,321.8 | 259.2 | 5.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,257.5 | 246.5 | 5.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,543.5 | 498.5 | 5.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,566.5 | 502.5 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,341.0 | 262.5 | 5.11× faster |
| split | 1,024 elements | 6,191.7 | 1,211.9 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,406.0 | 274.0 | 5.13× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,058.0 | 206.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,471.0 | 480.5 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,668.5 | 518.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,519.5 | 488.5 | 5.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,411.5 | 467.5 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,668.5 | 517.0 | 5.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,874.0 | 4,811.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,566.0 | 496.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,562.0 | 493.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,627.5 | 506.0 | 5.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,521.5 | 485.5 | 5.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,573.5 | 1,265.5 | 5.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,264.5 | 243.0 | 5.20× faster |
| Output reuse: mean | 512 × 3, float64 | 11,352.9 | 2,181.2 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,423.5 | 465.5 | 5.21× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,516.0 | 481.5 | 5.23× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,243.5 | 237.0 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,354.9 | 447.4 | 5.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,470.0 | 468.0 | 5.28× faster |
| arctan2 | 1,024 elements | 16,678.3 | 3,157.6 | 5.28× faster |
| zeros like: dtype=bool | 8 elements | 1,080.0 | 204.2 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 761.7 | 143.9 | 5.29× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,108.5 | 209.0 | 5.30× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,280.5 | 4,572.0 | 5.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,647.7 | 496.7 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,548.0 | 477.5 | 5.34× faster |
| array split | 3 elements | 4,949.3 | 927.3 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,271.0 | 238.0 | 5.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,301.0 | 7,727.5 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,612.5 | 488.5 | 5.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,519.5 | 471.0 | 5.35× faster |
| split | 3 elements | 5,465.6 | 1,018.3 | 5.37× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,092.0 | 201.5 | 5.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,484.0 | 1,011.4 | 5.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,400.4 | 442.4 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,519.0 | 463.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,640.5 | 485.5 | 5.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,815.6 | 514.5 | 5.47× faster |
| meshgrid | two 3-element vectors | 10,404.2 | 1,889.7 | 5.51× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,730.5 | 7,397.5 | 5.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,698.5 | 488.5 | 5.52× faster |
| sinh | 1,024 elements | 14,232.1 | 2,572.6 | 5.53× faster |
| Array method: all | 3 elements | 1,013.1 | 183.0 | 5.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,372.5 | 246.5 | 5.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,614.5 | 469.0 | 5.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,280.0 | 229.0 | 5.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,429.5 | 433.5 | 5.60× faster |
| zeros like: dtype=bool | 512 elements | 1,132.0 | 200.8 | 5.64× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,189.0 | 210.0 | 5.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,116.8 | 1,786.7 | 5.66× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,122.8 | 901.5 | 5.68× faster |
| around | 3 elements | 1,002.3 | 176.0 | 5.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,564.0 | 450.0 | 5.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,609.5 | 457.5 | 5.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,256.9 | 220.3 | 5.71× faster |
| zeros like: dtype=int | 8 elements | 1,070.7 | 186.5 | 5.74× faster |
| in-place bitwise and | 3 elements | 919.5 | 160.0 | 5.75× faster |
| zeros like: dtype=float | 8 elements | 1,086.3 | 187.4 | 5.80× faster |
| operator.matmul | 3 elements | 758.9 | 130.7 | 5.81× faster |
| zeros like: dtype=float | 512 elements | 1,280.4 | 220.1 | 5.82× faster |
| inner | 3 elements | 697.1 | 119.8 | 5.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.5 | 411.5 | 5.83× faster |
| argmin | 3 elements | 899.2 | 153.8 | 5.85× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,040.8 | 3,590.9 | 5.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,214.5 | 207.0 | 5.87× faster |
| isclose | 1,024 elements | 16,559.4 | 2,806.1 | 5.90× faster |
| searchsorted | 3 elements | 984.4 | 166.4 | 5.92× faster |
| zeros like: dtype=int | 512 elements | 1,298.7 | 219.4 | 5.92× faster |
| argsort | 3 elements, non-monotonic | 1,211.9 | 203.5 | 5.96× faster |
| Arguments: interp period | 8 elements | 9,544.9 | 1,602.3 | 5.96× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,292.3 | 3,899.1 | 5.97× faster |
| interp.periodic | 3 elements | 9,080.7 | 1,517.9 | 5.98× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,556.6 | 11,210.4 | 6.03× faster |
| argmax | 3 elements | 906.5 | 150.3 | 6.03× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,746.5 | 2,088.3 | 6.10× faster |
| sum | 1,024 elements | 1,567.5 | 255.8 | 6.13× faster |
| std | 1,024 elements | 10,915.2 | 1,765.9 | 6.18× faster |
| 2D vector cross product | pre-existing rows | 455.1 | 73.2 | 6.22× faster |
| outer | 3 elements | 2,171.4 | 348.1 | 6.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,486.6 | 11,288.6 | 6.24× faster |
| Array method: mean | 3 elements | 1,914.7 | 304.1 | 6.30× faster |
| hstack | 3 elements | 1,205.0 | 191.2 | 6.30× faster |
| Arguments: index memoryview | 512 × 3, float64 | 10,212.9 | 1,613.7 | 6.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,273.3 | 3,192.5 | 6.35× faster |
| in-place right shift | 3 elements | 902.5 | 142.0 | 6.36× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,224.3 | 348.9 | 6.38× faster |
| ptp | 3 elements | 1,979.9 | 309.9 | 6.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,491.6 | 1,327.8 | 6.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,441.6 | 9,534.3 | 6.44× faster |
| in-place left shift | 3 elements | 909.0 | 141.0 | 6.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,641.0 | 254.4 | 6.45× faster |
| in-place bitwise or | 3 elements | 899.5 | 139.0 | 6.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,296.8 | 969.4 | 6.50× faster |
| in-place bitwise xor | 3 elements | 921.0 | 141.5 | 6.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,804.0 | 583.0 | 6.52× faster |
| tile | 1,024 elements | 2,873.6 | 436.7 | 6.58× faster |
| random.uniform | 3 elements | 1,731.3 | 261.7 | 6.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,779.1 | 9,461.6 | 6.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,932.0 | 592.0 | 6.64× faster |
| ones like | 3 elements | 1,080.7 | 162.1 | 6.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,781.9 | 266.9 | 6.68× faster |
| allclose | 1,024 elements | 18,533.3 | 2,773.4 | 6.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,748.9 | 404.7 | 6.79× faster |
| Output reuse: all | 512 × 3, float64 | 8,431.1 | 1,235.0 | 6.83× faster |
| round | 3 elements | 908.7 | 132.3 | 6.87× faster |
| ravel multi index | 1,024 elements | 5,794.5 | 841.4 | 6.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,301.3 | 623.5 | 6.90× faster |
| Output reuse: sum | 8 × 3, float64 | 1,829.3 | 265.1 | 6.90× faster |
| zeros like | 1,024 elements | 1,241.7 | 179.8 | 6.91× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,729.3 | 5,318.4 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,843.0 | 555.0 | 6.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,693.7 | 240.9 | 7.03× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,470.5 | 350.5 | 7.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,255.1 | 177.1 | 7.09× faster |
| isneginf | 3 elements | 1,186.1 | 167.3 | 7.09× faster |
| ones | 3 elements | 770.5 | 108.0 | 7.13× faster |
| linspace | 1,024 elements | 5,428.1 | 751.0 | 7.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,415.0 | 334.0 | 7.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,778.0 | 245.6 | 7.24× faster |
| indices | 2 × 2 | 2,256.7 | 311.1 | 7.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,579.0 | 1,596.0 | 7.26× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,438.6 | 608.6 | 7.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,539.1 | 210.9 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,771.9 | 242.7 | 7.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,573.5 | 352.0 | 7.31× faster |
| Output reuse: amin | 8 × 3, float64 | 2,016.9 | 274.6 | 7.34× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,393.1 | 598.0 | 7.35× faster |
| cumsum | 3 elements | 1,337.1 | 181.8 | 7.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,403.5 | 325.5 | 7.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,503.0 | 338.5 | 7.39× faster |
| Output reuse: amax | 8 × 3, float64 | 2,017.1 | 271.4 | 7.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,431.0 | 327.0 | 7.43× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,376.1 | 586.2 | 7.47× faster |
| linspace: dtype=int64 | 8 samples | 5,824.6 | 779.9 | 7.47× faster |
| Output reuse: all | 8 × 3, float64 | 1,819.7 | 243.5 | 7.47× faster |
| Arguments: unique options | 512 elements | 31,343.9 | 4,162.4 | 7.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,410.5 | 315.0 | 7.65× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,717.0 | 355.0 | 7.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,474.5 | 322.5 | 7.67× faster |
| clip | 3 elements | 1,717.6 | 221.9 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,487.5 | 320.5 | 7.76× faster |
| Output reuse: any | 8 × 3, float64 | 1,837.2 | 236.1 | 7.78× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,640.1 | 210.4 | 7.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,872.6 | 2,549.3 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 6,909.2 | 885.9 | 7.80× faster |
| diagflat | 32 elements | 4,111.8 | 526.7 | 7.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 6,560.3 | 837.1 | 7.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,526.0 | 320.5 | 7.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,763.1 | 222.2 | 7.93× faster |
| mean | 1,024 elements | 2,587.9 | 324.5 | 7.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,380.5 | 298.0 | 7.99× faster |
| dot | 3 elements | 538.2 | 67.3 | 8.00× faster |
| 2D vector dot product | pre-existing rows | 544.4 | 67.7 | 8.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,608.0 | 1,938.5 | 8.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,204.2 | 3,992.9 | 8.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,199.0 | 395.0 | 8.10× faster |
| zeros like | 3 elements | 961.5 | 118.1 | 8.14× faster |
| 3D vector dot product | pre-existing rows | 545.5 | 66.8 | 8.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,968.5 | 3,269.0 | 8.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,862.9 | 589.4 | 8.25× faster |
| any | 3 elements | 1,906.9 | 230.6 | 8.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,994.5 | 1,799.0 | 8.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,380.5 | 1,838.0 | 8.37× faster |
| prod | 3 elements | 1,270.9 | 151.8 | 8.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,982.5 | 1,778.5 | 8.42× faster |
| diagflat | 3 elements | 3,653.2 | 432.7 | 8.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,357.0 | 278.5 | 8.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,352.5 | 1,813.5 | 8.47× faster |
| Output reuse: amax | 512 × 3, float64 | 18,816.1 | 2,209.3 | 8.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,483.5 | 174.1 | 8.52× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,442.5 | 286.5 | 8.53× faster |
| Output reuse: amin | 512 × 3, float64 | 18,848.5 | 2,199.5 | 8.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 9,367.6 | 1,078.1 | 8.69× faster |
| unique: return index | 8 elements | 4,874.7 | 557.8 | 8.74× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,468.0 | 968.0 | 8.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,972.1 | 566.8 | 8.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,626.0 | 3,352.0 | 8.84× faster |
| determinant | 3 × 3 | 2,333.2 | 263.7 | 8.85× faster |
| linalg.det | 3 × 3 | 2,336.0 | 264.0 | 8.85× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,936.1 | 557.6 | 8.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,399.5 | 2,298.8 | 8.87× faster |
| squared length | 3 elements | 579.7 | 64.8 | 8.95× faster |
| isposinf | 3 elements | 1,504.9 | 168.0 | 8.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,936.7 | 547.8 | 9.01× faster |
| 3D vector squared length | pre-existing rows | 587.4 | 64.7 | 9.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,168.7 | 2,216.1 | 9.10× faster |
| linspace: dtype=float64 | 8 samples | 4,967.8 | 545.4 | 9.11× faster |
| 2D vector squared length | pre-existing rows | 591.4 | 64.9 | 9.11× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,676.9 | 183.7 | 9.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,399.0 | 1,681.0 | 9.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,622.5 | 176.2 | 9.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,574.5 | 279.5 | 9.21× faster |
| cumprod | 3 elements | 1,303.5 | 139.1 | 9.37× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,863.1 | 196.4 | 9.49× faster |
| linspace: dtype=bool | 8 samples | 5,492.8 | 576.5 | 9.53× faster |
| Output reuse: prod | 512 × 3, float64 | 8,692.9 | 899.7 | 9.66× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 2,135.9 | 219.8 | 9.72× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,759.1 | 177.3 | 9.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,994.0 | 904.9 | 9.94× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,834.1 | 1,976.2 | 10.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 42,533.9 | 4,210.1 | 10.10× faster |
| linspace: endpoint=False | 8 samples | 4,025.4 | 397.1 | 10.14× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,864.9 | 268.6 | 10.67× faster |
| any | 1,024 elements | 2,354.2 | 219.1 | 10.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,876.3 | 266.7 | 10.78× faster |
| linspace: retstep=True | 8 samples | 4,557.5 | 420.8 | 10.83× faster |
| sum | 3 elements | 1,255.7 | 115.7 | 10.85× faster |
| amin | 3 elements | 1,222.2 | 112.6 | 10.85× faster |
| amax | 3 elements | 1,214.9 | 110.0 | 11.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,917.3 | 351.4 | 11.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,880.6 | 253.1 | 11.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,185.3 | 191.7 | 11.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,920.1 | 343.6 | 11.41× faster |
| mean | 3 elements | 2,147.5 | 185.1 | 11.60× faster |
| nansum | 3 elements, finite/NaN | 3,426.2 | 295.1 | 11.61× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,078.5 | 2,458.5 | 11.83× faster |
| 2D vector length (norm) | pre-existing rows | 1,020.5 | 83.6 | 12.21× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,066.7 | 1,308.9 | 12.27× faster |
| tile | 3 elements | 2,389.5 | 191.4 | 12.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,417.0 | 2,191.5 | 12.51× faster |
| squared distance | 3 elements | 1,004.0 | 79.6 | 12.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,581.0 | 991.5 | 12.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,948.5 | 1,010.0 | 12.82× faster |
| linalg.norm | 3 elements | 1,012.6 | 78.8 | 12.85× faster |
| distance | 3 elements | 1,551.3 | 120.6 | 12.86× faster |
| 3D vector distance | pre-existing rows | 1,565.4 | 120.8 | 12.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,363.5 | 4,646.4 | 12.99× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,744.2 | 4,661.7 | 13.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,663.5 | 971.0 | 13.04× faster |
| argwhere | 3 elements | 1,921.1 | 146.9 | 13.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,529.5 | 955.0 | 13.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,451.7 | 20,680.6 | 13.17× faster |
| 3D vector length (norm) | pre-existing rows | 1,036.5 | 78.5 | 13.20× faster |
| Output reuse: any | 512 × 3, float64 | 7,534.1 | 570.3 | 13.21× faster |
| all | 3 elements | 1,667.3 | 126.2 | 13.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,387.9 | 4,642.6 | 13.22× faster |
| 2D vector distance | pre-existing rows | 1,584.9 | 119.8 | 13.23× faster |
| roll | 1,024 elements | 6,710.6 | 502.9 | 13.34× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,935.4 | 217.9 | 13.47× faster |
| 3D vector squared distance | pre-existing rows | 1,012.0 | 75.0 | 13.49× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,581.8 | 4,694.6 | 13.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,444.5 | 4,681.8 | 13.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,783.0 | 1,015.0 | 13.58× faster |
| 2D vector squared distance | pre-existing rows | 1,012.9 | 74.4 | 13.61× faster |
| unique: axis=0, return counts | 512 × 2 | 195,237.4 | 14,279.2 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,637.0 | 984.5 | 13.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 66,690.7 | 4,652.7 | 14.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,809.8 | 4,626.8 | 14.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,454.0 | 929.5 | 14.47× faster |
| unique: axis=0, return index | 512 × 2 | 205,982.4 | 14,195.2 | 14.51× faster |
| Output reuse: mean | 8 × 3, float64 | 3,908.0 | 268.0 | 14.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,851.5 | 331.5 | 14.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,582.5 | 926.5 | 14.66× faster |
| unravel index | 1,024 elements | 15,398.1 | 1,029.5 | 14.96× faster |
| 3D vector normalization | pre-existing rows | 1,779.3 | 118.3 | 15.04× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,756.0 | 315.5 | 15.07× faster |
| 2D vector normalization | pre-existing rows | 1,789.0 | 117.6 | 15.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,550.0 | 166.2 | 15.34× faster |
| normalize | 3 elements | 1,812.1 | 118.1 | 15.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,998.0 | 771.0 | 15.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,684.8 | 14,685.5 | 15.64× faster |
| random.randint | 3 elements | 4,543.0 | 287.4 | 15.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,100.6 | 4,626.7 | 16.02× faster |
| nanmin | 3 elements, finite/NaN | 2,368.8 | 142.4 | 16.63× faster |
| linspace | 3 elements | 4,189.3 | 251.3 | 16.67× faster |
| roll | 3 elements | 6,112.0 | 361.8 | 16.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,146.4 | 186.1 | 16.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,946.0 | 703.0 | 16.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,998.5 | 705.0 | 17.02× faster |
| Output reuse: var | 8 × 3, float64 | 9,917.2 | 577.9 | 17.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,767.0 | 682.5 | 17.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,987.5 | 3,559.6 | 17.41× faster |
| nanmax | 3 elements, finite/NaN | 2,394.6 | 136.4 | 17.56× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,971.6 | 3,510.4 | 17.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,811.0 | 725.5 | 17.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,734.5 | 829.1 | 17.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,086.0 | 729.0 | 17.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,797.9 | 266.4 | 18.01× faster |
| unique: return counts | 8 elements | 8,937.0 | 490.1 | 18.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,630.0 | 688.0 | 18.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,419.0 | 3,506.9 | 18.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,046.0 | 707.5 | 18.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,246.7 | 3,473.3 | 18.50× faster |
| Arguments: unique equal nan | 8 elements | 8,462.2 | 455.8 | 18.57× faster |
| Output reuse: std | 8 × 3, float64 | 10,358.3 | 557.1 | 18.59× faster |
| Array protocol: contains | 3 int64 elements | 1,369.6 | 68.9 | 19.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,771.0 | 518.0 | 20.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,497.3 | 2,762.8 | 21.17× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,376.2 | 473.6 | 21.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,344.0 | 501.5 | 22.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,933.0 | 475.0 | 23.02× faster |
| Arguments: var correction | 8 × 3, float64 | 10,041.5 | 434.6 | 23.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,492.7 | 799.4 | 23.13× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,830.2 | 459.4 | 23.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,362.5 | 479.5 | 23.70× faster |
| Arguments: unique options | 8 elements | 17,963.9 | 748.2 | 24.01× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,149.2 | 411.3 | 24.68× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,946.5 | 519.5 | 24.92× faster |
| Arguments: std correction | 8 × 3, float64 | 10,526.2 | 419.7 | 25.08× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,558.0 | 417.7 | 25.28× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,892.5 | 497.5 | 25.91× faster |
| isclose | 3 elements | 13,327.9 | 499.8 | 26.67× faster |
| unique | 3 elements | 7,143.0 | 265.3 | 26.92× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,756.4 | 2,036.6 | 28.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,643.8 | 1,996.9 | 28.87× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,534.5 | 503.0 | 28.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,459.0 | 498.0 | 29.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,643.2 | 1,996.7 | 29.37× faster |
| std | 3 elements | 9,317.6 | 277.1 | 33.63× faster |
| allclose | 3 elements | 14,805.8 | 348.9 | 42.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,750.2 | 882.7 | 48.43× faster |
| unique: axis=0, return index | 8 × 2 | 32,920.6 | 649.5 | 50.69× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,356.3 | 896.5 | 57.29× faster |
| unique: axis=0, return counts | 8 × 2 | 39,395.3 | 672.2 | 58.61× faster |
| cross | 3 elements | 14,733.6 | 127.6 | 115.47× faster |
| 3D vector cross product | pre-existing rows | 14,797.1 | 127.6 | 115.96× faster |
| Array protocol: repr | 3 int64 elements | 19,392.5 | 100.3 | 193.34× faster |
| coplanar | 4 points | 21,100.6 | 68.9 | 306.25× faster |
| coplanar | 1,024 points | 1,109,650.9 | 2,325.7 | 477.13× faster |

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
