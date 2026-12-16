# nvarray full benchmark (x86_64, linux)

**2026-12-15 17:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1929/1997**
Median nvarray vs NumPy: **2.56× faster** · Average nvarray vs NumPy: **4.52× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| operator.right shift **NumPy wins** | 1,024 elements | 805.2 | 1,657.6 | 2.06× slower |
| right shift **NumPy wins** | 1,024 elements | 953.5 | 1,948.6 | 2.04× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,193.8 | 12,528.9 | 2.02× slower |
| Array method: reshape **NumPy wins** | 1,024 elements | 230.7 | 388.8 | 1.69× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 821.2 | 1,373.0 | 1.67× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,804.8 | 12,644.4 | 1.62× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,176.0 | 3,326.0 | 1.53× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 815.7 | 1,181.5 | 1.45× slower |
| count nonzero **NumPy wins** | 1,024 elements | 788.6 | 1,105.3 | 1.40× slower |
| true divide **NumPy wins** | 1,024 elements | 940.3 | 1,245.8 | 1.32× slower |
| divide **NumPy wins** | 1,024 elements | 952.3 | 1,242.6 | 1.30× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,981.3 | 18,806.7 | 1.26× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 215.7 | 266.6 | 1.24× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,138.5 | 14,938.3 | 1.23× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 809.1 | 961.7 | 1.19× slower |
| left shift **NumPy wins** | 1,024 elements | 680.5 | 800.4 | 1.18× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,513.1 | 1,742.3 | 1.15× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 814.7 | 935.1 | 1.15× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 838.2 | 959.1 | 1.14× slower |
| isfinite **NumPy wins** | 1,024 elements | 635.7 | 724.5 | 1.14× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 512 × 3, float64 | 1,383.4 | 1,573.4 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,786.0 | 19,079.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,802.5 | 19,062.5 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,496.0 | 20,948.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,546.0 | 20,878.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,965.0 | 29,213.5 | 1.13× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,490.0 | 2,795.0 | 1.12× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 594.2 | 663.7 | 1.12× slower |
| vecdot **NumPy wins** | 1,024 elements | 849.1 | 936.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,044.5 | 18,702.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,250.0 | 28,767.0 | 1.10× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 837.0 | 915.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,157.5 | 18,675.0 | 1.09× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 726.4 | 788.9 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,042.0 | 29,353.0 | 1.09× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,451.2 | 1,568.0 | 1.08× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 615.0 | 663.8 | 1.08× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,142.3 | 2,305.3 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,634.0 | 21,076.0 | 1.07× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 514.8 | 552.2 | 1.07× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 511.5 | 545.6 | 1.07× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,077.6 | 68,148.8 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,904.5 | 19,014.0 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,824.0 | 21,040.5 | 1.06× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,239.1 | 67,990.9 | 1.06× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,717.5 | 14,509.7 | 1.06× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 624.2 | 658.5 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,098.0 | 18,990.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,567.0 | 28,905.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 85.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 85.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 86.0 | 1.03× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 675.5 | 697.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 86.1 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,088.0 | 8,331.5 | 1.03× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 641.4 | 658.8 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 48.0 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,074.3 | 1,099.0 | 1.02× slower |
| divmod **NumPy wins** | 1,024 elements | 10,245.3 | 10,466.6 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,337.5 | 18,541.5 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,354.5 | 18,543.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 48.0 | 48.4 | 1.01× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 642.6 | 647.2 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 521.6 | 525.0 | 1.01× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 662.6 | 665.0 | 1.00× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 663.6 | 664.2 | 1.00× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 663.5 | 663.9 | 1.00× slower |
| linalg.norm | 1,024 elements | 1,142.8 | 1,142.8 | same speed |
| integer greater equal | 1,024 elements, int64 | 666.7 | 663.3 | 1.01× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,448.7 | 1,441.2 | 1.01× faster |
| remainder | 1,024 elements | 8,418.0 | 8,337.5 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,338.6 | 68,049.1 | 1.02× faster |
| power | 1,024 elements | 16,890.2 | 16,488.6 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,768.1 | 22,122.9 | 1.03× faster |
| Output reuse: log2 | 8 × 3, float64 | 548.5 | 532.6 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,137.6 | 24,347.3 | 1.03× faster |
| Array method: astype | 1,024 elements | 788.4 | 763.2 | 1.03× faster |
| unique | 1,024 elements | 10,505.9 | 10,154.2 | 1.03× faster |
| pow | 1,024 elements | 16,910.0 | 16,305.7 | 1.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,053.5 | 1,015.7 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,433.6 | 8,111.6 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,578.9 | 60,187.1 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 687.9 | 660.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,729.5 | 17,020.0 | 1.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,041.5 | 4,836.5 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,480.8 | 8,123.2 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,483.9 | 8,121.9 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,691.5 | 20,741.5 | 1.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 554.5 | 530.1 | 1.05× faster |
| integer operator.less | 1,024 elements, int64 | 688.1 | 657.1 | 1.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,247.9 | 2,140.5 | 1.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 72,037.0 | 68,581.6 | 1.05× faster |
| integer operator.less equal | 1,024 elements, int64 | 692.3 | 658.8 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 693.3 | 657.8 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,584.0 | 3,387.0 | 1.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,959.1 | 3,734.6 | 1.06× faster |
| Output reuse: expm1 | 8 × 3, float64 | 558.7 | 526.9 | 1.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 823.9 | 771.7 | 1.07× faster |
| power | 3 elements | 421.0 | 394.2 | 1.07× faster |
| Output reuse: log1p | 8 × 3, float64 | 579.9 | 542.3 | 1.07× faster |
| pow | 3 elements | 421.7 | 394.3 | 1.07× faster |
| fmin.different | 1,024 elements | 722.7 | 673.4 | 1.07× faster |
| normalize | 1,024 elements | 2,713.3 | 2,510.3 | 1.08× faster |
| in-place mod | 1,024 elements | 9,153.0 | 8,452.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,799.4 | 12,724.4 | 1.08× faster |
| Output reuse: trunc | 512 × 3, float64 | 788.0 | 724.9 | 1.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,267.5 | 25,955.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,035.0 | 64,154.6 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,662.4 | 16,127.2 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.3 | 126.8 | 1.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,636.0 | 3,306.0 | 1.10× faster |
| Output reuse: signbit | 512 × 3, float64 | 613.3 | 556.4 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,741.1 | 2,482.2 | 1.10× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,249.9 | 1,130.7 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,775.5 | 3,414.0 | 1.11× faster |
| trunc | 1,024 elements | 655.1 | 591.8 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 914.5 | 826.0 | 1.11× faster |
| fmin | 1,024 elements | 788.9 | 711.6 | 1.11× faster |
| Array method: tolist | 3 elements | 126.3 | 113.2 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 289.9 | 258.9 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 139.0 | 122.5 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 606.4 | 533.3 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.5 | 121.3 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 912.0 | 795.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 140.9 | 122.8 | 1.15× faster |
| logical and | 1,024 elements | 1,596.5 | 1,390.7 | 1.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,540.5 | 4,817.0 | 1.15× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,520.1 | 2,180.6 | 1.16× faster |
| Array method: transpose | 1,024 elements | 236.9 | 204.5 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 143.7 | 123.6 | 1.16× faster |
| isinf | 1,024 elements | 604.3 | 519.3 | 1.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 926.5 | 796.0 | 1.16× faster |
| bincount | 1,024 elements | 1,309.5 | 1,124.4 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,258.0 | 2,789.5 | 1.17× faster |
| mod | 3 elements | 397.7 | 340.4 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,098.0 | 5,215.5 | 1.17× faster |
| floor divide | 1,024 elements | 8,996.3 | 7,674.9 | 1.17× faster |
| minimum | 1,024 elements | 699.3 | 595.8 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,903.0 | 3,318.5 | 1.18× faster |
| around.decimals | 1,024 elements | 3,668.2 | 3,108.6 | 1.18× faster |
| remainder | 3 elements | 402.9 | 340.5 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,082.0 | 5,136.5 | 1.18× faster |
| Array method: transpose | 3 elements | 243.6 | 205.3 | 1.19× faster |
| round.decimals | 1,024 elements | 3,683.8 | 3,103.7 | 1.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,666.0 | 4,761.5 | 1.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 414.3 | 348.0 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,608.9 | 1,349.9 | 1.19× faster |
| isnan | 1,024 elements | 584.7 | 490.0 | 1.19× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,280.4 | 15,310.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,915.0 | 3,264.5 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.1 | 146.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,754.5 | 4,796.5 | 1.20× faster |
| trunc | 3 elements | 374.4 | 311.3 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,697.5 | 7,231.0 | 1.20× faster |
| less equal | 1,024 elements | 548.5 | 453.8 | 1.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,544.0 | 2,932.0 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,140.8 | 8,388.8 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,119.5 | 8,370.0 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 791.8 | 650.5 | 1.22× faster |
| logical xor | 1,024 elements | 1,601.5 | 1,311.3 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,756.5 | 3,070.0 | 1.22× faster |
| square | 3 elements | 370.8 | 301.9 | 1.23× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,315.5 | 1,071.0 | 1.23× faster |
| less | 1,024 elements | 549.6 | 447.3 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 507.0 | 410.2 | 1.24× faster |
| Output reuse: negative | 512 × 3, float64 | 685.9 | 553.9 | 1.24× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,352.9 | 1,090.9 | 1.24× faster |
| not equal | 1,024 elements | 554.6 | 446.6 | 1.24× faster |
| maximum | 1,024 elements | 719.6 | 575.8 | 1.25× faster |
| in-place power | 1,024 elements | 834.0 | 667.0 | 1.25× faster |
| greater equal | 1,024 elements | 560.6 | 444.8 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,063.6 | 52,412.3 | 1.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,336.9 | 16,072.2 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 395.3 | 312.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,150.8 | 2,485.6 | 1.27× faster |
| floor divide | 3 elements | 399.8 | 314.8 | 1.27× faster |
| Arguments: bincount weights | 512 elements | 1,032.7 | 811.9 | 1.27× faster |
| Output reuse: sign | 512 × 3, float64 | 1,635.3 | 1,281.7 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 775.1 | 607.3 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,014.9 | 45,990.1 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,614.8 | 9,818.6 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,688.9 | 9,846.9 | 1.29× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 689.3 | 534.7 | 1.29× faster |
| Output reuse: trunc | 8 × 3, float64 | 397.4 | 307.2 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,363.0 | 2,595.5 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,342.4 | 1,807.7 | 1.30× faster |
| bitwise and | 1,024 elements | 700.8 | 540.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 949.0 | 731.0 | 1.30× faster |
| random.randint | 1,024 elements | 11,561.4 | 8,882.3 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,886.5 | 2,980.5 | 1.30× faster |
| equal | 1,024 elements | 586.1 | 448.6 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,742.5 | 9,750.6 | 1.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 354.7 | 271.1 | 1.31× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 967.0 | 736.5 | 1.31× faster |
| Output reuse: rint | 512 × 3, float64 | 775.9 | 590.2 | 1.31× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,337.1 | 1,775.9 | 1.32× faster |
| Output reuse: invert | 512 × 3, int64 | 723.8 | 549.9 | 1.32× faster |
| integer divide | 1,024 elements, int64 | 2,379.0 | 1,807.4 | 1.32× faster |
| signbit | 1,024 elements | 558.1 | 423.2 | 1.32× faster |
| Output reuse: floor | 512 × 3, float64 | 779.1 | 588.4 | 1.32× faster |
| greater | 1,024 elements | 586.5 | 442.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,819.0 | 2,868.5 | 1.33× faster |
| Output reuse: ceil | 512 × 3, float64 | 787.5 | 590.1 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,717.0 | 6,508.5 | 1.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,540.0 | 3,386.5 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,047.5 | 6,745.5 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 714.3 | 530.2 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,651.0 | 3,450.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,766.5 | 2,782.0 | 1.35× faster |
| integer abs | 1,024 elements, int64 | 603.6 | 445.8 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,085.0 | 3,016.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,632.5 | 2,681.5 | 1.35× faster |
| integer absolute | 1,024 elements, int64 | 605.3 | 446.1 | 1.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,445.6 | 1,800.0 | 1.36× faster |
| Output reuse: isfinite | 512 × 3, float64 | 694.2 | 510.5 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,058.0 | 15,477.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 1,431.2 | 1,050.7 | 1.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,509.0 | 1,102.3 | 1.37× faster |
| sqrt | 1,024 elements | 1,174.6 | 857.4 | 1.37× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,251.8 | 913.3 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.8 | 115.6 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,805.5 | 6,398.0 | 1.38× faster |
| Output reuse: cos | 8 × 3, float64 | 534.3 | 385.7 | 1.39× faster |
| Arguments: astype copy | 512 × 3, float64 | 161.8 | 116.8 | 1.39× faster |
| fmax | 1,024 elements | 872.5 | 629.4 | 1.39× faster |
| squeeze | 1 × 3 | 279.5 | 201.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,957.0 | 2,834.5 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,001.5 | 717.0 | 1.40× faster |
| square | 1,024 elements | 675.4 | 483.5 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,504.6 | 1,076.3 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.8 | 99.2 | 1.40× faster |
| operator.floordiv | 1,024 elements | 8,318.0 | 5,941.2 | 1.40× faster |
| multiply | 1,024 elements | 798.8 | 569.2 | 1.40× faster |
| hypot | 1,024 elements | 9,089.3 | 6,465.1 | 1.41× faster |
| random.seed | seed value | 1,370.2 | 974.2 | 1.41× faster |
| Arguments: take clip | 8 × 3, float64 | 968.9 | 687.8 | 1.41× faster |
| Array method: ravel | 3 elements | 138.8 | 98.4 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,390.8 | 5,943.9 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,053.0 | 743.0 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,131.5 | 798.0 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,254.5 | 2,999.5 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,638.0 | 1,152.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,116.5 | 15,553.5 | 1.42× faster |
| sign | 1,024 elements | 1,214.8 | 853.1 | 1.42× faster |
| add | 1,024 elements | 818.6 | 574.3 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,115.0 | 2,878.5 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,348.5 | 15,605.0 | 1.43× faster |
| fromiter | 1,024 elements | 20,184.8 | 14,036.2 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 560.1 | 389.1 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,669.0 | 2,545.0 | 1.44× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 538.0 | 372.4 | 1.44× faster |
| Output reuse: sin | 8 × 3, float64 | 555.2 | 383.7 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,457.5 | 1,006.5 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,825.5 | 15,066.5 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,635.5 | 1,128.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,152.5 | 14,584.0 | 1.45× faster |
| Arguments: fromiter count | 512 Python integers | 10,389.7 | 7,155.7 | 1.45× faster |
| Output reuse: tan | 8 × 3, float64 | 558.5 | 384.6 | 1.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,011.2 | 695.9 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,606.0 | 14,845.0 | 1.46× faster |
| Array method: prod | 1,024 elements | 1,739.0 | 1,194.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,987.0 | 4,797.0 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,538.0 | 3,112.5 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,488.0 | 1,017.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,040.5 | 4,811.5 | 1.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 650.1 | 443.4 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 3,352.5 | 2,286.5 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,501.5 | 1,022.5 | 1.47× faster |
| concatenate | 1,024 elements | 997.9 | 679.4 | 1.47× faster |
| interp | 1,024 elements | 7,268.6 | 4,947.7 | 1.47× faster |
| float64 | scalar 1,024 | 134.1 | 91.2 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,199.4 | 813.2 | 1.47× faster |
| Array method: tobytes | 3 elements | 130.1 | 88.2 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,186.5 | 11,625.5 | 1.48× faster |
| float64 | scalar 3 | 134.1 | 90.7 | 1.48× faster |
| floor | 1,024 elements | 618.1 | 417.9 | 1.48× faster |
| Array method: reshape | 3 elements | 207.4 | 140.2 | 1.48× faster |
| integer multiply | 1,024 elements, int64 | 791.0 | 533.6 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,685.0 | 1,136.5 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,090.5 | 2,083.5 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,137.7 | 766.1 | 1.49× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,517.0 | 1,021.5 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,039.0 | 698.6 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,528.0 | 1,027.0 | 1.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,923.3 | 17,417.3 | 1.49× faster |
| rint | 1,024 elements | 682.5 | 458.4 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 250.2 | 168.0 | 1.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,207.6 | 809.9 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,184.5 | 2,135.5 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,733.0 | 1,160.5 | 1.49× faster |
| sqrt out | 512 elements | 787.6 | 527.4 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,871.1 | 17,302.9 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,521.0 | 1,017.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,845.0 | 3,233.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,805.0 | 2,539.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 865.5 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,793.0 | 4,521.5 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,427.5 | 949.5 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,048.0 | 2,692.5 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,791.0 | 4,510.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,498.5 | 14,933.5 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,825.0 | 5,854.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,118.0 | 2,729.5 | 1.51× faster |
| atleast 1d | 1,024 elements | 243.6 | 161.3 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 861.7 | 570.3 | 1.51× faster |
| frombuffer | 3 elements | 251.3 | 166.2 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,567.5 | 1,036.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,713.5 | 3,115.0 | 1.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,605.7 | 17,553.9 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,739.0 | 1,147.0 | 1.52× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,855.5 | 1,223.5 | 1.52× faster |
| frombuffer | 1,024 elements | 252.5 | 166.2 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.4 | 308.8 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,630.0 | 12,248.5 | 1.52× faster |
| atleast 1d | 3 elements | 244.3 | 160.6 | 1.52× faster |
| iterable | 1,024 elements | 128.3 | 84.2 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 828.5 | 543.7 | 1.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 831.8 | 545.4 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,528.5 | 1,001.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,888.0 | 3,200.0 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.8 | 308.1 | 1.53× faster |
| iterable | 3 elements | 127.8 | 83.6 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,542.0 | 11,471.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,367.0 | 14,572.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,624.5 | 2,358.8 | 1.54× faster |
| concatenate | 3 elements | 578.3 | 376.2 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,900.0 | 4,484.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,539.0 | 1,000.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,607.0 | 1,042.5 | 1.54× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,871.8 | 2,505.4 | 1.55× faster |
| Arguments: take wrap | 8 × 3, float64 | 996.6 | 642.2 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,529.5 | 984.5 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,669.0 | 12,657.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,435.8 | 3,493.9 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,598.0 | 1,024.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,442.0 | 6,049.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 799.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,974.5 | 3,184.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,877.5 | 2,479.5 | 1.56× faster |
| frombuffer.writable | 3 elements | 264.4 | 169.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,242.0 | 793.5 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,733.5 | 11,963.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,660.5 | 6,167.0 | 1.57× faster |
| interp.periodic | 1,024 elements | 39,013.0 | 24,879.1 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.5 | 2,843.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,570.5 | 2,899.0 | 1.58× faster |
| subtract | 3 elements | 385.7 | 243.8 | 1.58× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.0 | 778.5 | 1.58× faster |
| flip | 1,024 elements | 411.7 | 260.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,020.0 | 2,532.5 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 786.2 | 494.9 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 840.5 | 528.6 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 411.5 | 258.4 | 1.59× faster |
| flip | 3 elements | 412.7 | 257.7 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.5 | 807.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.3 | 242.4 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 690.7 | 431.1 | 1.60× faster |
| ceil | 1,024 elements | 685.0 | 427.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,971.0 | 2,475.5 | 1.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,362.0 | 2,091.5 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,885.0 | 12,354.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,260.5 | 11,923.0 | 1.62× faster |
| nvarray | 3 elements | 170.1 | 105.1 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,273.0 | 785.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,426.0 | 11,972.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.5 | 800.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,715.5 | 5,356.5 | 1.63× faster |
| Array method: min | 1,024 elements | 722.5 | 444.0 | 1.63× faster |
| integer maximum | 1,024 elements, int64 | 823.0 | 504.3 | 1.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,288.5 | 786.5 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,154.0 | 2,532.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,763.5 | 2,902.5 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 861.3 | 524.6 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.0 | 767.0 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,281.0 | 777.0 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 2,449.1 | 1,482.6 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 791.5 | 1.65× faster |
| zeros | 3 elements | 170.1 | 102.8 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,126.0 | 680.2 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.0 | 811.0 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 396.5 | 239.0 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,154.0 | 692.2 | 1.67× faster |
| log | 1,024 elements | 6,096.8 | 3,653.8 | 1.67× faster |
| empty | 3 elements | 169.1 | 101.3 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 988.0 | 591.5 | 1.67× faster |
| Output reuse: add | 512 × 3, float64 | 1,009.2 | 602.8 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,836.1 | 5,261.4 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,558.0 | 2,711.0 | 1.68× faster |
| logical or | 1,024 elements | 1,602.5 | 952.8 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,401.0 | 2,616.5 | 1.68× faster |
| ndim | 1,024 elements | 179.2 | 106.4 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,494.5 | 886.6 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.5 | 784.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,244.5 | 10,191.0 | 1.69× faster |
| take | 1,024 elements | 2,245.5 | 1,325.1 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,347.5 | 794.0 | 1.70× faster |
| where(condition): 1d | 8 elements | 375.6 | 221.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,994.5 | 2,921.0 | 1.71× faster |
| ndim | 3 elements | 179.8 | 105.0 | 1.71× faster |
| diagonal | 1 × 3 | 617.1 | 359.0 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.0 | 808.0 | 1.72× faster |
| indices | 32 × 32 | 3,175.7 | 1,846.9 | 1.72× faster |
| integer negative | 1,024 elements, int64 | 559.8 | 325.1 | 1.72× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,874.0 | 2,249.5 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.5 | 689.5 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,513.9 | 1,459.5 | 1.72× faster |
| right shift | 3 elements | 381.5 | 221.4 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.5 | 691.0 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,324.5 | 767.5 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,211.0 | 1,279.1 | 1.73× faster |
| zeros | 1,024 elements | 321.4 | 185.6 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 414.0 | 239.0 | 1.73× faster |
| copysign | 3 elements | 400.0 | 230.7 | 1.73× faster |
| integer operator.add | 1,024 elements, int64 | 712.6 | 410.7 | 1.74× faster |
| diagonal | 32 × 32 | 619.3 | 356.7 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,379.0 | 793.5 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,025.0 | 2,316.0 | 1.74× faster |
| var | 1,024 elements | 10,671.6 | 6,133.4 | 1.74× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,043.3 | 598.9 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,074.0 | 2,908.5 | 1.74× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,276.0 | 731.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,646.5 | 4,944.5 | 1.75× faster |
| nvarray | 1,024 elements | 294.2 | 168.2 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,336.0 | 763.5 | 1.75× faster |
| exp | 1,024 elements | 6,072.7 | 3,467.4 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,877.0 | 5,066.5 | 1.75× faster |
| size | 3 elements | 217.6 | 124.1 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,857.0 | 2,196.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,523.5 | 2,574.0 | 1.76× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,742.5 | 991.5 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,318.5 | 749.5 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.0 | 785.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,437.2 | 1,950.9 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,363.5 | 773.0 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,338.0 | 758.5 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 758.5 | 1.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 758.5 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,042.5 | 9,657.5 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,975.0 | 14,690.0 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,804.5 | 4,974.8 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,999.0 | 2,824.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 448.7 | 253.4 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,105.0 | 2,316.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,185.5 | 2,361.0 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 427.5 | 241.0 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,217.5 | 14,178.5 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.5 | 759.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,364.5 | 4,698.0 | 1.78× faster |
| size | 1,024 elements | 219.2 | 123.1 | 1.78× faster |
| in-place floor divide | 1,024 elements | 2,078.0 | 1,166.5 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 730.2 | 409.7 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 427.0 | 239.5 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,276.5 | 1,275.5 | 1.78× faster |
| Array method: all | 1,024 elements | 1,258.3 | 703.9 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,146.0 | 2,317.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,274.0 | 1,828.5 | 1.79× faster |
| empty like | 3 elements | 280.2 | 156.2 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,904.0 | 1,060.9 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,887.0 | 1,608.5 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.5 | 2,553.0 | 1.80× faster |
| add | 3 elements | 377.4 | 209.9 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,841.5 | 2,130.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,397.0 | 773.5 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,296.5 | 14,547.0 | 1.81× faster |
| multiply | 3 elements | 378.2 | 209.1 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,175.5 | 1,755.5 | 1.81× faster |
| fabs | 3 elements | 361.5 | 199.8 | 1.81× faster |
| array | 3 elements | 338.2 | 186.6 | 1.81× faster |
| Output reuse: stack | 512 × 3, float64 | 7,157.1 | 3,946.0 | 1.81× faster |
| fmin | 3 elements | 428.6 | 236.1 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.5 | 621.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,013.0 | 2,208.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,940.0 | 2,715.0 | 1.82× faster |
| column stack | 1,024 elements | 2,578.5 | 1,416.7 | 1.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,054.5 | 2,227.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,726.0 | 4,792.0 | 1.82× faster |
| Array method: max | 1,024 elements | 731.3 | 401.4 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 620.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,303.0 | 2,903.5 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 618.5 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,363.5 | 746.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,342.5 | 10,576.5 | 1.83× faster |
| where | 1,024 elements | 1,674.8 | 915.6 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,035.0 | 565.5 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,250.0 | 1,227.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,251.0 | 2,315.5 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,106.0 | 2,781.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,440.5 | 10,035.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,211.0 | 2,287.0 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 519.8 | 282.1 | 1.84× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,141.5 | 619.0 | 1.84× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,883.0 | 1,021.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,734.5 | 13,403.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,813.0 | 13,983.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,593.5 | 12,776.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 460.7 | 249.3 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,227.0 | 1,744.5 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,341.0 | 13,154.5 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 447.0 | 241.5 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,336.5 | 722.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,303.5 | 1,784.5 | 1.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,150.2 | 621.1 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,374.5 | 742.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.5 | 621.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,276.5 | 2,306.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,366.5 | 9,903.0 | 1.85× faster |
| subtract | 1,024 elements | 1,158.4 | 624.0 | 1.86× faster |
| fromiter | 3 elements | 577.7 | 311.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,819.5 | 2,591.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,327.5 | 10,392.5 | 1.86× faster |
| bincount | 3 elements | 352.8 | 189.6 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,188.5 | 638.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,855.0 | 2,605.5 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.5 | 626.0 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.4 | 531.4 | 1.86× faster |
| sinh | 3 elements | 402.6 | 215.9 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,695.5 | 2,517.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,362.5 | 730.5 | 1.87× faster |
| var | 3 elements | 8,856.0 | 4,743.8 | 1.87× faster |
| arcsinh | 3 elements | 403.6 | 216.1 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,873.0 | 1,537.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,729.0 | 3,597.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,261.0 | 11,896.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 415.6 | 222.0 | 1.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,151.0 | 614.0 | 1.87× faster |
| atleast 2d | 3 elements | 473.4 | 252.1 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.5 | 614.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,476.0 | 9,300.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,179.5 | 627.5 | 1.88× faster |
| integer add | 1,024 elements, int64 | 674.0 | 357.9 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,020.0 | 541.5 | 1.88× faster |
| atleast 2d | 1,024 elements | 475.5 | 252.3 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,994.5 | 3,710.0 | 1.89× faster |
| squeeze | 1 × 16 × 64 | 282.9 | 149.7 | 1.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,727.0 | 3,030.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.5 | 602.5 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.5 | 606.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,786.5 | 2,528.0 | 1.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.8 | 204.2 | 1.89× faster |
| negative | 1,024 elements | 568.2 | 299.9 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,424.0 | 751.0 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,737.0 | 3,021.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,737.0 | 1.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,214.0 | 639.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,970.0 | 2,613.5 | 1.90× faster |
| empty | 1,024 elements | 218.4 | 114.8 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 436.0 | 229.0 | 1.90× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,156.0 | 606.5 | 1.91× faster |
| fmax | 3 elements | 449.3 | 235.7 | 1.91× faster |
| Array method: copy | 3 elements | 242.1 | 126.9 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,322.5 | 2,265.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,530.5 | 802.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,533.0 | 2,375.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,294.0 | 2,773.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,318.5 | 2,261.5 | 1.91× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,176.0 | 615.7 | 1.91× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,305.8 | 1,730.5 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 682.4 | 356.7 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 464.5 | 242.7 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,786.7 | 14,510.8 | 1.91× faster |
| ceil | 3 elements | 349.3 | 182.4 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.0 | 602.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,182.5 | 11,055.0 | 1.92× faster |
| bitwise or | 1,024 elements | 701.1 | 365.7 | 1.92× faster |
| Array method: flatten | 3 elements | 247.4 | 129.0 | 1.92× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,522.0 | 793.5 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,921.0 | 11,421.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,837.0 | 3,040.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,114.0 | 2,663.5 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.9 | 510.6 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,178.0 | 11,540.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,760.5 | 2,475.5 | 1.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.0 | 625.5 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,507.5 | 12,731.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,845.5 | 3,036.5 | 1.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,153.5 | 598.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,825.5 | 11,835.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,924.5 | 3,070.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,324.5 | 1,722.5 | 1.93× faster |
| array | 1,024 elements | 30,135.2 | 15,608.4 | 1.93× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,805.9 | 2,487.6 | 1.93× faster |
| Array protocol: unpickle | 3 int64 elements | 2,996.7 | 1,550.9 | 1.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 741.3 | 382.9 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,239.5 | 2,189.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,124.0 | 1,613.0 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,288.0 | 2,214.0 | 1.94× faster |
| invert | 1,024 elements | 569.8 | 294.2 | 1.94× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,373.5 | 709.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,364.0 | 2,251.5 | 1.94× faster |
| bitwise xor | 1,024 elements | 724.1 | 373.4 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,041.5 | 537.0 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,436.0 | 740.0 | 1.94× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 624.0 | 1.94× faster |
| bitwise not | 1,024 elements | 570.6 | 294.0 | 1.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.0 | 593.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,854.0 | 2,500.5 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,331.5 | 2,231.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,138.5 | 11,390.0 | 1.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,237.9 | 2,690.9 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,348.0 | 1,719.5 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,390.0 | 712.5 | 1.95× faster |
| fmin.different | 3 elements | 390.5 | 200.1 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,053.0 | 2,589.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,369.0 | 2,238.5 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,362.5 | 1,720.5 | 1.95× faster |
| rint | 3 elements | 360.5 | 184.4 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,566.5 | 2,332.5 | 1.96× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,029.8 | 525.4 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,654.5 | 2,374.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,087.0 | 2,593.0 | 1.96× faster |
| expm1 | 3 elements | 375.7 | 191.4 | 1.96× faster |
| logical xor | 3 elements | 378.4 | 192.7 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,399.5 | 1,731.0 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 727.0 | 370.0 | 1.96× faster |
| sin out | 8 elements | 445.4 | 226.5 | 1.97× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,074.5 | 546.0 | 1.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,188.5 | 603.5 | 1.97× faster |
| abs | 1,024 elements | 597.6 | 303.3 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,571.5 | 797.0 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 784.2 | 397.3 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,496.5 | 11,387.5 | 1.98× faster |
| log1p | 3 elements | 381.9 | 193.1 | 1.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,780.0 | 1,405.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,315.5 | 2,687.0 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,589.0 | 2,319.5 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,565.5 | 2,806.0 | 1.98× faster |
| log10 | 3 elements | 384.2 | 193.7 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,080.5 | 2,560.0 | 1.98× faster |
| operator.xor | 1,024 elements | 708.2 | 356.7 | 1.99× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 746.2 | 375.2 | 1.99× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,382.0 | 1,700.5 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,639.0 | 2,835.0 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,189.5 | 2,608.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,062.0 | 2,536.5 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,161.0 | 1,582.5 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,712.2 | 2,358.0 | 2.00× faster |
| empty like | 1,024 elements | 311.2 | 155.7 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,434.0 | 1,718.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,626.5 | 1,813.0 | 2.00× faster |
| degrees | 3 elements | 335.1 | 167.5 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.5 | 572.0 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 655.3 | 327.5 | 2.00× faster |
| 3D vector addition | pre-existing rows | 399.8 | 199.8 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,646.0 | 2,320.0 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 751.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 644.0 | 2.00× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,266.4 | 1,131.3 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.0 | 575.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.0 | 599.5 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,271.5 | 1,131.0 | 2.01× faster |
| bitwise invert | 1,024 elements | 593.7 | 295.4 | 2.01× faster |
| rad2deg | 3 elements | 335.6 | 166.9 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,265.0 | 2,120.0 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 3,815.5 | 1,896.0 | 2.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,013.4 | 1,993.3 | 2.01× faster |
| arctan | 3 elements | 375.2 | 186.2 | 2.02× faster |
| nonzero | 1,024 elements | 2,928.6 | 1,452.4 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 711.4 | 352.7 | 2.02× faster |
| deg2rad | 3 elements | 334.9 | 165.9 | 2.02× faster |
| logical or | 3 elements | 382.6 | 189.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,447.0 | 11,115.5 | 2.02× faster |
| log | 3 elements | 377.3 | 186.5 | 2.02× faster |
| arcsin | 3 elements | 374.6 | 185.1 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,208.0 | 596.5 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,569.0 | 2,254.0 | 2.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.5 | 567.0 | 2.03× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,533.3 | 2,724.9 | 2.03× faster |
| divide | 3 elements | 365.5 | 179.9 | 2.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,195.0 | 588.0 | 2.03× faster |
| integer operator.invert | 1,024 elements, int64 | 591.3 | 290.8 | 2.03× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.5 | 612.5 | 2.03× faster |
| log2 | 3 elements | 376.5 | 185.1 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,033.5 | 2,474.0 | 2.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.0 | 575.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,027.5 | 3,448.5 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 405.2 | 198.6 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,894.5 | 3,378.0 | 2.04× faster |
| arctan2 | 3 elements | 410.7 | 201.2 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,333.5 | 1,632.0 | 2.04× faster |
| Output reuse: add | 8 × 3, float64 | 654.1 | 320.1 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 408.0 | 199.6 | 2.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,071.0 | 523.5 | 2.05× faster |
| exp | 3 elements | 373.5 | 182.5 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,935.5 | 1,921.0 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 405.1 | 197.7 | 2.05× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,553.7 | 2,709.4 | 2.05× faster |
| cumprod | 1,024 elements | 5,208.9 | 2,539.7 | 2.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,263.5 | 616.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.5 | 606.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,446.0 | 4,600.0 | 2.05× faster |
| 2D vector addition | pre-existing rows | 406.8 | 198.1 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,762.5 | 1,831.0 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 407.5 | 198.1 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,106.5 | 1,993.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,415.5 | 687.0 | 2.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 315.4 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,602.0 | 4,658.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,873.0 | 2,847.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,862.0 | 2,840.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,562.0 | 2,694.5 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,042.0 | 989.0 | 2.06× faster |
| true divide | 3 elements | 371.3 | 179.8 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,958.5 | 1,431.5 | 2.07× faster |
| arange | 1,024 elements | 687.5 | 332.4 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,898.5 | 1,401.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,427.5 | 1,655.5 | 2.07× faster |
| radians | 3 elements | 334.4 | 161.3 | 2.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.0 | 553.0 | 2.07× faster |
| absolute | 1,024 elements | 619.8 | 298.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,203.0 | 1,542.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 927.5 | 446.0 | 2.08× faster |
| prod | 1,024 elements | 2,379.5 | 1,143.9 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 869.0 | 417.5 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,041.0 | 1,460.5 | 2.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 657.4 | 315.7 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,621.5 | 2,215.5 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 736.5 | 353.0 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 839.0 | 401.0 | 2.09× faster |
| squared distance | 1,024 elements | 1,587.0 | 758.4 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,489.5 | 2,144.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,543.0 | 1,691.0 | 2.10× faster |
| where(condition): 2d | 8 × 2 | 681.6 | 324.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 735.5 | 350.0 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,184.5 | 1,988.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,894.0 | 2,323.0 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,845.0 | 1,347.5 | 2.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,346.0 | 637.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,995.5 | 1,417.5 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,066.0 | 1,450.5 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.5 | 618.5 | 2.11× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 670.0 | 316.5 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,413.5 | 667.5 | 2.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,100.4 | 1,463.3 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.5 | 612.5 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,436.5 | 676.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,951.0 | 1,385.5 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.0 | 605.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,918.5 | 3,716.5 | 2.13× faster |
| Arguments: interp period | 512 elements | 16,686.9 | 7,830.1 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,709.0 | 1,740.0 | 2.13× faster |
| array split | 1,024 elements | 5,978.2 | 2,803.5 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.5 | 614.0 | 2.13× faster |
| signbit | 3 elements | 365.3 | 171.1 | 2.14× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 659.0 | 308.5 | 2.14× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,946.2 | 5,585.2 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 661.0 | 309.0 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,445.4 | 675.3 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,190.5 | 1,955.0 | 2.14× faster |
| Output reuse: invert | 8 × 3, int64 | 387.5 | 180.7 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.0 | 632.0 | 2.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,333.0 | 621.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,449.0 | 1,606.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,205.0 | 1,492.0 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,349.5 | 628.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,047.0 | 2,346.5 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 822.0 | 382.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,828.5 | 849.0 | 2.15× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.0 | 618.5 | 2.16× faster |
| Array method: flatten | 1,024 elements | 422.3 | 195.5 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.5 | 650.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,809.0 | 1,761.0 | 2.16× faster |
| Array method: astype | 3 elements | 313.5 | 144.9 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 618.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,798.0 | 1,754.0 | 2.17× faster |
| split | 1,024 elements | 6,366.2 | 2,937.6 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.0 | 633.5 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,991.0 | 1,377.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,603.0 | 8,567.5 | 2.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,663.0 | 2,147.5 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,735.0 | 799.0 | 2.17× faster |
| left shift | 3 elements | 380.0 | 174.9 | 2.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,487.3 | 684.5 | 2.17× faster |
| isnan | 3 elements | 377.0 | 173.5 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,002.5 | 2,301.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,376.5 | 633.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,168.0 | 1,456.0 | 2.18× faster |
| copy | 3 elements | 426.4 | 195.8 | 2.18× faster |
| integer divmod | 3 elements, int64 | 977.8 | 448.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,861.0 | 1,770.5 | 2.18× faster |
| arange | 3 elements | 369.7 | 169.4 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 920.5 | 421.5 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,067.0 | 488.5 | 2.18× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 836.4 | 382.9 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 393.2 | 179.7 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,325.0 | 605.5 | 2.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,805.0 | 3,565.5 | 2.19× faster |
| Output reuse: rint | 8 × 3, float64 | 382.8 | 174.8 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,593.5 | 2,097.5 | 2.19× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 607.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,845.5 | 8,141.5 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.5 | 599.0 | 2.19× faster |
| argmax | 1,024 elements | 1,137.7 | 518.6 | 2.19× faster |
| arcsinh | 1,024 elements | 17,006.9 | 7,750.2 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,419.0 | 646.5 | 2.19× faster |
| integer pow | 3 elements, int64 | 374.9 | 170.6 | 2.20× faster |
| Output reuse: sign | 8 × 3, float64 | 414.7 | 188.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,686.0 | 2,129.5 | 2.20× faster |
| operator.divmod | 3 elements | 1,025.3 | 465.7 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,348.5 | 612.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,562.5 | 2,066.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 403.3 | 182.6 | 2.21× faster |
| searchsorted | 1,024 elements | 13,633.4 | 6,167.7 | 2.21× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,505.5 | 680.7 | 2.21× faster |
| isinf | 3 elements | 378.9 | 171.2 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 608.5 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,278.5 | 577.5 | 2.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,500.6 | 5,642.8 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,209.0 | 22,657.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.5 | 175.9 | 2.22× faster |
| integer power | 3 elements, int64 | 374.1 | 168.1 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,047.5 | 2,268.0 | 2.23× faster |
| array equal | 1,024 elements | 1,594.7 | 716.5 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,847.5 | 2,176.5 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 606.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,508.0 | 22,655.5 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 634.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,089.0 | 2,277.5 | 2.23× faster |
| Output reuse: ceil | 8 × 3, float64 | 395.4 | 176.8 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,710.0 | 5,682.5 | 2.24× faster |
| integer remainder | 3 elements, int64 | 405.4 | 181.0 | 2.24× faster |
| flatnonzero | 1,024 elements | 3,451.4 | 1,540.3 | 2.24× faster |
| unique: return counts | 512 elements | 12,234.7 | 5,456.8 | 2.24× faster |
| integer equal | 3 elements, int64 | 375.6 | 167.5 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,438.5 | 641.5 | 2.24× faster |
| Output reuse: sqrt | 8 × 3, float64 | 385.8 | 172.0 | 2.24× faster |
| array equiv | 1,024 elements | 1,903.7 | 848.4 | 2.24× faster |
| integer mod | 3 elements, int64 | 406.2 | 181.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,922.5 | 8,429.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,233.5 | 549.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,634.0 | 727.0 | 2.25× faster |
| isfinite | 3 elements | 382.1 | 170.0 | 2.25× faster |
| Output reuse: floor | 8 × 3, float64 | 395.6 | 176.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 375.4 | 166.8 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.0 | 624.5 | 2.25× faster |
| bitwise or | 3 elements | 371.5 | 164.6 | 2.26× faster |
| bitwise and | 3 elements | 371.6 | 164.4 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,724.0 | 1,647.0 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.5 | 2,159.5 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,481.1 | 653.5 | 2.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 404.0 | 178.1 | 2.27× faster |
| hypot | 3 elements | 384.2 | 169.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 401.2 | 176.4 | 2.27× faster |
| floor | 3 elements | 344.7 | 151.5 | 2.28× faster |
| bitwise xor | 3 elements | 376.5 | 165.4 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,286.5 | 564.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,001.0 | 1,750.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 680.5 | 297.5 | 2.29× faster |
| equal | 3 elements | 387.4 | 169.3 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,953.0 | 2,163.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 377.0 | 164.6 | 2.29× faster |
| Output reuse: negative | 8 × 3, float64 | 400.1 | 174.6 | 2.29× faster |
| transpose | 16 × 64 | 363.0 | 158.2 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,891.5 | 2,131.0 | 2.30× faster |
| integer greater | 3 elements, int64 | 376.3 | 163.9 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 920.0 | 400.5 | 2.30× faster |
| integer less equal | 3 elements, int64 | 375.7 | 163.4 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,078.0 | 2,208.5 | 2.30× faster |
| array split | 3 elements | 5,061.4 | 2,200.9 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 845.5 | 367.5 | 2.30× faster |
| Output reuse: positive | 8 × 3, float64 | 395.6 | 171.8 | 2.30× faster |
| integer less | 3 elements, int64 | 377.6 | 163.4 | 2.31× faster |
| not equal | 3 elements | 385.7 | 166.9 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,167.5 | 2,235.5 | 2.31× faster |
| less equal | 3 elements | 385.5 | 166.4 | 2.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 756.0 | 326.2 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,009.5 | 2,161.0 | 2.32× faster |
| Output reuse: abs | 8 × 3, float64 | 399.5 | 172.1 | 2.32× faster |
| sqrt out | 8 elements | 379.3 | 163.2 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,448.0 | 623.0 | 2.32× faster |
| less | 3 elements | 386.9 | 166.4 | 2.33× faster |
| Array method: copy | 1,024 elements | 445.1 | 191.4 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,504.0 | 11,385.2 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.5 | 606.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,850.5 | 793.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,257.5 | 538.5 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,453.0 | 2,334.5 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,470.5 | 2,341.0 | 2.34× faster |
| greater equal | 3 elements | 387.8 | 165.5 | 2.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,306.3 | 1,410.1 | 2.34× faster |
| tan | 3 elements | 348.1 | 148.3 | 2.35× faster |
| copysign | 1,024 elements | 1,291.5 | 549.2 | 2.35× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,506.4 | 639.2 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,718.5 | 1,153.5 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.5 | 632.0 | 2.36× faster |
| greater | 3 elements | 393.6 | 167.0 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,816.5 | 1,194.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,917.5 | 8,015.0 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,793.5 | 1,181.0 | 2.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,392.5 | 588.5 | 2.37× faster |
| Output reuse: left shift | 8 × 3, int64 | 752.1 | 317.8 | 2.37× faster |
| Array protocol: pickle | 3 int64 elements | 4,249.5 | 1,794.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,112.5 | 1,736.5 | 2.37× faster |
| integer add | 3 elements, int64 | 375.7 | 158.6 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 11,075.5 | 2.37× faster |
| cos | 3 elements | 348.8 | 146.5 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 394.8 | 165.7 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,201.5 | 503.5 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,254.0 | 525.5 | 2.39× faster |
| integer power | 1,024 elements, int64 | 2,383.9 | 998.4 | 2.39× faster |
| Output reuse: take | 512 × 3, float64 | 3,513.4 | 1,470.3 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,899.0 | 1,213.0 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,234.5 | 516.0 | 2.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.5 | 610.0 | 2.39× faster |
| nonzero | 3 elements | 507.4 | 212.0 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,305.1 | 961.7 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,508.0 | 629.0 | 2.40× faster |
| 2D vector component-wise division | pre-existing rows | 393.9 | 164.2 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,825.0 | 759.5 | 2.40× faster |
| logical and | 3 elements | 382.3 | 158.9 | 2.41× faster |
| shape | 1,024 elements | 204.2 | 84.8 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,572.0 | 652.5 | 2.41× faster |
| split | 3 elements | 5,553.2 | 2,303.8 | 2.41× faster |
| integer multiply | 3 elements, int64 | 376.7 | 156.1 | 2.41× faster |
| integer pow | 1,024 elements, int64 | 2,407.9 | 997.6 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,028.0 | 7,468.5 | 2.41× faster |
| maximum | 3 elements | 389.2 | 161.2 | 2.41× faster |
| shape | 3 elements | 204.3 | 84.6 | 2.41× faster |
| transpose | 1 × 3 | 363.4 | 150.2 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 605.0 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 701.5 | 289.0 | 2.43× faster |
| minimum | 3 elements | 391.1 | 161.1 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,921.5 | 11,074.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,440.5 | 592.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,773.0 | 10,578.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 413.8 | 169.7 | 2.44× faster |
| sin | 3 elements | 353.1 | 144.7 | 2.44× faster |
| isscalar | 3 elements | 679.7 | 278.4 | 2.44× faster |
| result type | 1,024 elements | 184.0 | 75.3 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,697.0 | 1,921.0 | 2.45× faster |
| unravel index | 3 elements | 772.6 | 315.7 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 577.0 | 235.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 669.0 | 273.0 | 2.45× faster |
| vstack | 1,024 elements | 2,258.4 | 920.6 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,487.0 | 606.0 | 2.45× faster |
| result type | 3 elements | 183.8 | 74.9 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 722.5 | 294.0 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 678.5 | 276.0 | 2.46× faster |
| interp.unordered | 3 elements | 777.2 | 315.8 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,049.5 | 10,581.0 | 2.46× faster |
| integer operator.greater equal | 3 elements, int64 | 409.4 | 166.2 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,422.1 | 981.7 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,422.6 | 980.4 | 2.47× faster |
| integer subtract | 3 elements, int64 | 383.9 | 155.3 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,760.5 | 1,518.5 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,496.0 | 604.0 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,502.0 | 606.0 | 2.48× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,895.5 | 1,168.0 | 2.48× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 941.5 | 379.7 | 2.48× faster |
| Output reuse: vecdot | 8 × 3, float64 | 942.2 | 378.6 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,021.0 | 1,212.5 | 2.49× faster |
| operator.floordiv | 3 elements | 438.9 | 176.1 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,168.8 | 869.8 | 2.49× faster |
| arctan | 1,024 elements | 6,214.0 | 2,487.4 | 2.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,076.2 | 831.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.5 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,369.5 | 1,746.5 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,264.0 | 2,104.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,366.5 | 545.5 | 2.51× faster |
| isscalar | 1,024 elements | 678.7 | 270.6 | 2.51× faster |
| integer operator.remainder | 3 elements, int64 | 428.5 | 170.8 | 2.51× faster |
| copy | 1,024 elements | 665.2 | 265.1 | 2.51× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,126.7 | 1,644.6 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,378.0 | 9,714.0 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,414.0 | 1,756.5 | 2.51× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,489.3 | 10,537.9 | 2.51× faster |
| log1p | 1,024 elements | 8,361.2 | 3,324.9 | 2.51× faster |
| integer positive | 3 elements, int64 | 335.5 | 133.4 | 2.51× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,459.0 | 579.5 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,401.0 | 1,747.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,702.5 | 1,865.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,440.0 | 571.0 | 2.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,916.0 | 1,947.0 | 2.52× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 856.5 | 339.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,462.0 | 9,675.5 | 2.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 835.5 | 330.4 | 2.53× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,309.0 | 517.5 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 760.5 | 300.5 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 403.5 | 159.4 | 2.53× faster |
| interp | 3 elements | 772.6 | 305.2 | 2.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,330.5 | 525.5 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,911.8 | 3,517.8 | 2.53× faster |
| arcsin | 1,024 elements | 6,218.4 | 2,454.3 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,253.0 | 494.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,229.0 | 1,274.0 | 2.53× faster |
| integer operator.not equal | 3 elements, int64 | 403.4 | 159.1 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 386.4 | 152.1 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,476.5 | 1,761.5 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 395.7 | 155.7 | 2.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,883.2 | 740.9 | 2.54× faster |
| integer operator.greater | 3 elements, int64 | 404.4 | 159.1 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,422.0 | 559.0 | 2.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,150.0 | 8,306.0 | 2.55× faster |
| divmod | 3 elements | 978.7 | 384.2 | 2.55× faster |
| matmul | 1,024 elements | 871.9 | 342.1 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,057.5 | 1,591.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 766.5 | 300.5 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,943.5 | 1,546.0 | 2.55× faster |
| random.rand | 3 elements | 543.3 | 212.9 | 2.55× faster |
| integer operator.less equal | 3 elements, int64 | 403.4 | 157.5 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,406.5 | 1,717.5 | 2.57× faster |
| operator.right shift | 3 elements | 404.3 | 157.5 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,422.5 | 554.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 789.0 | 307.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,352.0 | 526.0 | 2.57× faster |
| positive | 3 elements | 340.4 | 132.4 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,865.5 | 1,113.0 | 2.57× faster |
| integer operator.less | 3 elements, int64 | 404.1 | 156.9 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.5 | 1,786.5 | 2.58× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,674.0 | 2,201.0 | 2.58× faster |
| integer operator.bitwise and | 3 elements, int64 | 404.4 | 156.8 | 2.58× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,433.0 | 554.5 | 2.58× faster |
| around.decimals | 3 elements | 2,240.2 | 866.4 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,591.5 | 615.5 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,097.5 | 6,994.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,192.0 | 9,340.5 | 2.59× faster |
| integer operator.bitwise or | 3 elements, int64 | 404.7 | 156.2 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,811.5 | 1,469.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,755.0 | 2,218.5 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,345.0 | 518.0 | 2.60× faster |
| invert | 3 elements | 336.0 | 129.4 | 2.60× faster |
| bitwise not | 3 elements | 335.9 | 129.3 | 2.60× faster |
| in-place right shift | 1,024 elements | 1,387.5 | 534.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,321.5 | 508.5 | 2.60× faster |
| integer negative | 3 elements, int64 | 341.6 | 131.4 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,391.5 | 2,073.5 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,569.0 | 1,755.5 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,166.0 | 9,285.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 332.3 | 127.6 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,508.5 | 1,731.0 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,481.0 | 5,175.5 | 2.60× faster |
| repeat | 1,024 elements | 2,836.2 | 1,088.5 | 2.61× faster |
| reshape | 1,024 elements | 647.4 | 248.3 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,527.0 | 1,734.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,388.0 | 531.5 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 730.0 | 279.5 | 2.61× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,389.5 | 532.0 | 2.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,275.5 | 9,672.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,342.5 | 513.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,449.5 | 2,083.0 | 2.62× faster |
| sign | 3 elements | 349.2 | 133.4 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,740.0 | 2,192.5 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,825.5 | 1,459.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,700.0 | 3,317.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,802.0 | 1,449.0 | 2.62× faster |
| logical not | 3 elements | 343.0 | 130.6 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,209.5 | 1,220.0 | 2.63× faster |
| log2 | 1,024 elements | 7,457.3 | 2,832.1 | 2.63× faster |
| diff | 1,024 elements | 2,408.8 | 913.2 | 2.64× faster |
| bitwise invert | 3 elements | 341.1 | 129.3 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,386.0 | 9,619.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,625.5 | 1,750.5 | 2.64× faster |
| operator.left shift | 3 elements | 410.4 | 155.3 | 2.64× faster |
| integer abs | 3 elements, int64 | 337.3 | 127.5 | 2.65× faster |
| round.decimals | 3 elements | 2,291.0 | 865.0 | 2.65× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,193.5 | 7,246.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,618.0 | 3,250.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,129.5 | 1,179.5 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,880.5 | 7,115.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,868.0 | 1,456.5 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,381.0 | 520.0 | 2.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,922.0 | 1,476.5 | 2.66× faster |
| Output reuse: round | 8 × 3, float64 | 978.8 | 368.3 | 2.66× faster |
| Arguments: index range | 512 × 3, float64 | 26,857.0 | 10,099.3 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,401.5 | 2,028.5 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,375.5 | 1,642.5 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,873.5 | 1,454.0 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,296.5 | 3,484.2 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.7 | 152.3 | 2.67× faster |
| frombuffer.offset | 3 elements | 478.5 | 178.8 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,808.2 | 4,036.2 | 2.68× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,451.5 | 542.0 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,337.5 | 1,619.0 | 2.68× faster |
| integer maximum | 3 elements, int64 | 381.0 | 142.2 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,926.0 | 1,464.0 | 2.68× faster |
| integer minimum | 3 elements, int64 | 381.4 | 142.1 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,865.7 | 4,791.2 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,444.0 | 537.5 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,725.0 | 6,970.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,443.5 | 2,026.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,857.0 | 1,435.5 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,345.0 | 500.5 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,029.0 | 1,498.5 | 2.69× faster |
| count nonzero | 3 elements | 274.0 | 101.9 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,118.5 | 1,159.0 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 484.3 | 179.4 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,340.0 | 5,675.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.0 | 2,094.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,341.0 | 1,234.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,024.5 | 2,224.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,456.5 | 1,644.0 | 2.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,512.5 | 9,771.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,392.0 | 513.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,372.5 | 5,662.5 | 2.71× faster |
| argmin | 1,024 elements | 1,134.8 | 418.0 | 2.71× faster |
| integer true divide | 3 elements, int64 | 829.8 | 305.6 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,431.5 | 527.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,687.0 | 5,400.5 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,940.0 | 1,448.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,418.5 | 521.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,410.5 | 2,353.5 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,526.0 | 2,023.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,502.0 | 1,648.0 | 2.73× faster |
| sqrt | 3 elements | 332.8 | 121.8 | 2.73× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,934.3 | 1,802.4 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,385.0 | 504.5 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,149.0 | 1,145.5 | 2.75× faster |
| integer divide | 3 elements, int64 | 844.1 | 305.7 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,304.0 | 1,196.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,278.5 | 1,186.5 | 2.76× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,023.0 | 732.0 | 2.76× faster |
| diag | 3 elements | 984.1 | 355.6 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,090.5 | 2,920.5 | 2.77× faster |
| integer operator.multiply | 3 elements, int64 | 407.0 | 146.9 | 2.77× faster |
| reshape | 3 elements | 643.5 | 231.5 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,056.5 | 2,178.5 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,515.0 | 1,982.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,420.0 | 1,229.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,462.5 | 525.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,395.5 | 2,297.5 | 2.78× faster |
| integer operator.add | 3 elements, int64 | 409.0 | 146.9 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,385.0 | 1,573.0 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,513.0 | 6,994.5 | 2.79× faster |
| Array protocol: iter | 1,024 int64 elements | 29,135.2 | 10,437.8 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,042.0 | 5,385.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,559.0 | 2,344.5 | 2.80× faster |
| dot | 1,024 elements | 667.0 | 237.9 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,409.0 | 500.0 | 2.82× faster |
| fliplr | 3 elements | 343.7 | 121.9 | 2.82× faster |
| fliplr | 1,024 elements | 344.1 | 122.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,496.5 | 2,300.0 | 2.82× faster |
| integer operator.subtract | 3 elements, int64 | 415.9 | 147.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,499.0 | 4,768.5 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,247.5 | 792.6 | 2.84× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,122.5 | 9,908.5 | 2.84× faster |
| negative | 3 elements | 349.3 | 123.0 | 2.84× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,541.3 | 542.1 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,379.0 | 485.0 | 2.84× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,263.5 | 2,554.6 | 2.84× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 604.3 | 212.4 | 2.85× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,516.6 | 532.8 | 2.85× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,524.4 | 535.5 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,757.5 | 2,720.5 | 2.85× faster |
| 2D vector absolute value | pre-existing rows | 349.4 | 122.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,366.5 | 479.0 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,605.2 | 3,365.9 | 2.85× faster |
| sort | 3 elements, non-monotonic | 793.4 | 277.9 | 2.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,510.9 | 3,325.6 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,926.5 | 673.5 | 2.86× faster |
| broadcast arrays | 3 elements | 1,043.3 | 364.7 | 2.86× faster |
| abs | 3 elements | 350.3 | 122.4 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,498.0 | 523.0 | 2.86× faster |
| absolute | 3 elements | 350.7 | 122.3 | 2.87× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,221.2 | 774.5 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,732.5 | 2,696.0 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 368.1 | 128.3 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,319.5 | 2,202.5 | 2.87× faster |
| ptp | 1,024 elements | 2,371.0 | 825.5 | 2.87× faster |
| broadcast arrays | 1,024 elements | 1,053.9 | 366.6 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 2,739.0 | 950.0 | 2.88× faster |
| 3D vector absolute value | pre-existing rows | 350.5 | 121.3 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,390.0 | 480.5 | 2.89× faster |
| integer operator.true divide | 3 elements, int64 | 841.9 | 290.9 | 2.89× faster |
| integer operator.invert | 3 elements, int64 | 359.6 | 124.2 | 2.90× faster |
| diag | 32 elements | 1,303.7 | 450.1 | 2.90× faster |
| column stack | 3 elements | 1,640.9 | 566.5 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 363.3 | 125.2 | 2.90× faster |
| stack | 1,024 elements | 2,526.5 | 869.2 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 364.0 | 125.2 | 2.91× faster |
| in-place mod | 3 elements | 1,025.0 | 352.5 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,855.5 | 1,663.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,858.0 | 1,660.5 | 2.93× faster |
| isneginf | 1,024 elements | 1,787.6 | 609.0 | 2.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,551.0 | 528.1 | 2.94× faster |
| integer operator.positive | 3 elements, int64 | 367.2 | 125.0 | 2.94× faster |
| Output reuse: minimum | 8 × 3, float64 | 664.5 | 225.7 | 2.94× faster |
| vstack | 3 elements | 1,761.6 | 597.8 | 2.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,922.6 | 652.3 | 2.95× faster |
| Array method: prod | 3 elements | 619.3 | 209.6 | 2.95× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,332.0 | 449.5 | 2.96× faster |
| in-place floor divide | 3 elements | 1,007.0 | 339.5 | 2.97× faster |
| distance | 1,024 elements | 2,405.9 | 811.0 | 2.97× faster |
| linspace: dtype=int64 | 512 samples | 6,775.5 | 2,281.7 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,479.5 | 497.0 | 2.98× faster |
| arccos | 1,024 elements | 7,016.7 | 2,356.7 | 2.98× faster |
| Output reuse: maximum | 8 × 3, float64 | 661.4 | 222.0 | 2.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,456.0 | 488.5 | 2.98× faster |
| expm1 | 1,024 elements | 7,507.2 | 2,518.0 | 2.98× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,061.6 | 4,378.3 | 2.98× faster |
| integer operator.absolute | 3 elements, int64 | 359.7 | 120.4 | 2.99× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 360.3 | 120.3 | 3.00× faster |
| inner | 1,024 elements | 865.3 | 288.8 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,885.3 | 629.2 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,427.5 | 475.0 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,196.1 | 729.9 | 3.01× faster |
| linspace: dtype=bool | 512 samples | 6,139.0 | 2,038.0 | 3.01× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,696.1 | 894.3 | 3.01× faster |
| in-place bitwise or | 1,024 elements | 1,268.0 | 419.0 | 3.03× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,057.6 | 349.3 | 3.03× faster |
| Output reuse: not equal | 8 × 3, float64 | 653.3 | 215.4 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,368.0 | 451.0 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,396.5 | 460.0 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,433.0 | 470.0 | 3.05× faster |
| eye | 2 × 2 | 996.4 | 326.8 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,276.6 | 418.3 | 3.05× faster |
| bool | scalar 1,024 | 255.7 | 83.7 | 3.05× faster |
| integer positive | 1,024 elements, int64 | 609.1 | 198.5 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,442.0 | 469.0 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,687.5 | 1,524.5 | 3.07× faster |
| array equiv | 3 elements | 1,544.2 | 501.8 | 3.08× faster |
| bool | scalar 3 | 256.8 | 83.4 | 3.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,409.0 | 456.5 | 3.09× faster |
| Arguments: searchsorted right | 512 elements | 960.0 | 310.8 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,547.5 | 6,951.5 | 3.10× faster |
| operator.matmul | 1,024 elements | 916.9 | 295.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 2,929.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,002.5 | 2,253.5 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,699.0 | 6,981.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,023.5 | 1,293.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,652.5 | 1,493.0 | 3.12× faster |
| all | 1,024 elements | 2,042.5 | 653.2 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,490.5 | 476.5 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,985.5 | 1,274.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,628.0 | 1,479.0 | 3.13× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,382.0 | 441.5 | 3.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.5 | 1,480.5 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,695.5 | 1,492.0 | 3.15× faster |
| Array method: sum | 1,024 elements | 943.9 | 299.8 | 3.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,469.0 | 466.0 | 3.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.0 | 1,465.5 | 3.16× faster |
| Output reuse: stack | 8 × 3, float64 | 2,294.9 | 725.7 | 3.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,681.0 | 1,476.0 | 3.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,860.7 | 586.1 | 3.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,612.7 | 820.9 | 3.18× faster |
| linspace: dtype=float64 | 512 samples | 5,607.4 | 1,760.6 | 3.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,678.5 | 1,467.0 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,121.0 | 1,603.0 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,654.0 | 1,456.5 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 832.5 | 260.5 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,994.0 | 1,249.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,577.5 | 1,432.0 | 3.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,995.5 | 1,249.5 | 3.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,587.9 | 3,617.8 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,386.5 | 432.0 | 3.21× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,243.0 | 387.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,709.0 | 1,776.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,679.0 | 1,765.5 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,175.7 | 986.1 | 3.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,386.0 | 429.5 | 3.23× faster |
| Arguments: unique equal nan | 512 elements | 11,380.8 | 3,521.2 | 3.23× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,426.0 | 441.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,979.0 | 2,156.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,107.0 | 1,576.5 | 3.24× faster |
| around | 1,024 elements | 1,438.1 | 443.8 | 3.24× faster |
| squared length | 1,024 elements | 744.7 | 229.5 | 3.24× faster |
| integer operator.positive | 1,024 elements, int64 | 599.4 | 184.7 | 3.25× faster |
| arccos | 3 elements | 525.4 | 161.6 | 3.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 672.0 | 206.6 | 3.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 693.7 | 212.2 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,467.0 | 448.5 | 3.27× faster |
| flatnonzero | 3 elements | 970.0 | 296.5 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,736.0 | 1,748.5 | 3.28× faster |
| cumsum | 1,024 elements | 3,823.9 | 1,165.4 | 3.28× faster |
| diff | 3 elements | 1,738.2 | 529.4 | 3.28× faster |
| trace | 32 × 32 | 1,015.9 | 309.3 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,408.5 | 1,341.0 | 3.29× faster |
| moveaxis | 16 × 64 | 2,064.7 | 627.9 | 3.29× faster |
| moveaxis | 1 × 3 | 2,067.5 | 628.0 | 3.29× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,203.0 | 365.0 | 3.30× faster |
| log10 | 1,024 elements | 9,336.0 | 2,826.6 | 3.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,575.5 | 1,383.0 | 3.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,445.0 | 436.5 | 3.31× faster |
| 3D vector negation | pre-existing rows | 374.6 | 113.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,014.5 | 1,210.5 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,741.0 | 1,730.5 | 3.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,160.1 | 952.0 | 3.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 639.1 | 192.4 | 3.32× faster |
| array equal | 3 elements | 1,322.8 | 397.7 | 3.33× faster |
| 2D vector negation | pre-existing rows | 374.7 | 112.5 | 3.33× faster |
| Array method: min | 3 elements | 540.5 | 162.2 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,355.0 | 3,704.5 | 3.34× faster |
| Array protocol: contains | 1,024 int64 elements | 1,903.9 | 570.4 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,979.0 | 3,585.5 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,960.7 | 586.5 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,442.0 | 430.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,090.0 | 1,219.5 | 3.35× faster |
| round | 1,024 elements | 1,353.0 | 402.6 | 3.36× faster |
| full like | 1,024 elements | 1,141.6 | 339.2 | 3.37× faster |
| full | 1,024 elements | 995.8 | 295.7 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,222.5 | 363.0 | 3.37× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,674.4 | 4,048.4 | 3.38× faster |
| Output reuse: less | 8 × 3, float64 | 646.2 | 190.9 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,018.5 | 1,184.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,922.5 | 3,514.0 | 3.39× faster |
| Output reuse: equal | 8 × 3, float64 | 647.6 | 190.7 | 3.40× faster |
| in-place bitwise and | 1,024 elements | 1,212.5 | 357.0 | 3.40× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 732.3 | 215.6 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,083.5 | 3,850.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,614.5 | 1,649.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,427.5 | 3,944.5 | 3.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,121.5 | 622.8 | 3.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 726.7 | 213.1 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,003.4 | 879.1 | 3.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,074.8 | 1,777.2 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,097.5 | 1,198.0 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,156.5 | 338.0 | 3.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,039.5 | 888.2 | 3.42× faster |
| Output reuse: greater | 8 × 3, float64 | 665.3 | 193.8 | 3.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 653.7 | 190.1 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,119.0 | 3,806.0 | 3.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.0 | 188.5 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 899.8 | 260.7 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 896.4 | 259.7 | 3.45× faster |
| Output reuse: positive | 512 × 3, float64 | 1,027.6 | 297.7 | 3.45× faster |
| Array method: max | 3 elements | 562.7 | 163.0 | 3.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,787.0 | 8,030.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,341.5 | 3,566.5 | 3.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,098.0 | 6,081.5 | 3.47× faster |
| take | 3 elements | 857.0 | 246.9 | 3.47× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,753.0 | 5,683.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,115.5 | 3,195.5 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,905.5 | 547.1 | 3.48× faster |
| Array method: any | 3 elements | 1,138.2 | 326.7 | 3.48× faster |
| ix  | 1,024 elements | 1,879.6 | 539.0 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,442.0 | 3,277.5 | 3.49× faster |
| rollaxis | 16 × 64 | 620.1 | 177.5 | 3.49× faster |
| rollaxis | 1 × 3 | 620.6 | 177.1 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,988.0 | 5,702.0 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,425.5 | 1,831.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,376.5 | 3,811.0 | 3.51× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,065.0 | 6,277.5 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,659.0 | 6,160.5 | 3.52× faster |
| eye | 32 × 32 | 1,464.2 | 415.8 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,551.5 | 3,280.0 | 3.52× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 730.0 | 207.2 | 3.52× faster |
| nanmin | 1,024 elements, finite/NaN | 2,817.8 | 799.5 | 3.52× faster |
| isposinf | 1,024 elements | 2,280.1 | 646.2 | 3.53× faster |
| trace | 1 × 3 | 1,026.8 | 291.0 | 3.53× faster |
| ravel multi index | 3 elements | 910.9 | 258.0 | 3.53× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,228.4 | 912.7 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,531.5 | 3,539.5 | 3.54× faster |
| nanmax | 1,024 elements, finite/NaN | 2,937.3 | 829.3 | 3.54× faster |
| sin out | 512 elements | 4,042.0 | 1,140.3 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,445.5 | 407.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,419.0 | 1,803.5 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,743.0 | 1,051.5 | 3.56× faster |
| integer operator.matmul | 1,024 elements, int64 | 2,244.6 | 630.4 | 3.56× faster |
| linspace: retstep=True | 512 samples | 5,193.4 | 1,453.3 | 3.57× faster |
| intp | scalar 3 | 291.0 | 81.4 | 3.57× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,447.5 | 684.2 | 3.58× faster |
| intp | scalar 1,024 | 291.2 | 81.4 | 3.58× faster |
| Output reuse: cos | 512 × 3, float64 | 10,704.2 | 2,984.2 | 3.59× faster |
| int64 | scalar 1,024 | 290.7 | 81.0 | 3.59× faster |
| sin | 1,024 elements | 6,815.3 | 1,896.3 | 3.59× faster |
| cos | 1,024 elements | 7,583.9 | 2,110.1 | 3.59× faster |
| hstack | 1,024 elements | 1,980.0 | 550.1 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,346.0 | 3,152.0 | 3.60× faster |
| rad2deg | 1,024 elements | 1,749.6 | 486.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,371.0 | 3,433.5 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,645.5 | 3,507.0 | 3.61× faster |
| in-place left shift | 1,024 elements | 1,318.0 | 365.5 | 3.61× faster |
| int64 | scalar 3 | 291.4 | 80.8 | 3.61× faster |
| ix  | 3 elements | 1,888.8 | 523.2 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,775.5 | 1,876.5 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,907.5 | 3,297.0 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,075.0 | 573.0 | 3.62× faster |
| where(condition): 2d | 512 × 2 | 5,470.1 | 1,510.1 | 3.62× faster |
| degrees | 1,024 elements | 1,759.4 | 485.6 | 3.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,743.4 | 1,030.6 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,675.5 | 1,287.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,492.5 | 3,423.0 | 3.65× faster |
| in-place bitwise xor | 1,024 elements | 1,294.5 | 353.5 | 3.66× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,633.9 | 718.3 | 3.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,004.8 | 545.9 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,377.9 | 918.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,422.0 | 3,918.5 | 3.68× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,716.0 | 5,882.5 | 3.69× faster |
| stack | 3 elements | 1,845.3 | 499.5 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,608.0 | 433.9 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 4,736.7 | 1,277.5 | 3.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 2,369.5 | 639.0 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,725.6 | 1,003.9 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,431.0 | 3,866.5 | 3.73× faster |
| Output reuse: sin | 512 × 3, float64 | 10,340.5 | 2,762.6 | 3.74× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,595.5 | 426.0 | 3.75× faster |
| cross | 1,024 × 3 | 24,166.5 | 6,443.6 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,859.5 | 3,161.0 | 3.75× faster |
| in-place power | 3 elements | 526.0 | 140.0 | 3.76× faster |
| Arguments: searchsorted right | 8 elements | 921.8 | 245.3 | 3.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,504.5 | 665.5 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,287.5 | 3,788.0 | 3.77× faster |
| Array protocol: iter | 3 int64 elements | 572.4 | 151.5 | 3.78× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,565.5 | 1,737.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,074.0 | 3,193.5 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,335.0 | 3,789.5 | 3.78× faster |
| amin | 1,024 elements | 1,495.3 | 394.9 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,681.5 | 1,235.5 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,546.5 | 3,574.0 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,451.0 | 3,544.5 | 3.79× faster |
| integer operator.negative | 1,024 elements, int64 | 1,372.6 | 360.5 | 3.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,445.5 | 641.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,767.0 | 1,245.0 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,986.0 | 1,041.0 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,082.5 | 1,066.0 | 3.83× faster |
| argwhere | 1,024 elements | 5,238.8 | 1,367.6 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,613.0 | 1,202.5 | 3.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,663.3 | 433.3 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,062.0 | 1,057.5 | 3.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,475.4 | 3,502.4 | 3.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 3,719.5 | 966.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,974.5 | 1,028.5 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,681.7 | 2,502.9 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,547.0 | 3,482.5 | 3.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,803.5 | 977.4 | 3.89× faster |
| Output reuse: tan | 512 × 3, float64 | 11,168.9 | 2,864.6 | 3.90× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,480.5 | 633.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,380.5 | 3,414.0 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,081.5 | 1,295.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,509.0 | 2,929.0 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,236.0 | 314.5 | 3.93× faster |
| outer | 1,024 elements | 12,247.2 | 3,115.5 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 2,431.3 | 618.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.5 | 634.5 | 3.94× faster |
| expand dims | 3 elements | 1,289.2 | 326.6 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 869.0 | 220.0 | 3.95× faster |
| expand dims | 1,024 elements | 1,290.7 | 326.6 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,690.0 | 1,439.5 | 3.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,904.7 | 2,505.4 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,119.5 | 1,293.5 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,296.5 | 327.5 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,837.5 | 1,472.0 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,209.0 | 1,313.5 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 867.3 | 218.5 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 877.7 | 219.8 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,316.5 | 579.5 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 889.7 | 222.5 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,580.5 | 645.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,462.5 | 615.5 | 4.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,874.5 | 467.5 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 887.2 | 221.1 | 4.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,387.5 | 592.5 | 4.03× faster |
| identity | 2 × 2 | 1,417.9 | 351.7 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,335.0 | 2,810.0 | 4.03× faster |
| Output reuse: sum | 512 × 3, float64 | 8,984.6 | 2,226.4 | 4.04× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,256.5 | 559.0 | 4.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 899.3 | 222.4 | 4.04× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,464.0 | 609.0 | 4.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,286.5 | 565.0 | 4.05× faster |
| broadcast shapes | 3 elements | 1,113.9 | 275.1 | 4.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,745.0 | 1,418.0 | 4.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,284.5 | 563.0 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,155.0 | 530.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,306.0 | 566.0 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,126.9 | 276.5 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,401.0 | 589.0 | 4.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,380.0 | 583.5 | 4.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,430.0 | 595.5 | 4.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,678.5 | 1,390.5 | 4.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,512.0 | 615.0 | 4.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,408.0 | 587.0 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 892.1 | 217.3 | 4.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,303.5 | 561.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,482.5 | 604.5 | 4.11× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,165.3 | 283.5 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 897.2 | 218.2 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,187.3 | 288.6 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,164.8 | 282.0 | 4.13× faster |
| full like | 3 elements | 869.2 | 210.4 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,180.5 | 527.5 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,523.5 | 610.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,488.5 | 600.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,439.5 | 588.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,307.0 | 556.0 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,553.0 | 614.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,439.5 | 586.5 | 4.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 929.0 | 223.3 | 4.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,768.3 | 2,106.1 | 4.16× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,273.9 | 546.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,404.5 | 577.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,518.5 | 604.0 | 4.17× faster |
| tan | 1,024 elements | 8,199.6 | 1,966.2 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 924.7 | 221.7 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,451.0 | 587.5 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 893.3 | 213.7 | 4.18× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,297.0 | 549.5 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,202.0 | 1,243.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,495.5 | 596.5 | 4.18× faster |
| identity | 32 × 32 | 1,849.1 | 441.9 | 4.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 577.0 | 4.19× faster |
| amax | 1,024 elements | 1,473.8 | 351.8 | 4.19× faster |
| deg2rad | 1,024 elements | 1,764.7 | 420.9 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,403.0 | 572.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,355.5 | 561.0 | 4.20× faster |
| positive | 1,024 elements | 810.4 | 192.6 | 4.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 932.5 | 221.1 | 4.22× faster |
| radians | 1,024 elements | 1,780.8 | 421.7 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 943.7 | 223.0 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,300.0 | 1,487.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,379.0 | 561.5 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 927.4 | 218.7 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,386.0 | 562.5 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,371.5 | 559.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 930.6 | 218.7 | 4.26× faster |
| repeat | 3 elements | 834.9 | 196.2 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,394.0 | 562.5 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,308.5 | 541.0 | 4.27× faster |
| ones | 1,024 elements | 1,092.8 | 255.7 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,359.0 | 551.0 | 4.28× faster |
| operator.xor | 3 elements | 675.6 | 157.7 | 4.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,349.3 | 1,714.6 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,564.5 | 597.5 | 4.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,873.0 | 436.0 | 4.30× faster |
| meshgrid | two 32-element vectors | 11,436.2 | 2,661.1 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,417.0 | 1,492.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,766.5 | 642.5 | 4.31× faster |
| full | 3 elements | 716.8 | 165.8 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,366.0 | 547.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 544.0 | 4.33× faster |
| Array method: any | 1,024 elements | 1,416.5 | 327.2 | 4.33× faster |
| clip | 1,024 elements | 2,434.6 | 562.3 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,580.0 | 594.0 | 4.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,489.0 | 573.0 | 4.34× faster |
| fabs | 1,024 elements | 1,806.2 | 415.7 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,389.0 | 548.5 | 4.36× faster |
| broadcast to | 3 elements | 2,043.0 | 469.0 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,339.5 | 307.0 | 4.36× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,905.2 | 435.9 | 4.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,405.0 | 550.0 | 4.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,272.2 | 5,999.6 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,628.0 | 1,055.0 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,274.5 | 518.0 | 4.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,664.4 | 1,969.8 | 4.40× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 945.9 | 215.0 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,605.5 | 590.5 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,398.5 | 542.5 | 4.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,599.5 | 586.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,168.0 | 488.5 | 4.44× faster |
| broadcast to | 1,024 elements | 2,072.2 | 466.6 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,514.5 | 566.0 | 4.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,691.0 | 605.5 | 4.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,762.2 | 396.2 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,295.5 | 515.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,438.0 | 546.5 | 4.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,642.0 | 1,039.5 | 4.47× faster |
| unique: return index | 512 elements | 14,373.8 | 3,218.2 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,776.0 | 620.0 | 4.48× faster |
| matmul | 3 elements | 749.3 | 167.1 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,251.4 | 1,170.8 | 4.49× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,942.5 | 6,449.5 | 4.49× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,126.4 | 696.4 | 4.49× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,855.5 | 6,426.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,262.0 | 281.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,821.0 | 1,296.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,725.5 | 605.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,400.5 | 532.5 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 553.5 | 4.52× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,154.5 | 477.0 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,444.5 | 540.5 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,203.0 | 487.0 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,609.0 | 576.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,839.5 | 1,290.0 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,241.0 | 494.5 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,785.0 | 1,497.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,513.5 | 554.5 | 4.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,904.6 | 640.7 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,422.5 | 534.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,518.5 | 555.0 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,648.5 | 583.5 | 4.54× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,378.5 | 524.0 | 4.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,280.0 | 500.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,396.5 | 525.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,269.5 | 497.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,615.0 | 572.0 | 4.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,448.4 | 753.7 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,814.0 | 614.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,680.5 | 585.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,452.5 | 535.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,357.5 | 512.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,541.5 | 551.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,306.5 | 500.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,592.5 | 561.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,427.0 | 525.5 | 4.62× faster |
| linalg.det | 32 × 32 | 9,846.3 | 2,125.3 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,538.5 | 547.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,961.0 | 1,281.0 | 4.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,986.3 | 641.5 | 4.66× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,276.0 | 1,131.4 | 4.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,544.5 | 545.0 | 4.67× faster |
| determinant | 32 × 32 | 9,797.2 | 2,096.2 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,337.5 | 500.0 | 4.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,579.4 | 765.5 | 4.68× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,307.5 | 279.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,520.0 | 538.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 950.5 | 203.0 | 4.68× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,498.5 | 533.0 | 4.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,884.5 | 615.0 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,146.5 | 244.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,549.5 | 542.5 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,138.0 | 242.0 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,488.5 | 529.0 | 4.70× faster |
| vecdot | 3 elements | 728.4 | 154.8 | 4.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 928.5 | 197.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,454.5 | 520.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,335.0 | 495.0 | 4.72× faster |
| ones like | 1,024 elements | 1,392.1 | 295.1 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,338.5 | 495.5 | 4.72× faster |
| where | 3 elements | 791.5 | 167.7 | 4.72× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,418.5 | 512.0 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,566.0 | 543.0 | 4.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,011.5 | 213.5 | 4.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,302.5 | 485.5 | 4.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,203.3 | 2,151.1 | 4.74× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,456.5 | 1,992.8 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,346.0 | 494.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,676.0 | 1,194.5 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,470.5 | 519.5 | 4.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,473.2 | 729.4 | 4.76× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 934.5 | 195.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,674.0 | 559.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,109.0 | 1,067.5 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,893.5 | 604.5 | 4.79× faster |
| Output reuse: std | 512 × 3, float64 | 29,996.7 | 6,264.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,134.5 | 1,281.0 | 4.79× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,950.0 | 5,210.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,176.0 | 245.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,795.5 | 1,208.5 | 4.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,608.6 | 543.4 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,414.0 | 502.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,702.0 | 1,185.0 | 4.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,968.6 | 823.4 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,230.0 | 462.5 | 4.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,613.1 | 541.9 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,626.0 | 544.5 | 4.82× faster |
| Output reuse: var | 512 × 3, float64 | 29,095.5 | 6,005.7 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,760.5 | 1,187.0 | 4.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,082.0 | 1,045.5 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,163.0 | 239.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,816.5 | 1,194.5 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,185.5 | 243.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,367.0 | 485.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,448.5 | 501.0 | 4.89× faster |
| interp.unordered | 1,024 elements | 61,622.7 | 12,606.8 | 4.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.4 | 202.6 | 4.89× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,467.5 | 504.5 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 727.1 | 148.2 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,180.5 | 240.5 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 716.6 | 145.9 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,331.0 | 473.5 | 4.92× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 981.0 | 199.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,165.5 | 235.5 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 737.5 | 149.0 | 4.95× faster |
| Array method: mean | 1,024 elements | 2,209.4 | 445.3 | 4.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 990.5 | 199.5 | 4.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,056.6 | 6,050.0 | 4.97× faster |
| 2D vector addition | existing row, tuple as left operand | 734.0 | 147.7 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,586.5 | 520.0 | 4.97× faster |
| 2D vector addition | existing row, tuple as right operand | 726.9 | 146.1 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,483.0 | 499.0 | 4.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 720.9 | 144.8 | 4.98× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,625.5 | 526.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,577.5 | 516.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,693.5 | 539.0 | 5.00× faster |
| Arguments: std correction | 512 × 3, float64 | 29,984.9 | 5,998.6 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.0 | 528.5 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,254.0 | 250.5 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,245.0 | 248.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.0 | 1,159.0 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,182.4 | 5,817.7 | 5.02× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,247.7 | 6,026.5 | 5.02× faster |
| Arguments: var correction | 512 × 3, float64 | 29,058.6 | 5,788.9 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 718.6 | 142.8 | 5.03× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 712.2 | 141.4 | 5.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,654.5 | 526.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,183.5 | 234.5 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,686.5 | 531.0 | 5.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 743.4 | 146.8 | 5.06× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,097.5 | 5,745.9 | 5.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,586.9 | 708.2 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,586.5 | 510.5 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,546.5 | 501.5 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,567.0 | 505.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,585.0 | 1,099.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,385.5 | 1,060.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,643.0 | 519.5 | 5.09× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 751.8 | 147.7 | 5.09× faster |
| 3D vector addition | existing row, tuple as right operand | 752.5 | 147.3 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,212.0 | 237.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,658.5 | 518.0 | 5.13× faster |
| 3D vector addition | existing row, tuple as left operand | 764.8 | 148.8 | 5.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 767.5 | 149.1 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,947.0 | 1,155.0 | 5.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,494.5 | 484.0 | 5.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 769.1 | 149.1 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,690.0 | 521.0 | 5.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 754.6 | 146.1 | 5.16× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,338.5 | 4,709.5 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,697.5 | 521.5 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,917.0 | 1,142.0 | 5.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,571.5 | 495.5 | 5.19× faster |
| Output reuse: mean | 512 × 3, float64 | 11,646.7 | 2,242.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,330.0 | 1,023.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,667.0 | 1,086.0 | 5.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 774.2 | 148.3 | 5.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,497.5 | 478.0 | 5.22× faster |
| outer | 3 elements | 1,817.0 | 347.3 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,743.5 | 1,095.5 | 5.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,364.5 | 450.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,531.0 | 481.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,988.0 | 947.0 | 5.27× faster |
| integer operator.matmul | 3 elements, int64 | 761.9 | 144.6 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,670.5 | 506.5 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,606.0 | 492.5 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,773.5 | 1,091.0 | 5.29× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,381.6 | 260.7 | 5.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,584.0 | 486.0 | 5.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,287.0 | 7,759.0 | 5.32× faster |
| zeros like: dtype=bool | 8 elements | 1,062.9 | 199.7 | 5.32× faster |
| arctan2 | 1,024 elements | 16,691.5 | 3,126.8 | 5.34× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,441.6 | 456.9 | 5.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,738.6 | 511.4 | 5.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,507.0 | 468.0 | 5.36× faster |
| linspace | 1,024 elements | 5,352.4 | 999.1 | 5.36× faster |
| searchsorted | 3 elements | 885.1 | 165.1 | 5.36× faster |
| meshgrid | two 3-element vectors | 10,286.8 | 1,918.1 | 5.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,911.0 | 541.5 | 5.38× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,490.1 | 1,571.7 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,596.5 | 480.5 | 5.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,413.5 | 1,186.0 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 484.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,222.0 | 961.5 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 1,103.4 | 202.4 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,280.0 | 968.5 | 5.45× faster |
| Array method: all | 3 elements | 980.2 | 178.9 | 5.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,393.5 | 436.0 | 5.49× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,577.5 | 465.5 | 5.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,143.1 | 745.3 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,582.0 | 461.5 | 5.59× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,532.0 | 451.0 | 5.61× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,841.0 | 7,232.0 | 5.65× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,572.5 | 454.5 | 5.66× faster |
| around | 3 elements | 979.2 | 173.0 | 5.66× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,326.2 | 12,068.6 | 5.66× faster |
| zeros like: dtype=int | 8 elements | 1,066.7 | 186.9 | 5.71× faster |
| zeros like: dtype=float | 8 elements | 1,064.5 | 186.5 | 5.71× faster |
| zeros like: dtype=int | 512 elements | 1,265.9 | 220.2 | 5.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,963.5 | 1,035.2 | 5.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,769.0 | 651.0 | 5.79× faster |
| Arguments: interp period | 8 elements | 9,502.5 | 1,637.3 | 5.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,087.4 | 3,632.6 | 5.81× faster |
| argsort | 3 elements, non-monotonic | 1,170.6 | 201.0 | 5.82× faster |
| argmin | 3 elements | 911.3 | 156.2 | 5.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,298.2 | 906.3 | 5.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 70,773.5 | 12,084.4 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,129.5 | 873.5 | 5.87× faster |
| sinh | 1,024 elements | 14,993.0 | 2,550.1 | 5.88× faster |
| Array method: sum | 3 elements | 614.5 | 104.4 | 5.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,869.8 | 3,879.7 | 5.89× faster |
| hstack | 3 elements | 1,220.1 | 206.5 | 5.91× faster |
| zeros like: dtype=float | 512 elements | 1,279.3 | 216.5 | 5.91× faster |
| argmax | 3 elements | 914.6 | 154.1 | 5.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,047.5 | 512.5 | 5.95× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,992.4 | 502.7 | 5.95× faster |
| inner | 3 elements | 731.2 | 122.7 | 5.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,837.0 | 641.0 | 5.99× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,939.9 | 10,314.0 | 6.01× faster |
| operator.matmul | 3 elements | 785.6 | 130.3 | 6.03× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 73.7 | 6.04× faster |
| Array method: mean | 3 elements | 1,794.8 | 297.1 | 6.04× faster |
| sum | 1,024 elements | 1,550.2 | 256.6 | 6.04× faster |
| in-place bitwise xor | 3 elements | 985.5 | 162.0 | 6.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,938.5 | 646.0 | 6.10× faster |
| interp.periodic | 3 elements | 9,079.0 | 1,488.5 | 6.10× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,976.3 | 10,240.0 | 6.15× faster |
| Array protocol: repr | 1,024 int64 elements | 29,506.1 | 4,748.7 | 6.21× faster |
| std | 1,024 elements | 11,043.3 | 1,767.5 | 6.25× faster |
| isclose | 1,024 elements | 17,636.6 | 2,814.8 | 6.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,118.8 | 2,086.9 | 6.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,755.6 | 279.2 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,327.5 | 368.7 | 6.31× faster |
| tile | 1,024 elements | 2,708.6 | 428.4 | 6.32× faster |
| in-place right shift | 3 elements | 1,030.5 | 161.0 | 6.40× faster |
| in-place bitwise and | 3 elements | 1,021.0 | 159.0 | 6.42× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,557.9 | 1,000.9 | 6.55× faster |
| ones like | 3 elements | 1,064.5 | 161.7 | 6.58× faster |
| ptp | 3 elements | 2,030.6 | 308.1 | 6.59× faster |
| random.uniform | 3 elements | 1,649.0 | 250.2 | 6.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,437.1 | 671.7 | 6.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,724.8 | 409.9 | 6.65× faster |
| in-place left shift | 3 elements | 975.0 | 144.0 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,368.5 | 347.5 | 6.82× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,726.9 | 252.2 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 8,593.5 | 1,238.0 | 6.94× faster |
| round | 3 elements | 922.6 | 132.6 | 6.96× faster |
| in-place bitwise or | 3 elements | 988.5 | 142.0 | 6.96× faster |
| nansum | 1,024 elements, finite/NaN | 7,054.0 | 1,012.8 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,419.0 | 347.0 | 6.97× faster |
| zeros like | 1,024 elements | 1,252.3 | 179.5 | 6.98× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,743.3 | 5,254.5 | 6.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,038.0 | 1,721.0 | 6.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,280.0 | 323.0 | 7.06× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,737.0 | 243.9 | 7.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,261.9 | 176.5 | 7.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,379.0 | 332.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,525.0 | 352.0 | 7.17× faster |
| linspace: dtype=int64 | 8 samples | 5,524.8 | 768.5 | 7.19× faster |
| indices | 2 × 2 | 2,220.1 | 308.3 | 7.20× faster |
| ravel multi index | 1,024 elements | 6,036.8 | 836.9 | 7.21× faster |
| isneginf | 3 elements | 1,217.5 | 167.7 | 7.26× faster |
| cumsum | 3 elements | 1,307.7 | 179.5 | 7.29× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,636.2 | 635.6 | 7.29× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,670.0 | 639.8 | 7.30× faster |
| Output reuse: sum | 8 × 3, float64 | 1,942.6 | 265.8 | 7.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,508.0 | 343.0 | 7.31× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,137.0 | 3,696.5 | 7.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,496.3 | 202.5 | 7.39× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,497.1 | 605.0 | 7.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,492.5 | 334.0 | 7.46× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,860.5 | 248.2 | 7.50× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,522.5 | 3,928.0 | 7.52× faster |
| ones | 3 elements | 804.7 | 106.4 | 7.56× faster |
| mean | 1,024 elements | 2,451.3 | 324.0 | 7.57× faster |
| diagflat | 32 elements | 4,320.8 | 570.7 | 7.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,237.5 | 427.5 | 7.57× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,020.6 | 4,220.6 | 7.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,644.7 | 216.7 | 7.59× faster |
| Output reuse: prod | 8 × 3, float64 | 1,853.0 | 243.4 | 7.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,994.0 | 650.9 | 7.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,577.5 | 333.5 | 7.73× faster |
| Arguments: unique options | 512 elements | 31,870.5 | 4,116.0 | 7.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,684.5 | 2,018.5 | 7.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,939.1 | 2,552.6 | 7.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,287.0 | 292.5 | 7.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,452.5 | 313.0 | 7.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,476.5 | 314.5 | 7.87× faster |
| unique: return index | 8 elements | 4,607.5 | 583.0 | 7.90× faster |
| dot | 3 elements | 562.4 | 71.0 | 7.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,301.5 | 1,931.5 | 7.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,299.0 | 1,929.5 | 7.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,000.5 | 1,874.5 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,281.5 | 283.5 | 8.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,075.5 | 1,873.0 | 8.05× faster |
| Output reuse: amax | 8 × 3, float64 | 2,131.6 | 262.8 | 8.11× faster |
| any | 3 elements | 1,732.4 | 213.0 | 8.13× faster |
| Output reuse: amin | 8 × 3, float64 | 2,163.8 | 265.6 | 8.15× faster |
| Output reuse: all | 8 × 3, float64 | 1,991.7 | 243.1 | 8.19× faster |
| 2D vector dot product | pre-existing rows | 563.1 | 68.7 | 8.20× faster |
| 3D vector dot product | pre-existing rows | 560.9 | 68.3 | 8.21× faster |
| zeros like | 3 elements | 961.6 | 116.7 | 8.24× faster |
| prod | 3 elements | 1,294.2 | 155.0 | 8.35× faster |
| Output reuse: amin | 512 × 3, float64 | 18,959.8 | 2,261.7 | 8.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,526.0 | 299.5 | 8.43× faster |
| Output reuse: amax | 512 × 3, float64 | 18,920.3 | 2,231.8 | 8.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,642.5 | 311.5 | 8.48× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,476.2 | 173.4 | 8.51× faster |
| diagflat | 3 elements | 3,728.2 | 437.6 | 8.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,096.5 | 592.0 | 8.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,353.5 | 1,776.0 | 8.64× faster |
| Output reuse: any | 8 × 3, float64 | 2,024.2 | 231.8 | 8.73× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,004.9 | 565.3 | 8.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,546.2 | 174.2 | 8.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,121.2 | 572.8 | 8.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,610.1 | 177.6 | 9.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,182.6 | 2,223.4 | 9.08× faster |
| linspace: dtype=float64 | 8 samples | 4,766.1 | 524.5 | 9.09× faster |
| 2D vector squared length | pre-existing rows | 603.4 | 65.3 | 9.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,253.7 | 2,293.1 | 9.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,457.1 | 2,205.5 | 9.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,599.0 | 278.0 | 9.35× faster |
| isposinf | 3 elements | 1,584.1 | 168.8 | 9.38× faster |
| determinant | 3 × 3 | 2,512.8 | 267.6 | 9.39× faster |
| 3D vector squared length | pre-existing rows | 607.4 | 64.4 | 9.43× faster |
| linspace: dtype=bool | 8 samples | 5,270.8 | 557.3 | 9.46× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,152.3 | 964.5 | 9.49× faster |
| linalg.det | 3 × 3 | 2,536.4 | 266.6 | 9.51× faster |
| squared length | 3 elements | 617.5 | 64.0 | 9.65× faster |
| Output reuse: prod | 512 × 3, float64 | 8,685.7 | 898.6 | 9.67× faster |
| any | 1,024 elements | 2,065.8 | 212.9 | 9.70× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,954.3 | 199.2 | 9.81× faster |
| cumprod | 3 elements | 1,331.0 | 134.9 | 9.87× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,806.0 | 180.5 | 10.01× faster |
| linspace: endpoint=False | 8 samples | 4,025.6 | 399.6 | 10.07× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,873.6 | 1,942.9 | 10.23× faster |
| allclose | 1,024 elements | 19,340.8 | 1,864.6 | 10.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,899.8 | 270.4 | 10.72× faster |
| linspace: retstep=True | 8 samples | 4,464.6 | 416.3 | 10.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,890.3 | 267.3 | 10.81× faster |
| amax | 3 elements | 1,262.7 | 114.1 | 11.07× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,151.3 | 194.3 | 11.07× faster |
| amin | 3 elements | 1,266.4 | 113.5 | 11.16× faster |
| sum | 3 elements | 1,289.3 | 115.0 | 11.21× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,873.9 | 343.4 | 11.28× faster |
| unravel index | 1,024 elements | 15,377.9 | 1,359.2 | 11.31× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,901.8 | 341.8 | 11.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,977.1 | 257.5 | 11.56× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,645.5 | 5,299.8 | 11.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,520.1 | 5,288.1 | 11.63× faster |
| tile | 3 elements | 2,248.7 | 192.4 | 11.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,596.0 | 5,258.2 | 11.71× faster |
| mean | 3 elements | 2,153.2 | 182.9 | 11.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,206.9 | 5,336.9 | 12.03× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,161.2 | 5,244.3 | 12.23× faster |
| nansum | 3 elements, finite/NaN | 3,598.7 | 293.4 | 12.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,020.4 | 5,368.6 | 12.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 66,223.0 | 5,349.6 | 12.38× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,666.0 | 4,967.2 | 12.41× faster |
| roll | 1,024 elements | 6,109.0 | 490.8 | 12.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,003.8 | 4,977.3 | 12.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,690.5 | 1,320.8 | 12.64× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,093.1 | 5,055.5 | 12.68× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,170.7 | 5,041.9 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,021.0 | 1,021.0 | 12.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,800.5 | 978.5 | 13.08× faster |
| distance | 3 elements | 1,574.1 | 119.5 | 13.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,765.0 | 968.5 | 13.18× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 274,011.8 | 20,759.2 | 13.20× faster |
| clip | 3 elements | 3,027.9 | 229.2 | 13.21× faster |
| 3D vector length (norm) | pre-existing rows | 1,057.2 | 80.0 | 13.21× faster |
| linalg.norm | 3 elements | 1,063.8 | 80.3 | 13.25× faster |
| 3D vector distance | pre-existing rows | 1,563.0 | 117.8 | 13.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,247.0 | 987.5 | 13.41× faster |
| 2D vector distance | pre-existing rows | 1,555.9 | 115.9 | 13.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,969.4 | 221.0 | 13.44× faster |
| 2D vector length (norm) | pre-existing rows | 1,062.6 | 78.8 | 13.48× faster |
| unique: axis=0, return counts | 512 × 2 | 195,797.0 | 14,518.5 | 13.49× faster |
| Output reuse: any | 512 × 3, float64 | 7,628.6 | 563.9 | 13.53× faster |
| 3D vector squared distance | pre-existing rows | 1,036.4 | 76.4 | 13.57× faster |
| all | 3 elements | 1,717.0 | 126.5 | 13.57× faster |
| argwhere | 3 elements | 1,957.2 | 143.1 | 13.68× faster |
| 2D vector squared distance | pre-existing rows | 1,031.7 | 73.7 | 14.00× faster |
| squared distance | 3 elements | 1,051.3 | 74.9 | 14.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,972.5 | 992.0 | 14.09× faster |
| unique: axis=0, return index | 512 × 2 | 204,736.1 | 14,459.3 | 14.16× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,158.0 | 5,223.4 | 14.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,113.5 | 992.5 | 14.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,123.0 | 351.5 | 14.57× faster |
| random.randint | 3 elements | 4,113.9 | 282.0 | 14.59× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,365.2 | 4,000.4 | 14.59× faster |
| normalize | 3 elements | 1,782.7 | 120.6 | 14.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,081.5 | 933.5 | 15.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,064.5 | 931.5 | 15.10× faster |
| roll | 3 elements | 5,536.6 | 364.0 | 15.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,397.2 | 14,904.2 | 15.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,557.1 | 166.4 | 15.37× faster |
| 3D vector normalization | pre-existing rows | 1,848.0 | 119.4 | 15.48× faster |
| Output reuse: mean | 8 × 3, float64 | 4,189.0 | 267.4 | 15.67× faster |
| 2D vector normalization | pre-existing rows | 1,894.1 | 117.9 | 16.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,315.5 | 756.0 | 16.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,042.0 | 302.5 | 16.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,250.5 | 733.5 | 16.70× faster |
| linspace | 3 elements | 4,252.7 | 252.8 | 16.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,301.5 | 718.0 | 17.13× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,223.0 | 185.8 | 17.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,342.0 | 702.5 | 17.57× faster |
| Output reuse: var | 8 × 3, float64 | 10,163.1 | 576.8 | 17.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,402.5 | 748.0 | 17.92× faster |
| Arguments: unique equal nan | 8 elements | 8,999.2 | 499.7 | 18.01× faster |
| nanmax | 3 elements, finite/NaN | 2,489.6 | 137.9 | 18.05× faster |
| nanmin | 3 elements, finite/NaN | 2,521.1 | 139.0 | 18.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,872.2 | 819.4 | 18.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,520.0 | 742.5 | 18.21× faster |
| unique: return counts | 8 elements | 9,068.0 | 494.0 | 18.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,922.7 | 265.6 | 18.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,247.0 | 709.0 | 18.68× faster |
| Output reuse: std | 8 × 3, float64 | 10,754.0 | 574.6 | 18.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,460.0 | 696.0 | 19.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,565.4 | 2,777.9 | 21.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,929.4 | 2,735.8 | 21.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,443.0 | 531.0 | 21.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,111.5 | 514.5 | 21.60× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,941.5 | 504.5 | 21.69× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,169.9 | 2,681.3 | 22.07× faster |
| Arguments: var correction | 8 × 3, float64 | 10,413.1 | 463.9 | 22.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,453.8 | 814.1 | 22.67× faster |
| Array protocol: contains | 3 int64 elements | 1,541.7 | 67.3 | 22.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,015.0 | 520.0 | 23.11× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,272.0 | 480.5 | 23.46× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,531.7 | 442.6 | 23.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,670.5 | 528.0 | 24.00× faster |
| Arguments: unique options | 8 elements | 19,046.5 | 783.2 | 24.32× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,942.5 | 526.0 | 24.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,999.0 | 459.0 | 26.14× faster |
| Arguments: std correction | 8 × 3, float64 | 10,948.2 | 417.2 | 26.24× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,265.0 | 542.0 | 26.32× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,986.6 | 416.4 | 26.38× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,767.5 | 521.5 | 26.40× faster |
| unique | 3 elements | 7,221.0 | 266.4 | 27.11× faster |
| isclose | 3 elements | 13,531.9 | 498.7 | 27.13× faster |
| std | 3 elements | 9,685.6 | 280.9 | 34.48× faster |
| allclose | 3 elements | 15,130.2 | 349.4 | 43.30× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,836.9 | 861.3 | 49.74× faster |
| unique: axis=0, return index | 8 × 2 | 32,762.0 | 645.4 | 50.76× faster |
| unique: axis=0, return counts | 8 × 2 | 39,137.0 | 666.1 | 58.76× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,424.7 | 870.3 | 59.09× faster |
| 3D vector cross product | pre-existing rows | 15,216.7 | 127.1 | 119.72× faster |
| cross | 3 elements | 15,225.5 | 124.3 | 122.49× faster |
| Array protocol: repr | 3 int64 elements | 19,033.8 | 101.7 | 187.16× faster |
| coplanar | 4 points | 21,122.9 | 69.0 | 306.13× faster |
| coplanar | 1,024 points | 1,137,590.8 | 1,691.7 | 672.45× faster |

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
