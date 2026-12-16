# nvarray full benchmark (x86_64, linux)

**2026-12-15 23:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1939/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.45× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.rand **NumPy wins** | 1,024 elements | 6,172.0 | 12,284.6 | 1.99× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,823.5 | 3,340.5 | 1.83× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,786.9 | 12,444.7 | 1.60× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 848.8 | 1,352.3 | 1.59× slower |
| right shift **NumPy wins** | 1,024 elements | 801.4 | 1,168.4 | 1.46× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 842.4 | 1,174.7 | 1.39× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 860.1 | 1,159.5 | 1.35× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,077.0 | 2,781.0 | 1.34× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,929.0 | 18,674.6 | 1.25× slower |
| vecdot **NumPy wins** | 1,024 elements | 763.8 | 932.7 | 1.22× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 767.4 | 932.1 | 1.21× slower |
| isfinite **NumPy wins** | 1,024 elements | 603.6 | 732.7 | 1.21× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,235.5 | 7,492.0 | 1.20× slower |
| logical and **NumPy wins** | 1,024 elements | 1,668.6 | 1,976.3 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,671.0 | 22,083.5 | 1.18× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,416.5 | 7,550.0 | 1.18× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,076.8 | 2,384.9 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,174.5 | 19,564.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,214.5 | 19,542.5 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,330.0 | 21,940.5 | 1.14× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 845.4 | 954.7 | 1.13× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,541.0 | 1,734.7 | 1.13× slower |
| left shift **NumPy wins** | 1,024 elements | 709.7 | 796.6 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,139.5 | 18,950.0 | 1.11× slower |
| unique **NumPy wins** | 1,024 elements | 10,309.5 | 11,392.9 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,162.5 | 18,919.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,388.0 | 28,961.5 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,053.2 | 69,095.2 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,204.5 | 28,696.5 | 1.10× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 608.7 | 665.5 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,714.5 | 21,512.0 | 1.09× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 877.6 | 956.3 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,943.0 | 21,620.0 | 1.08× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,756.2 | 14,901.5 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,118.5 | 29,248.0 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,133.0 | 68,882.7 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,110.5 | 19,299.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,059.0 | 19,184.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.3 | 88.1 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,150.9 | 12,846.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 87.6 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,504.0 | 28,921.5 | 1.05× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 527.2 | 552.8 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 86.4 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.2 | 86.1 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 520.2 | 542.1 | 1.04× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 637.6 | 664.3 | 1.04× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,745.5 | 18,469.5 | 1.04× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,490.0 | 1,546.6 | 1.04× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 636.9 | 657.7 | 1.03× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 658.8 | 674.7 | 1.02× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 659.1 | 673.1 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 683.5 | 694.7 | 1.02× slower |
| divmod **NumPy wins** | 1,024 elements | 10,203.4 | 10,353.3 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,354.5 | 68,933.9 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,421.5 | 18,545.0 | 1.01× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,535.2 | 2,550.0 | 1.01× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 663.8 | 664.5 | 1.00× slower |
| integer abs | 1,024 elements, int64 | 628.7 | 628.5 | 1.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,499.0 | 18,489.0 | 1.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,017.7 | 68,756.5 | 1.00× faster |
| logical not | 1,024 elements | 1,102.5 | 1,097.7 | 1.00× faster |
| integer greater | 1,024 elements, int64 | 668.2 | 665.2 | 1.00× faster |
| integer less equal | 1,024 elements, int64 | 671.2 | 665.7 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.5 | 47.1 | 1.01× faster |
| integer absolute | 1,024 elements, int64 | 634.5 | 628.2 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 673.4 | 665.4 | 1.01× faster |
| pow | 1,024 elements | 16,740.8 | 16,420.6 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,105.5 | 27,512.0 | 1.02× faster |
| power | 1,024 elements | 16,765.6 | 16,407.4 | 1.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 671.9 | 657.5 | 1.02× faster |
| Output reuse: arctan | 8 × 3, float64 | 535.7 | 524.2 | 1.02× faster |
| Output reuse: isnan | 512 × 3, float64 | 659.7 | 645.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,713.9 | 22,147.1 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,173.8 | 24,518.2 | 1.03× faster |
| Output reuse: arcsin | 8 × 3, float64 | 539.8 | 525.2 | 1.03× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,437.3 | 1,396.8 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 54.2 | 52.4 | 1.03× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.7 | 531.8 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,952.3 | 3,805.5 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,212.0 | 7,883.5 | 1.04× faster |
| integer operator.absolute | 1,024 elements, int64 | 650.6 | 622.8 | 1.04× faster |
| integer operator.less | 1,024 elements, int64 | 693.0 | 659.3 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,465.0 | 8,041.5 | 1.05× faster |
| rint | 1,024 elements | 687.4 | 651.3 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 216.6 | 204.8 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 700.8 | 659.9 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,472.0 | 66,172.4 | 1.06× faster |
| floor divide | 1,024 elements | 8,990.5 | 8,439.3 | 1.07× faster |
| Output reuse: log1p | 8 × 3, float64 | 579.5 | 543.5 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,671.7 | 59,592.8 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,833.1 | 12,817.6 | 1.08× faster |
| integer operator.remainder | 1,024 elements, int64 | 10,701.7 | 9,915.3 | 1.08× faster |
| pow | 3 elements | 419.6 | 387.9 | 1.08× faster |
| power | 3 elements | 420.2 | 388.2 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,719.5 | 20,039.0 | 1.08× faster |
| trunc | 1,024 elements | 635.6 | 584.9 | 1.09× faster |
| Output reuse: expm1 | 8 × 3, float64 | 570.8 | 522.8 | 1.09× faster |
| in-place mod | 1,024 elements | 9,067.0 | 8,298.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 284.9 | 260.4 | 1.09× faster |
| Array method: tolist | 3 elements | 125.2 | 114.3 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,731.3 | 2,484.9 | 1.10× faster |
| integer operator.greater | 1,024 elements, int64 | 723.9 | 658.1 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,634.3 | 15,992.3 | 1.10× faster |
| add | 1,024 elements | 767.6 | 693.3 | 1.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 730.3 | 659.6 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,492.4 | 7,649.5 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,509.0 | 7,649.3 | 1.11× faster |
| Array method: transpose | 3 elements | 236.0 | 212.1 | 1.11× faster |
| normalize | 1,024 elements | 2,717.9 | 2,437.1 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.3 | 127.8 | 1.12× faster |
| remainder | 1,024 elements | 8,095.1 | 7,210.8 | 1.12× faster |
| Output reuse: greater equal | 512 × 3, float64 | 862.1 | 767.4 | 1.12× faster |
| remainder | 3 elements | 399.8 | 355.6 | 1.12× faster |
| mod | 3 elements | 398.8 | 354.0 | 1.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 817.4 | 723.6 | 1.13× faster |
| Output reuse: signbit | 512 × 3, float64 | 625.0 | 553.1 | 1.13× faster |
| fmin.different | 1,024 elements | 689.2 | 609.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 237.3 | 209.7 | 1.13× faster |
| around.decimals | 1,024 elements | 3,519.3 | 3,108.2 | 1.13× faster |
| fmin | 1,024 elements | 745.7 | 658.5 | 1.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,955.5 | 3,489.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 139.9 | 123.3 | 1.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 868.3 | 765.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.8 | 122.1 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.8 | 121.2 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,726.5 | 3,275.5 | 1.14× faster |
| linalg.norm | 1,024 elements | 1,200.3 | 1,050.3 | 1.14× faster |
| round.decimals | 1,024 elements | 3,561.4 | 3,085.7 | 1.15× faster |
| isinf | 1,024 elements | 605.0 | 522.3 | 1.16× faster |
| square | 1,024 elements | 649.3 | 560.0 | 1.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 618.9 | 530.1 | 1.17× faster |
| mod | 1,024 elements | 8,429.7 | 7,198.0 | 1.17× faster |
| bitwise not | 1,024 elements | 591.7 | 505.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.2 | 151.1 | 1.17× faster |
| invert | 1,024 elements | 595.2 | 506.2 | 1.18× faster |
| fmax | 1,024 elements | 746.2 | 632.3 | 1.18× faster |
| integer operator.invert | 1,024 elements, int64 | 591.6 | 501.2 | 1.18× faster |
| bitwise invert | 1,024 elements | 596.8 | 504.9 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,372.0 | 1,157.0 | 1.19× faster |
| isnan | 1,024 elements | 580.7 | 489.3 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,752.5 | 3,154.5 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,603.8 | 1,346.5 | 1.19× faster |
| bincount | 1,024 elements | 1,343.1 | 1,122.7 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,077.1 | 8,380.2 | 1.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,161.2 | 1,795.9 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 943.5 | 783.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,767.0 | 3,122.0 | 1.21× faster |
| minimum | 1,024 elements | 697.7 | 577.6 | 1.21× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,197.7 | 1,816.1 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,202.8 | 8,412.9 | 1.21× faster |
| not equal | 1,024 elements | 549.8 | 451.7 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.0 | 87.9 | 1.22× faster |
| square | 3 elements | 370.3 | 303.1 | 1.22× faster |
| less | 1,024 elements | 557.1 | 455.5 | 1.22× faster |
| Array method: astype | 1,024 elements | 787.0 | 641.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,890.0 | 3,165.5 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 796.8 | 648.1 | 1.23× faster |
| Output reuse: degrees | 8 × 3, float64 | 419.5 | 341.0 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,581.5 | 3,705.5 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,947.5 | 3,191.0 | 1.24× faster |
| maximum | 1,024 elements | 710.5 | 574.0 | 1.24× faster |
| trunc | 3 elements | 389.1 | 314.3 | 1.24× faster |
| equal | 1,024 elements | 567.5 | 457.6 | 1.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,717.0 | 2,995.0 | 1.24× faster |
| logical xor | 1,024 elements | 1,623.8 | 1,307.2 | 1.24× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 939.0 | 755.5 | 1.24× faster |
| floor divide | 3 elements | 401.3 | 322.0 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,012.3 | 807.1 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,048.1 | 834.1 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 506.6 | 402.9 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,127.1 | 2,483.6 | 1.26× faster |
| signbit | 1,024 elements | 539.5 | 426.4 | 1.27× faster |
| interp | 1,024 elements | 8,773.4 | 6,934.0 | 1.27× faster |
| bitwise and | 1,024 elements | 691.5 | 541.4 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.5 | 2,972.0 | 1.28× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,372.0 | 2,631.5 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,582.8 | 9,815.9 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,293.5 | 6,455.0 | 1.28× faster |
| count nonzero | 1,024 elements | 784.1 | 610.0 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,227.8 | 45,286.9 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,589.5 | 50,970.0 | 1.29× faster |
| integer add | 1,024 elements, int64 | 683.3 | 530.9 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,345.6 | 1,044.6 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,906.0 | 3,011.5 | 1.30× faster |
| Arguments: asarray copy | 8 × 3, float64 | 157.2 | 121.2 | 1.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.6 | 269.5 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,465.0 | 6,519.0 | 1.30× faster |
| Output reuse: square | 8 × 3, float64 | 402.4 | 309.7 | 1.30× faster |
| Output reuse: sign | 512 × 3, float64 | 1,661.5 | 1,273.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,707.6 | 9,735.2 | 1.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,233.0 | 943.8 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,642.9 | 9,633.0 | 1.31× faster |
| greater equal | 1,024 elements | 592.6 | 450.4 | 1.32× faster |
| Array method: reshape | 1,024 elements | 208.5 | 157.8 | 1.32× faster |
| divide | 1,024 elements | 956.8 | 724.1 | 1.32× faster |
| multiply | 1,024 elements | 744.5 | 563.2 | 1.32× faster |
| less equal | 1,024 elements | 612.9 | 463.3 | 1.32× faster |
| greater | 1,024 elements | 599.3 | 452.3 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,900.5 | 15,705.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.8 | 117.4 | 1.34× faster |
| Output reuse: round | 512 × 3, float64 | 1,431.5 | 1,071.4 | 1.34× faster |
| true divide | 1,024 elements | 972.3 | 727.3 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,465.5 | 6,322.0 | 1.34× faster |
| Output reuse: rint | 512 × 3, float64 | 782.0 | 583.1 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,676.5 | 6,456.0 | 1.34× faster |
| subtract | 1,024 elements | 693.0 | 515.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,318.0 | 6,171.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.0 | 116.8 | 1.35× faster |
| integer divide | 1,024 elements, int64 | 2,436.0 | 1,798.6 | 1.35× faster |
| random.randint | 1,024 elements | 11,575.1 | 8,540.0 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,607.0 | 15,936.5 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,722.0 | 1,269.5 | 1.36× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 725.0 | 534.0 | 1.36× faster |
| integer true divide | 1,024 elements, int64 | 2,454.5 | 1,798.7 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,022.5 | 15,393.5 | 1.37× faster |
| Output reuse: sinh | 8 × 3, float64 | 718.1 | 525.8 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,861.5 | 15,254.0 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,780.0 | 3,494.5 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,843.5 | 6,457.5 | 1.37× faster |
| Output reuse: square | 512 × 3, float64 | 810.8 | 591.5 | 1.37× faster |
| integer operator.add | 1,024 elements, int64 | 717.3 | 522.6 | 1.37× faster |
| Array method: ravel | 1,024 elements | 151.2 | 110.1 | 1.37× faster |
| Output reuse: isfinite | 512 × 3, float64 | 706.9 | 513.5 | 1.38× faster |
| sqrt | 1,024 elements | 1,187.2 | 858.2 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,485.8 | 1,073.9 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 815.7 | 589.1 | 1.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 426.0 | 306.5 | 1.39× faster |
| squeeze | 1 × 3 | 282.1 | 202.9 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 824.7 | 589.4 | 1.40× faster |
| Output reuse: cos | 8 × 3, float64 | 539.6 | 385.4 | 1.40× faster |
| hypot | 1,024 elements | 9,123.1 | 6,509.1 | 1.40× faster |
| random.seed | seed value | 1,376.8 | 978.4 | 1.41× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.3 | 390.0 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,514.0 | 1,071.4 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 236.2 | 166.6 | 1.42× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,533.6 | 1,785.2 | 1.42× faster |
| frombuffer.writable | 3 elements | 235.8 | 166.1 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,124.5 | 2,900.0 | 1.42× faster |
| Output reuse: negative | 512 × 3, float64 | 782.8 | 550.1 | 1.42× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 525.8 | 368.9 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,319.8 | 5,826.1 | 1.43× faster |
| sign | 1,024 elements | 1,220.3 | 854.2 | 1.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,170.5 | 3,618.4 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,189.2 | 830.1 | 1.43× faster |
| Array method: ravel | 3 elements | 140.1 | 97.7 | 1.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,193.2 | 831.2 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,788.4 | 3,331.0 | 1.44× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 978.5 | 679.0 | 1.44× faster |
| Array method: prod | 1,024 elements | 1,721.4 | 1,192.3 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,652.0 | 2,521.5 | 1.45× faster |
| integer multiply | 1,024 elements, int64 | 777.8 | 536.1 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,979.5 | 2,736.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.0 | 90.7 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 563.1 | 386.7 | 1.46× faster |
| Output reuse: sin | 8 × 3, float64 | 557.8 | 382.9 | 1.46× faster |
| float64 | scalar 3 | 132.0 | 90.6 | 1.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,629.0 | 3,169.5 | 1.46× faster |
| operator.floordiv | 1,024 elements | 8,512.9 | 5,825.8 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,257.0 | 2,911.5 | 1.46× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 982.5 | 671.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,204.5 | 2,872.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,097.5 | 2,792.5 | 1.47× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,712.0 | 1,164.5 | 1.47× faster |
| ceil | 1,024 elements | 628.0 | 424.2 | 1.48× faster |
| iterable | 3 elements | 124.8 | 84.1 | 1.48× faster |
| iterable | 1,024 elements | 124.5 | 83.6 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,679.0 | 3,140.5 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,649.0 | 1,104.5 | 1.49× faster |
| floor | 1,024 elements | 634.8 | 425.1 | 1.49× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,781.5 | 2,531.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,193.0 | 11,500.5 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,330.0 | 2,892.0 | 1.50× faster |
| Array method: reshape | 3 elements | 208.1 | 138.6 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,837.0 | 2,555.0 | 1.50× faster |
| atleast 1d | 3 elements | 245.6 | 163.3 | 1.50× faster |
| atleast 1d | 1,024 elements | 246.1 | 163.6 | 1.50× faster |
| Output reuse: floor divide | 8 × 3, float64 | 879.3 | 583.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,763.0 | 3,157.5 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,134.0 | 13,986.5 | 1.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,296.4 | 856.2 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,333.5 | 2,855.0 | 1.52× faster |
| Arguments: take clip | 8 × 3, float64 | 995.9 | 656.1 | 1.52× faster |
| sqrt out | 512 elements | 804.1 | 528.5 | 1.52× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,038.0 | 681.5 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,063.6 | 697.4 | 1.53× faster |
| frombuffer | 1,024 elements | 251.4 | 164.5 | 1.53× faster |
| concatenate | 1,024 elements | 1,016.9 | 665.1 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,087.0 | 710.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,206.5 | 2,094.5 | 1.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,960.1 | 16,935.6 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,467.0 | 954.5 | 1.54× faster |
| frombuffer | 3 elements | 251.0 | 163.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,875.0 | 3,160.5 | 1.54× faster |
| fromiter | 1,024 elements | 19,711.1 | 12,775.3 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,347.0 | 873.0 | 1.54× faster |
| abs | 1,024 elements | 584.5 | 378.8 | 1.54× faster |
| Output reuse: invert | 512 × 3, int64 | 686.1 | 444.5 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,801.0 | 14,069.0 | 1.55× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,161.5 | 749.4 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,977.5 | 3,208.5 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,600.0 | 17,145.8 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,158.0 | 746.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,936.0 | 11,525.5 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 676.5 | 434.6 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.3 | 300.1 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,732.5 | 1,112.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,230.0 | 13,623.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,933.0 | 12,148.0 | 1.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 991.3 | 636.0 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 816.6 | 523.7 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,647.1 | 2,338.8 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,912.0 | 3,149.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,996.5 | 2,559.0 | 1.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,342.7 | 16,857.1 | 1.56× faster |
| Arguments: fromiter count | 512 Python integers | 10,314.4 | 6,595.6 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,078.5 | 10,916.5 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.2 | 299.5 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,187.2 | 2,033.7 | 1.57× faster |
| concatenate | 3 elements | 578.6 | 368.9 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,746.5 | 1,112.0 | 1.57× faster |
| in-place floor divide | 1,024 elements | 2,058.5 | 1,309.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,738.5 | 1,102.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,679.0 | 11,815.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,313.0 | 2,095.0 | 1.58× faster |
| diagonal | 1 × 3 | 606.5 | 382.2 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,102.0 | 12,011.5 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 784.6 | 493.0 | 1.59× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.5 | 703.1 | 1.59× faster |
| Output reuse: remainder | 8 × 3, float64 | 829.3 | 520.3 | 1.59× faster |
| arange | 1,024 elements | 671.2 | 421.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,093.0 | 2,560.5 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,514.5 | 946.5 | 1.60× faster |
| interp.periodic | 1,024 elements | 38,193.4 | 23,867.2 | 1.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,464.5 | 3,405.3 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,084.5 | 2,544.5 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.6 | 243.2 | 1.61× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,879.0 | 1,169.5 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,589.0 | 989.0 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,601.0 | 995.0 | 1.61× faster |
| absolute | 1,024 elements | 609.6 | 378.6 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,809.0 | 11,060.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,735.5 | 13,485.5 | 1.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,557.0 | 2,206.0 | 1.61× faster |
| diagonal | 32 × 32 | 615.9 | 381.1 | 1.62× faster |
| nvarray | 3 elements | 169.9 | 105.1 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,751.5 | 11,594.5 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.5 | 939.5 | 1.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 854.8 | 525.1 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,744.0 | 4,757.0 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 863.2 | 528.7 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,535.0 | 937.0 | 1.64× faster |
| var | 1,024 elements | 10,320.1 | 6,296.3 | 1.64× faster |
| flip | 3 elements | 430.8 | 262.5 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 713.8 | 434.4 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,513.5 | 921.0 | 1.64× faster |
| integer negative | 1,024 elements, int64 | 532.2 | 323.8 | 1.64× faster |
| Arguments: take clip | 512 × 3, float64 | 2,406.3 | 1,463.6 | 1.64× faster |
| flip | 1,024 elements | 435.2 | 264.6 | 1.64× faster |
| log | 1,024 elements | 6,054.6 | 3,673.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,970.0 | 4,830.0 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,567.5 | 947.5 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,572.0 | 950.0 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,575.5 | 951.5 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,461.5 | 2,088.0 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,624.5 | 979.0 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,639.0 | 985.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,744.5 | 2,848.5 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,455.5 | 2,074.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,310.0 | 2,586.5 | 1.67× faster |
| fromiter | 3 elements | 535.3 | 320.9 | 1.67× faster |
| where(condition): 1d | 8 elements | 373.4 | 223.8 | 1.67× faster |
| empty | 3 elements | 167.7 | 100.4 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,377.0 | 3,816.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,681.0 | 2,799.0 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,845.8 | 5,268.4 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,250.0 | 10,226.0 | 1.69× faster |
| zeros | 3 elements | 171.9 | 101.9 | 1.69× faster |
| copysign | 1,024 elements | 1,253.5 | 742.5 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,706.6 | 2,194.2 | 1.69× faster |
| copysign | 3 elements | 395.6 | 233.3 | 1.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 436.6 | 255.9 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,118.8 | 655.7 | 1.71× faster |
| array | 3 elements | 319.0 | 186.6 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,625.5 | 946.0 | 1.72× faster |
| indices | 32 × 32 | 3,185.1 | 1,853.2 | 1.72× faster |
| ndim | 3 elements | 181.8 | 105.6 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,798.9 | 1,624.6 | 1.72× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.5 | 987.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 712.8 | 410.8 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,162.5 | 668.8 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,387.5 | 12,303.0 | 1.74× faster |
| ndim | 1,024 elements | 182.7 | 105.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,741.0 | 2,143.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,262.0 | 12,752.0 | 1.75× faster |
| nvarray | 1,024 elements | 293.8 | 167.6 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,310.5 | 4,737.5 | 1.75× faster |
| exp | 1,024 elements | 6,011.8 | 3,421.3 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,623.0 | 4,906.5 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,304.5 | 12,669.5 | 1.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,556.0 | 882.6 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,315.0 | 744.5 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,334.5 | 754.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,103.0 | 14,176.5 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,659.5 | 4,887.1 | 1.77× faster |
| zeros | 1,024 elements | 321.3 | 181.3 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,431.0 | 3,627.5 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,898.0 | 14,028.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,240.0 | 4,640.0 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,979.0 | 2,240.5 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,324.5 | 745.5 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,663.5 | 13,859.5 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,414.0 | 14,278.5 | 1.78× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,275.1 | 1,273.2 | 1.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,205.5 | 4,031.2 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 436.0 | 243.7 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,317.5 | 10,235.5 | 1.79× faster |
| Array method: min | 1,024 elements | 737.4 | 411.7 | 1.79× faster |
| size | 3 elements | 216.6 | 120.9 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,912.5 | 2,740.5 | 1.79× faster |
| integer operator.negative | 1,024 elements, int64 | 569.6 | 317.1 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.5 | 741.0 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,004.5 | 9,463.0 | 1.80× faster |
| operator.xor | 1,024 elements | 783.0 | 435.7 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,324.0 | 736.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,960.0 | 2,759.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,007.5 | 1,672.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,333.0 | 1,853.5 | 1.80× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,364.5 | 758.5 | 1.80× faster |
| empty like | 3 elements | 279.2 | 155.2 | 1.80× faster |
| size | 1,024 elements | 218.3 | 121.3 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,337.5 | 743.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,623.5 | 3,121.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,022.0 | 12,218.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,936.0 | 2,182.0 | 1.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,207.7 | 1,774.1 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,887.0 | 2,701.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,689.0 | 3,143.5 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,295.0 | 715.5 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,034.5 | 2,226.0 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 502.0 | 276.7 | 1.81× faster |
| fabs | 3 elements | 361.9 | 199.4 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,321.0 | 727.5 | 1.82× faster |
| logical or | 1,024 elements | 1,938.4 | 1,067.1 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,754.5 | 10,321.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,226.5 | 2,870.5 | 1.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 936.8 | 513.8 | 1.82× faster |
| atleast 2d | 3 elements | 465.2 | 255.1 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,118.5 | 4,997.0 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 411.0 | 225.0 | 1.83× faster |
| Array method: max | 1,024 elements | 745.5 | 408.0 | 1.83× faster |
| var | 3 elements | 8,504.7 | 4,652.2 | 1.83× faster |
| add | 3 elements | 379.8 | 207.4 | 1.83× faster |
| atleast 2d | 1,024 elements | 467.9 | 255.2 | 1.83× faster |
| bincount | 3 elements | 352.1 | 192.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,974.5 | 9,794.5 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,395.0 | 12,743.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,957.5 | 1,610.5 | 1.84× faster |
| subtract | 3 elements | 379.6 | 206.6 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,226.5 | 667.5 | 1.84× faster |
| multiply | 3 elements | 381.4 | 207.3 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,163.0 | 2,261.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,058.0 | 9,805.0 | 1.84× faster |
| Array method: all | 1,024 elements | 1,294.8 | 702.6 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,822.0 | 2,073.0 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 419.0 | 227.0 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,395.0 | 755.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,727.5 | 2,558.5 | 1.85× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,018.5 | 551.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 458.1 | 247.8 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,321.0 | 714.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,771.5 | 2,579.5 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 453.9 | 245.3 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,426.7 | 770.8 | 1.85× faster |
| fmin | 3 elements | 439.9 | 237.6 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 2,618.3 | 1,413.3 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.5 | 744.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,318.0 | 1,251.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 422.5 | 228.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 442.0 | 238.5 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,032.0 | 1,635.5 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,256.5 | 2,294.0 | 1.86× faster |
| arcsinh | 3 elements | 402.0 | 216.6 | 1.86× faster |
| sinh | 3 elements | 398.9 | 214.7 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,469.5 | 3,479.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,507.5 | 3,498.5 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,363.5 | 732.5 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,926.0 | 1,034.5 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,551.5 | 832.0 | 1.86× faster |
| fmax | 3 elements | 440.8 | 236.3 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,922.0 | 1,030.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,435.8 | 767.6 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,519.0 | 12,564.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.5 | 714.5 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,502.5 | 2,930.5 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 999.6 | 532.3 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,157.1 | 615.7 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,285.5 | 683.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,453.5 | 9,278.5 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,208.5 | 641.5 | 1.88× faster |
| in-place power | 1,024 elements | 877.0 | 465.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,948.0 | 1,558.5 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,210.5 | 2,754.5 | 1.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 898.9 | 474.3 | 1.90× faster |
| Output reuse: radians | 8 × 3, float64 | 416.3 | 219.5 | 1.90× faster |
| bitwise or | 1,024 elements | 692.2 | 364.7 | 1.90× faster |
| negative | 1,024 elements | 602.6 | 317.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,201.5 | 632.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,891.5 | 2,572.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,547.5 | 813.5 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.5 | 716.5 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,981.0 | 2,616.5 | 1.90× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,174.7 | 616.3 | 1.91× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,333.0 | 699.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,303.0 | 2,254.5 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.0 | 735.5 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,546.0 | 12,333.0 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,024.0 | 536.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,825.0 | 2,523.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,248.0 | 2,220.5 | 1.91× faster |
| Array method: copy | 3 elements | 243.0 | 127.0 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,287.5 | 2,240.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.0 | 717.5 | 1.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.3 | 201.5 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 285.9 | 149.1 | 1.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,344.0 | 2,265.0 | 1.92× faster |
| empty | 1,024 elements | 218.2 | 113.7 | 1.92× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,037.9 | 1,061.5 | 1.92× faster |
| Array method: flatten | 3 elements | 249.2 | 129.8 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,637.4 | 2,412.1 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,073.0 | 2,115.0 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,366.5 | 709.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,007.5 | 2,598.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,287.0 | 2,223.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,189.0 | 2,688.5 | 1.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,126.2 | 583.4 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,899.5 | 2,020.0 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,028.5 | 532.5 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,464.0 | 12,147.5 | 1.93× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,229.0 | 636.0 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,126.0 | 582.2 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,069.5 | 2,103.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,079.5 | 2,624.5 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,278.0 | 2,208.0 | 1.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,360.8 | 13,566.2 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,373.0 | 3,793.5 | 1.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.5 | 724.5 | 1.95× faster |
| bitwise xor | 1,024 elements | 711.1 | 365.4 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.0 | 712.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,154.5 | 2,638.0 | 1.95× faster |
| rint | 3 elements | 399.3 | 204.3 | 1.95× faster |
| expm1 | 3 elements | 375.1 | 191.9 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.0 | 698.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,416.5 | 10,411.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,073.0 | 2,584.0 | 1.96× faster |
| column stack | 1,024 elements | 2,656.6 | 1,352.5 | 1.96× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,358.5 | 691.5 | 1.96× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,300.5 | 1,170.0 | 1.97× faster |
| sin out | 8 elements | 443.6 | 225.4 | 1.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,196.5 | 607.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,451.5 | 1,750.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,263.5 | 2,668.0 | 1.97× faster |
| log1p | 3 elements | 380.4 | 192.8 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,277.5 | 2,671.0 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,357.0 | 685.0 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,374.5 | 693.5 | 1.98× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 756.3 | 381.5 | 1.98× faster |
| logical xor | 3 elements | 387.0 | 195.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,246.5 | 3,651.0 | 1.98× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,077.5 | 2,557.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,657.5 | 2,343.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,381.0 | 2,707.5 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,377.0 | 692.5 | 1.99× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,795.0 | 2,911.5 | 1.99× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 461.0 | 231.5 | 1.99× faster |
| log10 | 3 elements | 385.4 | 193.4 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,860.0 | 2,938.5 | 1.99× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,065.5 | 534.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,413.5 | 708.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,437.0 | 1,721.5 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.0 | 580.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,426.5 | 2,717.5 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,731.0 | 10,880.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,841.0 | 3,420.5 | 2.00× faster |
| empty like | 1,024 elements | 312.6 | 155.9 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 452.5 | 225.5 | 2.01× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,701.8 | 5,831.5 | 2.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,514.5 | 2,249.5 | 2.01× faster |
| arctan | 3 elements | 376.7 | 187.4 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,933.0 | 3,449.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,146.5 | 3,056.5 | 2.01× faster |
| where(condition): 2d | 8 × 2 | 659.8 | 328.1 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,062.0 | 3,011.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,824.5 | 2,891.5 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,842.5 | 3,396.0 | 2.01× faster |
| arcsin | 3 elements | 373.2 | 185.1 | 2.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,189.0 | 588.5 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,425.5 | 1,695.0 | 2.02× faster |
| fmin.different | 3 elements | 401.0 | 198.2 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,615.5 | 2,279.5 | 2.02× faster |
| Output reuse: divide | 8 × 3, float64 | 662.8 | 327.1 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,689.5 | 2,312.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,570.0 | 2,745.5 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,247.5 | 2,093.0 | 2.03× faster |
| exp | 3 elements | 372.4 | 183.4 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,179.5 | 2,548.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,864.0 | 2,392.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,190.5 | 2,550.0 | 2.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.5 | 576.0 | 2.04× faster |
| log | 3 elements | 372.9 | 183.1 | 2.04× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,039.0 | 510.0 | 2.04× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 710.0 | 348.5 | 2.04× faster |
| rad2deg | 3 elements | 338.3 | 166.0 | 2.04× faster |
| log2 | 3 elements | 377.3 | 185.1 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 793.0 | 389.0 | 2.04× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,326.5 | 650.5 | 2.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,287.0 | 2,100.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,732.5 | 2,317.0 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,443.0 | 1,194.0 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 658.6 | 321.5 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,304.5 | 10,874.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,198.5 | 2,533.5 | 2.05× faster |
| arctan2 | 3 elements | 413.1 | 201.3 | 2.05× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,389.5 | 675.5 | 2.06× faster |
| cumprod | 1,024 elements | 5,223.5 | 2,537.6 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 405.1 | 196.7 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,617.5 | 2,240.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,407.0 | 1,652.0 | 2.06× faster |
| divide | 3 elements | 368.8 | 178.5 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,432.0 | 693.0 | 2.07× faster |
| 3D vector addition | pre-existing rows | 410.0 | 198.3 | 2.07× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 763.8 | 369.4 | 2.07× faster |
| operator.divmod | 3 elements | 995.1 | 481.0 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 405.8 | 196.1 | 2.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,043.2 | 1,953.2 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,002.5 | 2,899.0 | 2.07× faster |
| 2D vector addition | pre-existing rows | 409.3 | 197.3 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,608.0 | 10,410.0 | 2.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 408.8 | 196.9 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 409.3 | 197.1 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,536.0 | 1,701.5 | 2.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 742.9 | 357.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 727.5 | 349.5 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,522.0 | 1,691.5 | 2.08× faster |
| true divide | 3 elements | 367.1 | 176.3 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,036.0 | 2,894.5 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 732.0 | 351.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,056.0 | 2,903.5 | 2.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.5 | 561.0 | 2.09× faster |
| degrees | 3 elements | 337.8 | 161.6 | 2.09× faster |
| prod | 1,024 elements | 2,403.5 | 1,149.8 | 2.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.0 | 580.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,538.9 | 5,991.3 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,191.0 | 569.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,449.0 | 2,603.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,579.5 | 1,709.5 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,112.5 | 1,485.5 | 2.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 766.3 | 365.7 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.0 | 566.0 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,280.5 | 610.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,754.5 | 2,263.5 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,664.5 | 2,218.0 | 2.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,489.5 | 1,659.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,339.5 | 2,538.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,035.0 | 1,442.0 | 2.10× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,149.1 | 1,492.9 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,897.0 | 1,847.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,410.0 | 668.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,198.0 | 1,984.0 | 2.12× faster |
| array equal | 1,024 elements | 1,529.2 | 722.6 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,064.0 | 1,444.5 | 2.12× faster |
| radians | 3 elements | 337.5 | 159.1 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,121.0 | 2,411.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,360.5 | 640.0 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 560.0 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.5 | 563.5 | 2.13× faster |
| argmax | 1,024 elements | 1,106.8 | 519.5 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,658.0 | 2,184.0 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,429.5 | 670.0 | 2.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 673.0 | 315.2 | 2.14× faster |
| integer divmod | 3 elements, int64 | 966.7 | 452.7 | 2.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,439.3 | 673.8 | 2.14× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.8 | 314.0 | 2.14× faster |
| signbit | 3 elements | 364.6 | 170.6 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,990.0 | 1,399.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,244.5 | 1,518.0 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,029.7 | 481.2 | 2.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,166.5 | 1,479.5 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.5 | 550.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,608.0 | 2,151.0 | 2.14× faster |
| copy | 3 elements | 426.5 | 198.8 | 2.15× faster |
| deg2rad | 3 elements | 338.4 | 157.6 | 2.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,201.0 | 559.0 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,436.5 | 668.0 | 2.15× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,446.5 | 672.5 | 2.15× faster |
| Array method: astype | 3 elements | 308.9 | 143.5 | 2.15× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,224.0 | 568.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,759.5 | 2,204.5 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,704.0 | 2,178.5 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 394.6 | 182.7 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,567.0 | 1,650.5 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,341.0 | 1,539.0 | 2.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,448.5 | 667.0 | 2.17× faster |
| isfinite | 3 elements | 379.0 | 174.4 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,645.0 | 2,135.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,354.0 | 1,541.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,891.0 | 2,242.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,487.5 | 1,597.5 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,914.0 | 2,249.5 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,164.0 | 22,963.5 | 2.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,650.0 | 755.0 | 2.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,141.0 | 522.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,451.1 | 663.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,510.0 | 1,603.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,162.5 | 2,350.5 | 2.20× faster |
| arcsinh | 1,024 elements | 17,007.6 | 7,739.2 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,770.5 | 2,167.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,213.5 | 551.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,275.0 | 1,487.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 652.0 | 296.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,370.0 | 1,529.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,638.0 | 1,650.5 | 2.20× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,189.7 | 993.1 | 2.20× faster |
| arange | 3 elements | 366.8 | 166.3 | 2.21× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,497.0 | 1,131.6 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,228.0 | 1,914.5 | 2.21× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,263.5 | 572.0 | 2.21× faster |
| Array method: flatten | 1,024 elements | 425.8 | 192.6 | 2.21× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,088.0 | 492.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,784.5 | 2,161.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,522.5 | 5,647.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,432.0 | 1,997.0 | 2.22× faster |
| take | 1,024 elements | 2,912.5 | 1,311.6 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,989.5 | 1,794.5 | 2.22× faster |
| array equiv | 1,024 elements | 1,844.1 | 829.2 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,211.0 | 544.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,796.5 | 1,704.5 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.5 | 529.5 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,931.0 | 2,211.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,517.5 | 22,620.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 840.5 | 376.0 | 2.24× faster |
| isinf | 3 elements | 378.9 | 169.5 | 2.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,191.4 | 1,426.9 | 2.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,411.7 | 631.1 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,449.5 | 647.5 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,493.0 | 1,560.0 | 2.24× faster |
| Output reuse: rint | 8 × 3, float64 | 389.2 | 173.8 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 832.0 | 371.5 | 2.24× faster |
| integer mod | 3 elements, int64 | 393.2 | 175.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,517.5 | 8,265.0 | 2.24× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,135.5 | 953.0 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,301.0 | 1,472.5 | 2.24× faster |
| integer remainder | 3 elements, int64 | 393.8 | 175.4 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,504.5 | 670.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,442.5 | 8,205.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,953.5 | 2,203.5 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,348.5 | 1,488.5 | 2.25× faster |
| Arguments: interp period | 512 elements | 16,715.9 | 7,427.7 | 2.25× faster |
| Array method: copy | 1,024 elements | 430.0 | 191.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,912.0 | 1,736.5 | 2.25× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,561.5 | 2,461.2 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,945.7 | 2,184.6 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,994.5 | 2,200.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 846.5 | 372.5 | 2.27× faster |
| hypot | 3 elements | 385.8 | 169.7 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,507.5 | 11,217.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,107.5 | 2,244.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,968.0 | 2,182.5 | 2.28× faster |
| squared distance | 1,024 elements | 1,598.2 | 702.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,395.0 | 1,929.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 396.3 | 173.8 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 427.9 | 187.6 | 2.28× faster |
| Output reuse: isfinite | 8 × 3, float64 | 417.1 | 182.7 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 4,164.3 | 1,824.0 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 823.2 | 359.9 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,252.5 | 547.5 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.5 | 515.5 | 2.29× faster |
| floor | 3 elements | 348.0 | 151.9 | 2.29× faster |
| integer power | 3 elements, int64 | 373.5 | 162.9 | 2.29× faster |
| bitwise or | 3 elements | 374.0 | 163.1 | 2.29× faster |
| integer pow | 3 elements, int64 | 374.0 | 163.1 | 2.29× faster |
| bitwise and | 3 elements | 374.8 | 163.1 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,235.0 | 536.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,211.5 | 526.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 656.5 | 285.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,016.0 | 7,821.0 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 376.9 | 163.6 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 659.0 | 286.0 | 2.30× faster |
| searchsorted | 1,024 elements | 14,136.6 | 6,132.6 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,393.5 | 1,470.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,508.0 | 1,519.0 | 2.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,656.7 | 2,447.6 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.5 | 516.5 | 2.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 397.2 | 171.6 | 2.31× faster |
| integer equal | 3 elements, int64 | 379.9 | 164.1 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,905.5 | 11,182.5 | 2.32× faster |
| integer greater | 3 elements, int64 | 382.1 | 164.9 | 2.32× faster |
| operator.left shift | 3 elements | 580.2 | 250.1 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,430.0 | 616.0 | 2.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.0 | 516.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,369.5 | 10,911.5 | 2.33× faster |
| isnan | 3 elements | 392.0 | 168.6 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,345.5 | 578.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,145.5 | 10,799.0 | 2.33× faster |
| integer less | 3 elements, int64 | 381.1 | 163.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,496.7 | 11,364.4 | 2.33× faster |
| integer less equal | 3 elements, int64 | 381.3 | 163.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,204.0 | 7,784.0 | 2.34× faster |
| Output reuse: invert | 8 × 3, int64 | 392.5 | 167.7 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 870.0 | 371.5 | 2.34× faster |
| sqrt out | 8 elements | 386.4 | 164.9 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,862.0 | 794.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,071.5 | 2,155.5 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,082.0 | 2,159.0 | 2.35× faster |
| repeat | 1,024 elements | 2,744.4 | 1,165.9 | 2.35× faster |
| Output reuse: isnan | 8 × 3, float64 | 415.5 | 176.4 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 417.5 | 177.1 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,249.0 | 529.5 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,355.5 | 574.5 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,597.5 | 1,946.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 878.0 | 371.5 | 2.36× faster |
| Output reuse: right shift | 8 × 3, int64 | 769.6 | 325.5 | 2.36× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,101.0 | 888.1 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,335.5 | 564.5 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,217.0 | 514.0 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.0 | 594.5 | 2.37× faster |
| equal | 3 elements | 395.8 | 167.0 | 2.37× faster |
| tan | 3 elements | 350.6 | 147.9 | 2.37× faster |
| where | 1,024 elements | 1,707.2 | 720.1 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,336.0 | 563.5 | 2.37× faster |
| Output reuse: positive | 8 × 3, float64 | 410.4 | 173.0 | 2.37× faster |
| Output reuse: floor | 8 × 3, float64 | 420.6 | 177.0 | 2.38× faster |
| less equal | 3 elements | 394.9 | 166.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 599.0 | 2.38× faster |
| not equal | 3 elements | 393.2 | 165.2 | 2.38× faster |
| right shift | 3 elements | 392.3 | 164.8 | 2.38× faster |
| less | 3 elements | 394.0 | 165.3 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,227.5 | 2,192.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.5 | 579.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 834.5 | 349.5 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.5 | 586.5 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,512.5 | 2,307.0 | 2.39× faster |
| bitwise xor | 3 elements | 392.4 | 163.9 | 2.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,684.0 | 1,120.5 | 2.40× faster |
| divmod | 3 elements | 920.4 | 384.2 | 2.40× faster |
| greater equal | 3 elements | 394.4 | 164.6 | 2.40× faster |
| unravel index | 3 elements | 940.9 | 392.6 | 2.40× faster |
| greater | 3 elements | 394.9 | 164.7 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.0 | 495.0 | 2.40× faster |
| logical or | 3 elements | 938.4 | 390.7 | 2.40× faster |
| nonzero | 3 elements | 504.9 | 210.2 | 2.40× faster |
| sin | 3 elements | 351.9 | 146.5 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,856.0 | 1,604.0 | 2.40× faster |
| Output reuse: ceil | 8 × 3, float64 | 428.4 | 178.2 | 2.40× faster |
| Output reuse: abs | 8 × 3, float64 | 413.4 | 171.9 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,236.5 | 514.0 | 2.41× faster |
| vstack | 1,024 elements | 2,230.7 | 926.4 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 397.5 | 165.0 | 2.41× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,360.0 | 564.5 | 2.41× faster |
| cos | 3 elements | 351.1 | 145.7 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.5 | 591.5 | 2.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 767.4 | 318.3 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 866.5 | 359.0 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,455.0 | 602.0 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 394.3 | 163.1 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,024.5 | 3,319.0 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,833.0 | 7,371.0 | 2.42× faster |
| transpose | 16 × 64 | 373.1 | 154.2 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,471.0 | 1,020.6 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,452.0 | 598.5 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,904.0 | 1,609.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,143.0 | 2,117.5 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,982.0 | 1,639.0 | 2.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,671.0 | 687.5 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,509.5 | 621.0 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 713.5 | 293.5 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,383.5 | 569.0 | 2.43× faster |
| Output reuse: negative | 8 × 3, float64 | 422.3 | 173.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 899.5 | 369.5 | 2.43× faster |
| shape | 3 elements | 203.2 | 83.4 | 2.44× faster |
| shape | 1,024 elements | 203.3 | 83.4 | 2.44× faster |
| integer add | 3 elements, int64 | 373.6 | 153.2 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 903.0 | 370.0 | 2.44× faster |
| ceil | 3 elements | 368.6 | 151.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,186.5 | 2,124.0 | 2.44× faster |
| integer multiply | 3 elements, int64 | 373.2 | 152.8 | 2.44× faster |
| integer power | 1,024 elements, int64 | 2,398.6 | 981.6 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,048.0 | 1,246.0 | 2.45× faster |
| integer pow | 1,024 elements, int64 | 2,400.5 | 981.1 | 2.45× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,471.0 | 601.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,474.5 | 2,234.5 | 2.45× faster |
| integer subtract | 3 elements, int64 | 372.7 | 152.1 | 2.45× faster |
| left shift | 3 elements | 397.0 | 162.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,524.0 | 2,254.0 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 703.5 | 287.0 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,867.0 | 1,169.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 871.5 | 355.5 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,499.5 | 2,239.5 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,501.0 | 2,235.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,227.5 | 3,339.5 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 758.0 | 307.5 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,230.5 | 499.0 | 2.47× faster |
| result type | 3 elements | 183.5 | 74.4 | 2.47× faster |
| minimum | 3 elements | 392.9 | 159.3 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.5 | 572.5 | 2.47× faster |
| isscalar | 3 elements | 684.9 | 277.2 | 2.47× faster |
| integer not equal | 3 elements, int64 | 402.6 | 162.8 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,527.5 | 2,233.5 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 303.0 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,188.5 | 1,692.0 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,456.0 | 588.0 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,267.0 | 511.5 | 2.48× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 737.0 | 297.5 | 2.48× faster |
| transpose | 1 × 3 | 363.5 | 146.7 | 2.48× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 565.0 | 2.48× faster |
| maximum | 3 elements | 390.8 | 157.7 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,428.0 | 575.5 | 2.48× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,208.5 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,234.5 | 496.5 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,974.0 | 1,195.5 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,341.0 | 539.0 | 2.49× faster |
| Output reuse: fabs | 8 × 3, float64 | 423.8 | 170.3 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,380.0 | 554.5 | 2.49× faster |
| diff | 1,024 elements | 2,101.7 | 844.4 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 418.3 | 168.0 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,069.0 | 1,232.5 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 932.2 | 374.1 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 720.5 | 289.0 | 2.49× faster |
| result type | 1,024 elements | 184.0 | 73.8 | 2.49× faster |
| log1p | 1,024 elements | 8,346.9 | 3,340.9 | 2.50× faster |
| arctan | 1,024 elements | 6,257.7 | 2,504.1 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,401.5 | 560.5 | 2.50× faster |
| isscalar | 1,024 elements | 686.1 | 273.9 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,060.0 | 1,221.5 | 2.51× faster |
| arccos | 3 elements | 346.5 | 138.3 | 2.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,218.0 | 486.0 | 2.51× faster |
| logical and | 3 elements | 393.6 | 157.0 | 2.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,362.0 | 543.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,601.0 | 2,232.0 | 2.51× faster |
| Output reuse: take | 512 × 3, float64 | 3,652.6 | 1,451.9 | 2.52× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,339.5 | 532.1 | 2.52× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,195.3 | 1,665.2 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,096.5 | 9,558.0 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,359.5 | 1,728.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 738.5 | 292.0 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,942.5 | 3,531.5 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 854.0 | 337.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,187.0 | 9,140.5 | 2.54× faster |
| unique: return counts | 512 elements | 12,523.0 | 4,935.4 | 2.54× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 587.2 | 231.3 | 2.54× faster |
| arcsin | 1,024 elements | 6,198.0 | 2,441.3 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,618.5 | 2,211.5 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 833.0 | 327.8 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,102.5 | 9,483.0 | 2.54× faster |
| Output reuse: vecdot | 8 × 3, float64 | 957.7 | 376.8 | 2.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,461.5 | 575.0 | 2.54× faster |
| copy | 1,024 elements | 657.9 | 258.4 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,497.0 | 1,765.5 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,942.5 | 760.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,377.0 | 2,103.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,127.5 | 3,178.5 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,453.5 | 567.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,557.0 | 9,187.5 | 2.56× faster |
| around.decimals | 3 elements | 2,286.0 | 891.4 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.0 | 557.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,934.0 | 1,143.5 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,233.0 | 480.5 | 2.57× faster |
| integer positive | 3 elements, int64 | 337.3 | 131.4 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,349.0 | 525.0 | 2.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,348.8 | 10,254.0 | 2.57× faster |
| Array protocol: repr | 1,024 int64 elements | 34,466.6 | 13,411.3 | 2.57× faster |
| operator.floordiv | 3 elements | 451.1 | 175.0 | 2.58× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,050.2 | 794.7 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,447.0 | 560.0 | 2.58× faster |
| bitwise not | 3 elements | 339.8 | 131.5 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,084.5 | 6,993.0 | 2.59× faster |
| integer operator.bitwise or | 3 elements, int64 | 404.8 | 156.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,422.5 | 2,095.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,654.5 | 2,185.0 | 2.59× faster |
| Output reuse: round | 8 × 3, float64 | 950.2 | 366.9 | 2.59× faster |
| positive | 3 elements | 343.7 | 132.7 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,931.5 | 1,517.0 | 2.59× faster |
| round.decimals | 3 elements | 2,293.9 | 884.6 | 2.59× faster |
| invert | 3 elements | 338.5 | 130.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,025.5 | 1,551.0 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,392.5 | 1,692.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,539.5 | 1,748.5 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.5 | 544.0 | 2.60× faster |
| integer negative | 3 elements, int64 | 343.0 | 132.0 | 2.60× faster |
| random.rand | 3 elements | 520.3 | 200.2 | 2.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,200.5 | 8,153.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,983.5 | 761.0 | 2.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,436.5 | 9,752.5 | 2.61× faster |
| integer operator.greater equal | 3 elements, int64 | 410.1 | 157.2 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,589.0 | 2,141.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 953.0 | 365.0 | 2.61× faster |
| bitwise invert | 3 elements | 341.0 | 130.6 | 2.61× faster |
| reshape | 1,024 elements | 650.8 | 249.0 | 2.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,945.4 | 743.6 | 2.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,148.5 | 2,732.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,518.5 | 580.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,740.0 | 1,809.5 | 2.62× faster |
| sign | 3 elements | 350.3 | 133.7 | 2.62× faster |
| integer operator.less equal | 3 elements, int64 | 409.5 | 156.2 | 2.62× faster |
| integer operator.less | 3 elements, int64 | 408.8 | 155.9 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,607.5 | 2,138.0 | 2.62× faster |
| in-place right shift | 1,024 elements | 1,335.0 | 509.0 | 2.62× faster |
| log2 | 1,024 elements | 7,419.2 | 2,823.5 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,103.0 | 1,561.0 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,677.5 | 1,779.0 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,475.5 | 1,701.0 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,392.5 | 1,668.5 | 2.63× faster |
| integer operator.greater | 3 elements, int64 | 412.3 | 156.6 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,477.5 | 1,700.5 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,419.0 | 1,676.5 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,378.5 | 522.5 | 2.64× faster |
| integer operator.power | 3 elements, int64 | 426.3 | 161.5 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,505.5 | 1,706.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,929.5 | 729.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,229.5 | 1,221.0 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,030.5 | 9,455.0 | 2.65× faster |
| count nonzero | 3 elements | 268.8 | 101.4 | 2.65× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,491.3 | 562.4 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,520.5 | 1,703.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,136.0 | 2,687.0 | 2.66× faster |
| Arguments: tobytes order | 8 × 3, float64 | 403.3 | 151.8 | 2.66× faster |
| integer abs | 3 elements, int64 | 339.1 | 127.4 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,236.0 | 1,215.5 | 2.66× faster |
| column stack | 3 elements | 1,576.0 | 591.5 | 2.66× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 738.5 | 277.0 | 2.67× faster |
| integer operator.equal | 3 elements, int64 | 417.1 | 156.3 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,149.5 | 430.5 | 2.67× faster |
| frombuffer.offset | 1,024 elements | 480.9 | 179.9 | 2.67× faster |
| integer minimum | 3 elements, int64 | 381.4 | 142.5 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,843.3 | 4,789.5 | 2.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,458.6 | 543.8 | 2.68× faster |
| integer absolute | 3 elements, int64 | 339.6 | 126.6 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,530.5 | 1,686.5 | 2.69× faster |
| matmul | 1,024 elements | 909.9 | 338.5 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,693.5 | 1,746.0 | 2.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,623.7 | 4,693.0 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,264.4 | 3,443.6 | 2.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,466.5 | 545.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,825.5 | 1,419.5 | 2.69× faster |
| frombuffer.offset | 3 elements | 483.6 | 179.4 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,837.9 | 4,019.3 | 2.70× faster |
| operator.xor | 3 elements | 426.1 | 158.0 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,740.5 | 6,933.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,740.5 | 2,115.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,252.0 | 2.72× faster |
| integer operator.bitwise and | 3 elements, int64 | 425.8 | 156.7 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.5 | 1,387.5 | 2.72× faster |
| integer maximum | 3 elements, int64 | 382.3 | 140.6 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,303.0 | 479.0 | 2.72× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 890.0 | 327.0 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,650.5 | 6,848.5 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.6 | 148.1 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,377.0 | 1,237.5 | 2.73× faster |
| argwhere | 1,024 elements | 5,109.8 | 1,869.5 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,804.0 | 2,119.5 | 2.74× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,126.5 | 6,978.5 | 2.74× faster |
| nonzero | 1,024 elements | 2,928.2 | 1,067.7 | 2.74× faster |
| dot | 1,024 elements | 643.8 | 234.5 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,808.0 | 1,386.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.5 | 515.5 | 2.75× faster |
| fliplr | 1,024 elements | 345.2 | 125.5 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,868.5 | 1,406.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,460.5 | 530.5 | 2.75× faster |
| where(condition): 2d | 512 × 2 | 5,505.6 | 1,998.0 | 2.76× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 756.5 | 274.5 | 2.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,452.0 | 1,614.0 | 2.76× faster |
| integer operator.subtract | 3 elements, int64 | 400.7 | 145.2 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,477.0 | 533.7 | 2.77× faster |
| arccos | 1,024 elements | 6,348.4 | 2,292.2 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,384.0 | 499.0 | 2.77× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 899.0 | 324.0 | 2.77× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,429.5 | 515.0 | 2.78× faster |
| integer operator.not equal | 3 elements, int64 | 432.5 | 155.6 | 2.78× faster |
| integer operator.add | 3 elements, int64 | 405.0 | 145.3 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,474.5 | 2,322.5 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,415.5 | 507.5 | 2.79× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,442.5 | 516.5 | 2.79× faster |
| integer true divide | 3 elements, int64 | 834.5 | 298.5 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,606.0 | 1,647.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,602.5 | 2,359.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,537.0 | 2,336.0 | 2.80× faster |
| interp.unordered | 3 elements | 931.3 | 332.7 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,687.5 | 1,673.5 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,398.5 | 1,565.5 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,053.5 | 4,642.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,686.5 | 2,376.5 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,406.5 | 499.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,444.0 | 1,222.5 | 2.82× faster |
| fliplr | 3 elements | 343.6 | 121.9 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,120.5 | 6,774.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,415.0 | 1,209.0 | 2.82× faster |
| inner | 1,024 elements | 1,007.4 | 356.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,518.5 | 2,304.5 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,928.0 | 1,387.5 | 2.83× faster |
| integer divide | 3 elements, int64 | 843.9 | 297.7 | 2.83× faster |
| sqrt | 3 elements | 335.8 | 118.3 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,373.0 | 483.5 | 2.84× faster |
| integer positive | 1,024 elements, int64 | 578.0 | 203.5 | 2.84× faster |
| logical not | 3 elements | 372.0 | 130.8 | 2.84× faster |
| ones | 1,024 elements | 1,070.1 | 375.7 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,518.0 | 1,585.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,330.0 | 2,219.5 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,567.0 | 1,600.5 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,946.5 | 1,382.0 | 2.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,345.0 | 1,169.5 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.5 | 524.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,559.0 | 1,243.5 | 2.86× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,621.1 | 3,355.0 | 2.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,523.0 | 530.5 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,932.5 | 1,369.5 | 2.87× faster |
| integer operator.multiply | 3 elements, int64 | 415.8 | 144.8 | 2.87× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,182.7 | 759.7 | 2.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,586.0 | 552.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,409.0 | 489.0 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 363.9 | 126.0 | 2.89× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,494.0 | 517.0 | 2.89× faster |
| 2D vector absolute value | pre-existing rows | 348.1 | 120.4 | 2.89× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,445.8 | 499.6 | 2.89× faster |
| Arguments: index range | 512 × 3, float64 | 27,008.5 | 9,325.0 | 2.90× faster |
| diag | 3 elements | 1,012.0 | 348.6 | 2.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,583.8 | 889.2 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,441.0 | 495.5 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,038.5 | 1,386.5 | 2.91× faster |
| 3D vector absolute value | pre-existing rows | 350.6 | 120.3 | 2.91× faster |
| operator.matmul | 1,024 elements | 869.1 | 298.1 | 2.92× faster |
| broadcast arrays | 3 elements | 1,048.7 | 359.7 | 2.92× faster |
| vstack | 3 elements | 1,758.8 | 602.9 | 2.92× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 514.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,564.5 | 536.0 | 2.92× faster |
| around | 1,024 elements | 1,316.9 | 450.9 | 2.92× faster |
| flatnonzero | 1,024 elements | 3,382.0 | 1,156.4 | 2.92× faster |
| absolute | 3 elements | 352.1 | 120.3 | 2.93× faster |
| abs | 3 elements | 351.9 | 120.2 | 2.93× faster |
| integer operator.power | 1,024 elements, int64 | 3,344.1 | 1,142.1 | 2.93× faster |
| Array protocol: iter | 1,024 int64 elements | 29,146.3 | 9,948.4 | 2.93× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,523.5 | 520.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 590.5 | 201.5 | 2.93× faster |
| reshape | 3 elements | 681.2 | 232.4 | 2.93× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,367.9 | 1,830.3 | 2.93× faster |
| broadcast arrays | 1,024 elements | 1,056.5 | 359.6 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,137.0 | 1,403.5 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,842.0 | 5,033.5 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,649.5 | 5,305.0 | 2.95× faster |
| in-place mod | 3 elements | 979.0 | 331.0 | 2.96× faster |
| negative | 3 elements | 361.6 | 122.2 | 2.96× faster |
| array equiv | 3 elements | 1,451.6 | 490.5 | 2.96× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,568.0 | 529.0 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,480.0 | 499.0 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,606.0 | 541.0 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,544.0 | 520.0 | 2.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,551.7 | 3,214.3 | 2.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,541.0 | 518.0 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,469.0 | 493.5 | 2.98× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,536.5 | 516.0 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,169.5 | 4,399.5 | 2.99× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,512.5 | 504.5 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,553.0 | 518.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,766.0 | 2,587.0 | 3.00× faster |
| diag | 32 elements | 1,328.4 | 441.5 | 3.01× faster |
| ptp | 1,024 elements | 2,376.3 | 788.4 | 3.01× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,655.0 | 1,212.0 | 3.02× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,610.5 | 534.0 | 3.02× faster |
| integer operator.true divide | 3 elements, int64 | 868.3 | 287.9 | 3.02× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,785.0 | 2,581.0 | 3.02× faster |
| isneginf | 1,024 elements | 1,767.7 | 586.0 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,126.1 | 704.1 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,557.0 | 513.5 | 3.03× faster |
| expm1 | 1,024 elements | 7,442.0 | 2,440.1 | 3.05× faster |
| argmin | 1,024 elements | 1,133.9 | 371.6 | 3.05× faster |
| array equal | 3 elements | 1,208.9 | 396.1 | 3.05× faster |
| operator.right shift | 3 elements | 492.9 | 161.4 | 3.05× faster |
| distance | 1,024 elements | 2,323.5 | 759.6 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,934.5 | 4,882.0 | 3.06× faster |
| Array protocol: contains | 1,024 int64 elements | 1,891.7 | 618.1 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,518.5 | 496.0 | 3.06× faster |
| Output reuse: radians | 512 × 3, float64 | 2,446.4 | 798.8 | 3.06× faster |
| sort | 3 elements, non-monotonic | 978.9 | 319.3 | 3.07× faster |
| bool | scalar 3 | 255.4 | 83.3 | 3.07× faster |
| bool | scalar 1,024 | 255.4 | 83.3 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,665.5 | 1,521.5 | 3.07× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,975.4 | 643.7 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,516.0 | 493.0 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,652.5 | 7,038.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,676.5 | 5,092.5 | 3.08× faster |
| Output reuse: stack | 8 × 3, float64 | 2,170.9 | 705.2 | 3.08× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,286.4 | 417.5 | 3.08× faster |
| Output reuse: minimum | 8 × 3, float64 | 674.9 | 219.0 | 3.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,867.7 | 605.9 | 3.08× faster |
| integer operator.invert | 3 elements, int64 | 387.4 | 125.6 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 673.5 | 218.3 | 3.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,120.0 | 686.0 | 3.09× faster |
| nanmin | 1,024 elements, finite/NaN | 2,765.4 | 894.8 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,074.2 | 346.7 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,876.0 | 1,573.5 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,501.5 | 483.0 | 3.11× faster |
| stack | 1,024 elements | 2,591.9 | 833.6 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,170.3 | 695.6 | 3.12× faster |
| in-place bitwise or | 1,024 elements | 1,245.5 | 399.0 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,427.5 | 456.5 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,505.5 | 6,876.5 | 3.13× faster |
| nanmax | 1,024 elements, finite/NaN | 2,786.3 | 890.8 | 3.13× faster |
| integer operator.positive | 3 elements, int64 | 386.2 | 123.3 | 3.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,478.5 | 472.0 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,167.0 | 1,646.5 | 3.14× faster |
| linspace: dtype=bool | 512 samples | 6,197.1 | 1,972.9 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,868.6 | 594.6 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,552.9 | 812.0 | 3.14× faster |
| linspace: dtype=int64 | 512 samples | 6,981.9 | 2,214.1 | 3.15× faster |
| flatnonzero | 3 elements | 935.6 | 296.6 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,073.0 | 1,606.0 | 3.16× faster |
| eye | 2 × 2 | 1,038.1 | 328.2 | 3.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 681.5 | 215.3 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,039.0 | 1,273.5 | 3.17× faster |
| linspace: dtype=float64 | 512 samples | 5,573.7 | 1,756.3 | 3.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 901.1 | 283.6 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,447.5 | 3,602.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,003.0 | 1,257.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,379.5 | 432.0 | 3.19× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.3 | 116.5 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,957.5 | 1,238.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,444.0 | 451.5 | 3.20× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,165.5 | 364.0 | 3.20× faster |
| integer operator.absolute | 3 elements, int64 | 389.7 | 121.6 | 3.20× faster |
| squared length | 1,024 elements | 730.6 | 227.8 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,160.0 | 1,297.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,568.0 | 488.5 | 3.21× faster |
| Output reuse: maximum | 8 × 3, float64 | 705.2 | 219.7 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,330.0 | 3,841.0 | 3.21× faster |
| diff | 3 elements | 1,673.9 | 520.9 | 3.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,558.4 | 483.1 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,221.5 | 1,308.5 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 966.9 | 299.7 | 3.23× faster |
| ones like | 1,024 elements | 1,347.8 | 417.5 | 3.23× faster |
| round | 1,024 elements | 1,295.8 | 400.8 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,456.5 | 3,843.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,485.5 | 3,542.5 | 3.24× faster |
| Output reuse: fmin | 8 × 3, float64 | 681.9 | 210.3 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,216.5 | 1,298.0 | 3.25× faster |
| Arguments: unique equal nan | 512 elements | 11,086.9 | 3,412.8 | 3.25× faster |
| 3D vector unary plus | pre-existing rows | 397.8 | 122.4 | 3.25× faster |
| 2D vector unary plus | pre-existing rows | 398.3 | 122.3 | 3.26× faster |
| in-place floor divide | 3 elements | 1,065.0 | 327.0 | 3.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 691.7 | 212.2 | 3.26× faster |
| Array method: sum | 1,024 elements | 796.1 | 243.9 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,425.5 | 3,806.5 | 3.26× faster |
| moveaxis | 16 × 64 | 2,056.6 | 630.0 | 3.26× faster |
| 3D vector negation | pre-existing rows | 375.1 | 114.9 | 3.26× faster |
| all | 1,024 elements | 2,101.5 | 643.6 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,924.0 | 1,201.5 | 3.27× faster |
| Array method: prod | 3 elements | 676.0 | 206.9 | 3.27× faster |
| moveaxis | 1 × 3 | 2,067.7 | 631.8 | 3.27× faster |
| Array method: min | 3 elements | 559.6 | 170.7 | 3.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,873.0 | 876.1 | 3.28× faster |
| deg2rad | 1,024 elements | 1,753.9 | 534.7 | 3.28× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,475.0 | 449.0 | 3.29× faster |
| log10 | 1,024 elements | 9,324.2 | 2,832.8 | 3.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,378.6 | 722.6 | 3.29× faster |
| radians | 1,024 elements | 1,762.6 | 535.4 | 3.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,063.0 | 929.7 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,423.5 | 432.0 | 3.30× faster |
| cumsum | 1,024 elements | 3,850.0 | 1,167.7 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,886.6 | 873.4 | 3.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,179.6 | 961.3 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,394.0 | 3,443.0 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,473.0 | 445.0 | 3.31× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,482.5 | 447.5 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,715.5 | 1,421.5 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,632.0 | 3,503.0 | 3.32× faster |
| trace | 32 × 32 | 1,029.9 | 309.8 | 3.32× faster |
| Output reuse: sum | 512 × 3, float64 | 9,025.4 | 2,712.5 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,715.5 | 1,415.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,763.5 | 1,429.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,510.5 | 452.5 | 3.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,815.3 | 543.8 | 3.34× faster |
| Output reuse: copysign | 8 × 3, float64 | 652.0 | 194.6 | 3.35× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,478.0 | 440.5 | 3.36× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,460.5 | 2,223.1 | 3.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,542.5 | 459.5 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,070.5 | 1,510.0 | 3.36× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,598.8 | 3,453.9 | 3.36× faster |
| Array method: any | 3 elements | 1,090.5 | 324.2 | 3.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 883.7 | 262.7 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,975.5 | 1,477.5 | 3.37× faster |
| full like | 1,024 elements | 1,161.8 | 344.8 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,695.0 | 1,393.0 | 3.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,946.5 | 576.4 | 3.38× faster |
| sin out | 512 elements | 4,093.2 | 1,211.6 | 3.38× faster |
| full | 1,024 elements | 1,010.2 | 298.8 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,134.5 | 1,222.5 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,773.5 | 1,704.5 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,947.5 | 3,524.5 | 3.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,735.0 | 1,396.0 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,657.0 | 4,021.3 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,768.0 | 1,698.0 | 3.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,189.8 | 643.5 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,772.0 | 1,402.0 | 3.40× faster |
| eye | 32 × 32 | 1,436.9 | 422.1 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,927.5 | 1,445.5 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,011.0 | 3,229.5 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,564.5 | 3,682.0 | 3.41× faster |
| sin | 1,024 elements | 6,808.0 | 1,993.4 | 3.42× faster |
| integer operator.positive | 1,024 elements, int64 | 635.4 | 185.8 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,549.0 | 3,374.0 | 3.42× faster |
| Array method: max | 3 elements | 585.8 | 171.0 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,217.5 | 939.1 | 3.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,532.0 | 447.0 | 3.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,018.7 | 1,756.1 | 3.43× faster |
| isposinf | 1,024 elements | 2,216.0 | 645.2 | 3.43× faster |
| rollaxis | 1 × 3 | 614.7 | 178.9 | 3.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,237.5 | 359.5 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 899.9 | 261.3 | 3.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,523.5 | 1,893.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,959.5 | 3,171.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,928.0 | 3,156.5 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,748.5 | 3,386.5 | 3.47× faster |
| rollaxis | 16 × 64 | 619.2 | 178.0 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,909.2 | 548.8 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,595.7 | 1,033.2 | 3.48× faster |
| Output reuse: not equal | 8 × 3, float64 | 676.2 | 194.0 | 3.49× faster |
| in-place bitwise and | 1,024 elements | 1,184.5 | 339.5 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,359.0 | 3,828.0 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,900.5 | 5,702.0 | 3.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,934.8 | 554.2 | 3.49× faster |
| Output reuse: positive | 512 × 3, float64 | 1,032.8 | 295.8 | 3.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.7 | 1,049.6 | 3.50× faster |
| 2D vector negation | pre-existing rows | 399.3 | 114.1 | 3.50× faster |
| cross | 1,024 × 3 | 22,599.7 | 6,457.6 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,872.0 | 1,392.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,052.0 | 3,443.0 | 3.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,855.0 | 1,672.5 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,103.5 | 6,026.5 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,886.5 | 1,680.5 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,536.0 | 438.5 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,953.0 | 5,691.5 | 3.51× faster |
| Output reuse: less | 8 × 3, float64 | 669.8 | 190.9 | 3.51× faster |
| ix  | 1,024 elements | 1,886.1 | 537.4 | 3.51× faster |
| trace | 1 × 3 | 1,018.4 | 289.9 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 911.7 | 259.4 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,427.5 | 3,816.5 | 3.52× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,622.0 | 6,118.5 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,074.5 | 3,131.5 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,512.0 | 427.0 | 3.54× faster |
| Output reuse: equal | 8 × 3, float64 | 674.5 | 190.3 | 3.54× faster |
| intp | scalar 1,024 | 289.1 | 81.4 | 3.55× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 906.5 | 255.0 | 3.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 742.9 | 208.9 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,579.0 | 444.0 | 3.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,684.5 | 1,597.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,473.0 | 3,218.5 | 3.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,447.8 | 686.6 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,181.5 | 3,690.0 | 3.57× faster |
| intp | scalar 3 | 288.7 | 80.8 | 3.57× faster |
| ix  | 3 elements | 1,859.1 | 519.8 | 3.58× faster |
| int64 | scalar 3 | 289.4 | 80.9 | 3.58× faster |
| int64 | scalar 1,024 | 289.4 | 80.9 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,427.0 | 3,190.5 | 3.58× faster |
| linspace: retstep=True | 512 samples | 5,146.6 | 1,436.8 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,829.5 | 1,625.5 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,637.5 | 7,700.5 | 3.59× faster |
| in-place bitwise xor | 1,024 elements | 1,202.0 | 334.5 | 3.59× faster |
| hstack | 1,024 elements | 1,992.4 | 553.0 | 3.60× faster |
| Output reuse: cos | 512 × 3, float64 | 10,705.1 | 2,969.7 | 3.60× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,303.2 | 916.1 | 3.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,602.6 | 998.9 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,613.0 | 1,276.5 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,454.5 | 3,718.0 | 3.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,620.0 | 1,824.5 | 3.63× faster |
| Output reuse: greater | 8 × 3, float64 | 686.9 | 189.3 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,118.0 | 6,087.5 | 3.63× faster |
| linspace: endpoint=False | 512 samples | 4,581.7 | 1,260.3 | 3.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,523.0 | 418.5 | 3.64× faster |
| rad2deg | 1,024 elements | 1,754.1 | 477.8 | 3.67× faster |
| degrees | 1,024 elements | 1,754.8 | 477.9 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,701.5 | 3,447.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,938.5 | 2,964.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,713.0 | 1,275.0 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,270.5 | 343.0 | 3.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 691.1 | 186.2 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,114.5 | 568.0 | 3.72× faster |
| Output reuse: greater equal | 8 × 3, float64 | 703.7 | 188.8 | 3.73× faster |
| cos | 1,024 elements | 7,578.4 | 2,030.3 | 3.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,758.5 | 5,827.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,749.0 | 2,877.5 | 3.74× faster |
| in-place left shift | 1,024 elements | 1,289.0 | 345.0 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,844.5 | 3,436.0 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,703.5 | 1,258.0 | 3.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,679.5 | 980.9 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,851.0 | 3,425.5 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 568.9 | 151.4 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,847.0 | 1,289.0 | 3.76× faster |
| identity | 2 × 2 | 1,429.5 | 379.9 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 833.6 | 221.5 | 3.76× faster |
| in-place power | 3 elements | 543.0 | 144.0 | 3.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,511.0 | 399.0 | 3.79× faster |
| Output reuse: sin | 512 × 3, float64 | 10,441.2 | 2,756.8 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,847.5 | 3,387.5 | 3.79× faster |
| stack | 3 elements | 1,820.5 | 479.9 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,491.5 | 392.5 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,469.0 | 386.5 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,304.0 | 343.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 924.2 | 242.7 | 3.81× faster |
| expand dims | 3 elements | 1,246.0 | 326.5 | 3.82× faster |
| ravel multi index | 3 elements | 1,014.9 | 265.7 | 3.82× faster |
| interp | 3 elements | 2,487.6 | 650.4 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,196.5 | 1,357.5 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,008.5 | 1,045.0 | 3.84× faster |
| fabs | 1,024 elements | 1,759.5 | 457.3 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,174.0 | 1,083.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,228.0 | 1,349.5 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,024.0 | 1,037.5 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,618.5 | 675.0 | 3.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,638.4 | 421.1 | 3.89× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,130.2 | 290.4 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,865.0 | 1,762.5 | 3.90× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,179.8 | 302.2 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 893.8 | 228.4 | 3.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,875.5 | 1,497.5 | 3.92× faster |
| Output reuse: tan | 512 × 3, float64 | 11,248.0 | 2,865.7 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 888.6 | 226.1 | 3.93× faster |
| expand dims | 1,024 elements | 1,282.7 | 326.2 | 3.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,988.0 | 3,300.3 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,669.3 | 423.4 | 3.94× faster |
| outer | 1,024 elements | 12,194.2 | 3,091.3 | 3.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,486.5 | 627.5 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,069.0 | 1,279.0 | 3.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,384.0 | 601.5 | 3.96× faster |
| tan | 1,024 elements | 8,248.1 | 2,076.8 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,253.0 | 1,068.5 | 3.98× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,526.5 | 634.5 | 3.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,471.0 | 620.5 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 875.2 | 219.3 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,485.0 | 622.5 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,092.0 | 1,519.0 | 4.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,481.5 | 618.5 | 4.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,880.7 | 717.7 | 4.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 602.0 | 4.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,518.0 | 627.0 | 4.02× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,792.5 | 1,441.5 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,487.7 | 2,360.9 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,931.5 | 1,475.0 | 4.02× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,494.5 | 620.0 | 4.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,579.5 | 640.5 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,232.5 | 1,298.5 | 4.03× faster |
| 2D vector addition | indexed row, tuple as right operand | 884.9 | 219.3 | 4.04× faster |
| meshgrid | two 32-element vectors | 11,719.2 | 2,902.7 | 4.04× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,392.5 | 592.5 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,411.5 | 596.5 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 874.8 | 216.3 | 4.04× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,595.5 | 641.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,593.5 | 1,379.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,357.5 | 581.0 | 4.06× faster |
| identity | 32 × 32 | 1,800.4 | 443.5 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 885.3 | 218.0 | 4.06× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,608.0 | 641.5 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 878.5 | 215.7 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 887.3 | 217.7 | 4.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,591.0 | 635.5 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,677.3 | 2,369.6 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,432.0 | 595.0 | 4.09× faster |
| broadcast shapes | 3 elements | 1,104.1 | 270.1 | 4.09× faster |
| determinant | 32 × 32 | 9,724.8 | 2,378.8 | 4.09× faster |
| 3D vector addition | indexed row, tuple as right operand | 903.8 | 221.0 | 4.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,762.5 | 674.5 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,373.0 | 578.0 | 4.11× faster |
| linalg.det | 32 × 32 | 9,732.2 | 2,370.4 | 4.11× faster |
| clip | 1,024 elements | 2,340.2 | 569.7 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,585.5 | 628.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,562.5 | 622.0 | 4.12× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 871.4 | 211.5 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,674.0 | 649.0 | 4.12× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,622.0 | 393.5 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,533.0 | 614.5 | 4.12× faster |
| full like | 3 elements | 879.5 | 212.7 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,291.5 | 1,279.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,208.0 | 533.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,433.0 | 587.5 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 884.6 | 213.6 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,347.5 | 566.5 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,577.0 | 621.0 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,349.0 | 565.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,489.0 | 598.0 | 4.16× faster |
| broadcast shapes | 1,024 elements | 1,122.2 | 269.6 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,459.5 | 590.5 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,164.8 | 279.6 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,450.5 | 588.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,690.5 | 644.5 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,297.5 | 1,267.5 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,456.0 | 1,301.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,559.0 | 609.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,232.5 | 1,245.0 | 4.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,430.5 | 577.5 | 4.21× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,311.0 | 311.0 | 4.22× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,502.0 | 356.0 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,269.8 | 537.9 | 4.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,587.5 | 1,323.0 | 4.22× faster |
| positive | 1,024 elements | 833.7 | 197.4 | 4.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,504.5 | 592.0 | 4.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,597.0 | 613.5 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,391.5 | 562.5 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,490.5 | 1,291.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,554.5 | 600.5 | 4.25× faster |
| full | 3 elements | 710.7 | 167.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,081.5 | 1,194.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,601.5 | 611.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,557.5 | 600.5 | 4.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,362.0 | 1,256.0 | 4.27× faster |
| amin | 1,024 elements | 1,538.5 | 359.7 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,664.5 | 622.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,492.0 | 581.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,574.5 | 600.0 | 4.29× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,883.4 | 2,069.7 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,402.5 | 558.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.5 | 609.5 | 4.31× faster |
| repeat | 3 elements | 849.3 | 197.1 | 4.31× faster |
| amax | 1,024 elements | 1,536.2 | 355.9 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,437.5 | 563.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,444.0 | 565.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,697.5 | 623.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,433.5 | 562.0 | 4.33× faster |
| Output reuse: std | 512 × 3, float64 | 29,203.0 | 6,739.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,536.0 | 584.0 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,723.0 | 627.0 | 4.34× faster |
| Array method: any | 1,024 elements | 1,380.0 | 316.7 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,484.0 | 570.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,537.0 | 582.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,496.5 | 572.0 | 4.36× faster |
| broadcast to | 3 elements | 2,117.0 | 484.5 | 4.37× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,831.0 | 6,574.0 | 4.39× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,836.9 | 418.8 | 4.39× faster |
| Output reuse: mean | 512 × 3, float64 | 11,348.7 | 2,585.3 | 4.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,724.0 | 620.5 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,376.5 | 541.0 | 4.39× faster |
| broadcast to | 1,024 elements | 2,124.8 | 483.4 | 4.40× faster |
| vecdot | 3 elements | 690.1 | 156.8 | 4.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,573.0 | 584.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,544.5 | 1,258.0 | 4.41× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,859.2 | 421.6 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,444.0 | 554.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,388.0 | 541.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,608.0 | 590.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,478.0 | 560.0 | 4.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,843.0 | 642.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,607.5 | 588.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,401.5 | 541.5 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,612.5 | 588.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,258.5 | 1,183.5 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,693.0 | 605.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,670.5 | 600.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,397.0 | 1,209.5 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,709.5 | 607.0 | 4.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,815.6 | 630.2 | 4.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,120.2 | 5,844.3 | 4.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,833.3 | 633.7 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,636.0 | 589.5 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,526.5 | 565.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,351.5 | 1,195.0 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,736.5 | 1,056.5 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,410.0 | 537.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,433.0 | 1,211.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,758.0 | 614.0 | 4.49× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,753.4 | 1,948.4 | 4.49× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,471.5 | 6,552.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,451.5 | 545.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,414.0 | 536.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,824.0 | 1,071.0 | 4.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,198.2 | 6,477.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,929.5 | 1,093.5 | 4.51× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,510.0 | 556.5 | 4.51× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,877.5 | 637.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,637.0 | 1,247.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,519.5 | 557.0 | 4.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,392.3 | 749.6 | 4.53× faster |
| Arguments: std correction | 512 × 3, float64 | 29,408.5 | 6,495.8 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,496.0 | 1,434.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,296.5 | 1,169.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,388.5 | 527.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,631.0 | 580.5 | 4.53× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,137.4 | 1,132.4 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,491.0 | 549.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,477.5 | 545.0 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,615.5 | 573.5 | 4.56× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,816.4 | 6,535.4 | 4.56× faster |
| Array method: sum | 3 elements | 552.8 | 120.9 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,415.5 | 528.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,297.0 | 501.5 | 4.58× faster |
| Output reuse: var | 512 × 3, float64 | 28,191.4 | 6,117.3 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,449.5 | 314.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,493.0 | 540.0 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,484.3 | 1,620.5 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,706.5 | 585.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,569.0 | 555.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,671.5 | 577.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,013.0 | 1,082.0 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,428.5 | 524.0 | 4.63× faster |
| 2D vector addition | existing row, tuple as right operand | 698.5 | 150.7 | 4.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,788.5 | 1,031.5 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,579.5 | 555.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,499.5 | 537.5 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,516.5 | 541.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,447.5 | 526.0 | 4.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,558.2 | 764.5 | 4.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 33,586.3 | 7,210.4 | 4.66× faster |
| ravel multi index | 1,024 elements | 6,887.0 | 1,477.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 544.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 972.5 | 208.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,726.5 | 583.0 | 4.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 685.6 | 146.5 | 4.68× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,311.5 | 493.0 | 4.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,374.8 | 719.6 | 4.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,496.0 | 532.0 | 4.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,714.5 | 578.5 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,385.5 | 508.0 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 921.0 | 196.0 | 4.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 703.5 | 149.7 | 4.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,840.9 | 391.4 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,399.5 | 510.0 | 4.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,496.0 | 317.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,594.5 | 550.0 | 4.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,218.0 | 1,104.8 | 4.72× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,667.5 | 564.2 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,673.0 | 565.0 | 4.73× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,934.2 | 2,099.1 | 4.73× faster |
| 2D vector addition | existing row, tuple as left operand | 707.6 | 149.5 | 4.73× faster |
| where | 3 elements | 797.8 | 168.5 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,586.0 | 544.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,515.5 | 528.5 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,613.5 | 548.5 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,994.5 | 1,255.5 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,717.0 | 569.0 | 4.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,020.0 | 5,234.0 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,661.5 | 556.5 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 706.2 | 147.5 | 4.79× faster |
| Arguments: var correction | 512 × 3, float64 | 28,421.1 | 5,935.4 | 4.79× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,764.6 | 6,006.4 | 4.79× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,407.2 | 5,930.7 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,434.5 | 508.0 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,482.5 | 518.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,256.5 | 1,096.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,766.0 | 994.0 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,391.0 | 498.0 | 4.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,545.5 | 530.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,598.5 | 541.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,411.5 | 501.5 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,473.0 | 514.0 | 4.81× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 936.0 | 194.5 | 4.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,387.0 | 702.6 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 698.1 | 144.7 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,699.5 | 558.0 | 4.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,394.0 | 287.5 | 4.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 705.5 | 145.5 | 4.85× faster |
| matmul | 3 elements | 802.1 | 165.1 | 4.86× faster |
| outer | 3 elements | 1,694.7 | 348.7 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 687.9 | 141.2 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,579.0 | 529.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,588.5 | 530.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,574.0 | 527.5 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,607.0 | 534.0 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 725.8 | 148.4 | 4.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,620.0 | 535.5 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,114.5 | 1,045.0 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 736.7 | 150.3 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,585.5 | 527.0 | 4.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,936.9 | 802.1 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,655.5 | 539.5 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,506.0 | 509.0 | 4.92× faster |
| 3D vector addition | existing row, tuple as left operand | 742.8 | 150.6 | 4.93× faster |
| array | 1,024 elements | 29,971.6 | 6,068.9 | 4.94× faster |
| unique: return index | 512 elements | 14,612.4 | 2,955.9 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,622.5 | 529.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,960.5 | 1,000.5 | 4.96× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,457.5 | 495.5 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,803.1 | 564.4 | 4.97× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,678.8 | 538.3 | 4.98× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,045.5 | 210.0 | 4.98× faster |
| array split | 1,024 elements | 5,811.5 | 1,167.2 | 4.98× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,026.5 | 205.5 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 741.9 | 148.4 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,654.5 | 530.5 | 5.00× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,350.2 | 1,868.6 | 5.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,017.0 | 203.1 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,425.5 | 284.5 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 737.4 | 146.9 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,612.5 | 519.0 | 5.03× faster |
| split | 1,024 elements | 6,406.7 | 1,269.1 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,639.5 | 522.5 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,306.4 | 1,049.6 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,645.0 | 523.0 | 5.06× faster |
| zeros like: dtype=bool | 8 elements | 1,041.1 | 205.8 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,472.0 | 488.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,487.5 | 490.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,605.0 | 512.5 | 5.08× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,332.0 | 262.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 726.0 | 142.8 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,251.0 | 246.0 | 5.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,712.0 | 533.0 | 5.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 746.3 | 146.4 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,679.0 | 524.5 | 5.11× faster |
| meshgrid | two 3-element vectors | 10,420.1 | 2,036.3 | 5.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 746.2 | 145.7 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,240.0 | 241.5 | 5.13× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,241.5 | 241.5 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,446.5 | 474.5 | 5.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,492.5 | 1,258.0 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,529.0 | 489.5 | 5.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,299.0 | 7,992.5 | 5.17× faster |
| array split | 3 elements | 5,062.1 | 974.6 | 5.19× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,083.5 | 208.5 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,256.5 | 241.5 | 5.20× faster |
| around | 3 elements | 961.3 | 184.5 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,925.0 | 945.0 | 5.21× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,215.5 | 233.0 | 5.22× faster |
| Array method: all | 3 elements | 990.7 | 189.6 | 5.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,386.4 | 265.3 | 5.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,485.0 | 472.5 | 5.26× faster |
| interp.unordered | 1,024 elements | 62,233.6 | 11,825.3 | 5.26× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,356.0 | 4,625.0 | 5.27× faster |
| arctan2 | 1,024 elements | 16,652.5 | 3,159.9 | 5.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,559.0 | 485.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,640.5 | 499.5 | 5.29× faster |
| split | 3 elements | 5,686.1 | 1,072.5 | 5.30× faster |
| linspace | 1,024 elements | 5,285.4 | 996.9 | 5.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,606.5 | 490.0 | 5.32× faster |
| std | 1,024 elements | 13,777.8 | 2,583.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,266.0 | 237.0 | 5.34× faster |
| sinh | 1,024 elements | 13,906.4 | 2,594.4 | 5.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,629.5 | 490.0 | 5.37× faster |
| searchsorted | 3 elements | 895.4 | 166.7 | 5.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,722.3 | 502.7 | 5.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,279.0 | 235.0 | 5.44× faster |
| Array method: mean | 1,024 elements | 2,328.0 | 427.1 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 1,105.2 | 201.1 | 5.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,416.5 | 255.0 | 5.55× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 234.0 | 5.56× faster |
| zeros like: dtype=float | 8 elements | 1,052.4 | 189.2 | 5.56× faster |
| zeros like: dtype=int | 8 elements | 1,050.4 | 188.7 | 5.57× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,879.0 | 7,316.0 | 5.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,745.5 | 1,563.6 | 5.59× faster |
| integer operator.matmul | 3 elements, int64 | 783.7 | 140.1 | 5.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,117.7 | 735.2 | 5.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,463.6 | 439.3 | 5.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,314.0 | 233.0 | 5.64× faster |
| argmax | 3 elements | 892.3 | 156.1 | 5.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,090.9 | 3,670.0 | 5.75× faster |
| zeros like: dtype=float | 512 elements | 1,276.1 | 222.0 | 5.75× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,662.6 | 11,701.9 | 5.78× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,175.7 | 891.2 | 5.81× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,216.9 | 11,717.3 | 5.82× faster |
| zeros like: dtype=int | 512 elements | 1,284.5 | 219.8 | 5.84× faster |
| Arguments: interp period | 8 elements | 9,623.2 | 1,640.8 | 5.86× faster |
| argsort | 3 elements, non-monotonic | 1,174.0 | 199.8 | 5.88× faster |
| interp.periodic | 3 elements | 9,043.6 | 1,534.4 | 5.89× faster |
| isclose | 1,024 elements | 16,630.4 | 2,801.5 | 5.94× faster |
| hstack | 3 elements | 1,195.4 | 201.2 | 5.94× faster |
| in-place bitwise or | 3 elements | 983.0 | 165.0 | 5.96× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,402.8 | 3,905.5 | 5.99× faster |
| argmin | 3 elements | 915.6 | 152.7 | 6.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,918.5 | 480.3 | 6.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,030.2 | 989.4 | 6.09× faster |
| operator.matmul | 3 elements | 798.8 | 130.9 | 6.10× faster |
| tile | 1,024 elements | 2,783.5 | 453.4 | 6.14× faster |
| 2D vector cross product | pre-existing rows | 444.4 | 72.3 | 6.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,524.5 | 9,954.5 | 6.18× faster |
| inner | 3 elements | 919.5 | 147.3 | 6.24× faster |
| Array method: mean | 3 elements | 1,888.9 | 302.3 | 6.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,009.1 | 639.9 | 6.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,696.3 | 3,279.6 | 6.31× faster |
| sum | 1,024 elements | 1,607.5 | 252.4 | 6.37× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,623.6 | 9,803.5 | 6.39× faster |
| ptp | 3 elements | 1,965.9 | 307.1 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,589.8 | 402.7 | 6.43× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,935.9 | 1,995.2 | 6.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,938.5 | 606.0 | 6.50× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,269.9 | 349.2 | 6.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,854.5 | 591.5 | 6.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,890.5 | 591.5 | 6.58× faster |
| ones like | 3 elements | 1,071.5 | 162.4 | 6.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,834.1 | 273.3 | 6.71× faster |
| in-place bitwise xor | 3 elements | 954.5 | 141.5 | 6.75× faster |
| random.uniform | 3 elements | 1,651.3 | 244.7 | 6.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,638.0 | 1,716.0 | 6.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,287.1 | 631.2 | 6.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,119.1 | 605.9 | 6.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,908.4 | 5,419.4 | 6.81× faster |
| in-place bitwise and | 3 elements | 960.5 | 141.0 | 6.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,680.9 | 245.8 | 6.84× faster |
| round | 3 elements | 905.1 | 131.8 | 6.87× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,718.1 | 247.6 | 6.94× faster |
| Output reuse: all | 512 × 3, float64 | 8,596.4 | 1,234.8 | 6.96× faster |
| Output reuse: sum | 8 × 3, float64 | 1,884.1 | 270.0 | 6.98× faster |
| in-place right shift | 3 elements | 1,003.0 | 143.5 | 6.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,394.5 | 342.0 | 7.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,066.0 | 1,290.1 | 7.03× faster |
| in-place left shift | 3 elements | 1,021.5 | 144.0 | 7.09× faster |
| zeros like | 1,024 elements | 1,249.6 | 176.0 | 7.10× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,244.6 | 594.5 | 7.14× faster |
| cumsum | 3 elements | 1,289.1 | 180.4 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,092.5 | 432.5 | 7.15× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,535.5 | 354.0 | 7.16× faster |
| indices | 2 × 2 | 2,365.4 | 328.5 | 7.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,826.2 | 253.0 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 5,606.8 | 773.4 | 7.25× faster |
| allclose | 1,024 elements | 18,841.6 | 2,595.1 | 7.26× faster |
| nansum | 1,024 elements, finite/NaN | 7,352.0 | 1,004.2 | 7.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,631.0 | 359.0 | 7.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,893.6 | 2,702.4 | 7.36× faster |
| diagflat | 32 elements | 4,148.7 | 563.4 | 7.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 333.5 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,681.5 | 363.0 | 7.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,521.2 | 204.1 | 7.45× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,320.9 | 176.5 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,490.0 | 331.5 | 7.51× faster |
| ones | 3 elements | 790.4 | 105.0 | 7.53× faster |
| isneginf | 3 elements | 1,272.0 | 168.5 | 7.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,432.5 | 320.5 | 7.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,516.5 | 331.5 | 7.59× faster |
| Output reuse: prod | 8 × 3, float64 | 1,848.2 | 241.6 | 7.65× faster |
| dot | 3 elements | 541.8 | 70.8 | 7.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,529.0 | 327.5 | 7.72× faster |
| clip | 3 elements | 1,746.8 | 224.4 | 7.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,629.1 | 593.6 | 7.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,566.0 | 328.5 | 7.81× faster |
| 3D vector dot product | pre-existing rows | 545.9 | 69.6 | 7.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,445.5 | 311.5 | 7.85× faster |
| linalg.det | 3 × 3 | 2,376.7 | 301.8 | 7.88× faster |
| 2D vector dot product | pre-existing rows | 548.4 | 69.2 | 7.92× faster |
| take | 3 elements | 2,325.8 | 293.0 | 7.94× faster |
| Output reuse: amin | 8 × 3, float64 | 2,138.1 | 268.7 | 7.96× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,692.4 | 211.7 | 7.99× faster |
| diagflat | 3 elements | 3,705.8 | 463.0 | 8.00× faster |
| determinant | 3 × 3 | 2,356.1 | 294.2 | 8.01× faster |
| Output reuse: amax | 8 × 3, float64 | 2,116.5 | 263.8 | 8.02× faster |
| Output reuse: all | 8 × 3, float64 | 1,941.1 | 241.1 | 8.05× faster |
| mean | 1,024 elements | 2,521.0 | 312.6 | 8.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,348.2 | 3,989.1 | 8.11× faster |
| zeros like | 3 elements | 941.5 | 116.0 | 8.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,654.0 | 326.5 | 8.13× faster |
| any | 3 elements | 1,739.9 | 211.7 | 8.22× faster |
| Output reuse: amin | 512 × 3, float64 | 18,956.8 | 2,302.1 | 8.23× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,524.0 | 3,323.5 | 8.28× faster |
| Arguments: unique options | 512 elements | 32,008.5 | 3,856.1 | 8.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,931.7 | 232.7 | 8.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,665.5 | 1,882.0 | 8.32× faster |
| Output reuse: amax | 512 × 3, float64 | 18,972.8 | 2,270.5 | 8.36× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,485.6 | 176.8 | 8.40× faster |
| prod | 3 elements | 1,327.6 | 157.9 | 8.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,488.5 | 295.5 | 8.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,590.0 | 305.5 | 8.48× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,985.7 | 2,344.6 | 8.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,741.2 | 553.8 | 8.56× faster |
| unique: return index | 8 elements | 4,801.3 | 556.9 | 8.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,468.5 | 285.5 | 8.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,053.0 | 1,739.0 | 8.66× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,515.5 | 3,401.5 | 8.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,435.5 | 1,764.0 | 8.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,944.7 | 563.3 | 8.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,424.5 | 1,752.0 | 8.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,469.5 | 1,739.0 | 8.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,661.1 | 186.5 | 8.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,786.1 | 530.1 | 9.03× faster |
| linspace: dtype=float64 | 8 samples | 4,723.6 | 523.1 | 9.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,402.0 | 2,219.0 | 9.19× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,817.0 | 197.4 | 9.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,263.2 | 2,197.7 | 9.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,084.3 | 2,281.7 | 9.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,406.0 | 1,666.5 | 9.24× faster |
| 3D vector squared length | pre-existing rows | 599.1 | 64.6 | 9.27× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,671.0 | 179.3 | 9.32× faster |
| squared length | 3 elements | 604.6 | 64.8 | 9.33× faster |
| 2D vector squared length | pre-existing rows | 607.4 | 64.8 | 9.37× faster |
| linspace: dtype=bool | 8 samples | 5,185.5 | 549.9 | 9.43× faster |
| cumprod | 3 elements | 1,283.1 | 134.7 | 9.53× faster |
| isposinf | 3 elements | 1,594.4 | 167.0 | 9.55× faster |
| Output reuse: prod | 512 × 3, float64 | 8,661.5 | 885.9 | 9.78× faster |
| any | 1,024 elements | 2,082.8 | 212.0 | 9.82× faster |
| linspace: endpoint=False | 8 samples | 3,875.3 | 382.0 | 10.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,877.9 | 184.2 | 10.19× faster |
| Output reuse: any | 512 × 3, float64 | 7,585.2 | 734.1 | 10.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,016.6 | 194.7 | 10.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,862.5 | 271.0 | 10.56× faster |
| linspace: retstep=True | 8 samples | 4,458.9 | 420.8 | 10.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,914.9 | 269.6 | 10.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,821.7 | 256.9 | 10.98× faster |
| amin | 3 elements | 1,306.5 | 118.5 | 11.03× faster |
| sum | 3 elements | 1,362.5 | 123.1 | 11.07× faster |
| amax | 3 elements | 1,325.9 | 118.2 | 11.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,873.0 | 343.7 | 11.27× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,948.8 | 346.2 | 11.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,828.6 | 5,260.5 | 11.56× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,882.8 | 5,231.0 | 11.64× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,844.0 | 2,470.5 | 11.68× faster |
| mean | 3 elements | 2,169.8 | 185.0 | 11.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,687.3 | 5,209.3 | 11.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,081.4 | 5,304.7 | 11.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,331.0 | 1,033.5 | 11.93× faster |
| nansum | 3 elements, finite/NaN | 3,581.7 | 299.2 | 11.97× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,390.2 | 5,283.4 | 12.00× faster |
| tile | 3 elements | 2,286.9 | 190.3 | 12.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,824.5 | 5,246.4 | 12.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,116.0 | 990.5 | 12.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,097.4 | 1,313.8 | 12.25× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,904.4 | 5,214.3 | 12.26× faster |
| all | 3 elements | 1,695.3 | 138.0 | 12.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,450.5 | 2,194.5 | 12.51× faster |
| roll | 1,024 elements | 6,151.5 | 486.6 | 12.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,555.4 | 21,543.2 | 12.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,465.5 | 985.0 | 12.66× faster |
| argwhere | 3 elements | 1,844.5 | 143.6 | 12.84× faster |
| distance | 3 elements | 1,598.6 | 123.3 | 12.97× faster |
| unique: axis=0, return counts | 512 × 2 | 195,409.3 | 15,062.1 | 12.97× faster |
| linalg.norm | 3 elements | 1,040.5 | 79.4 | 13.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,497.0 | 941.0 | 13.28× faster |
| 2D vector length (norm) | pre-existing rows | 1,043.8 | 78.4 | 13.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,926.1 | 4,629.0 | 13.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,370.0 | 998.5 | 13.39× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,857.4 | 4,617.5 | 13.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,347.1 | 4,571.0 | 13.42× faster |
| 3D vector length (norm) | pre-existing rows | 1,065.8 | 79.4 | 13.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,378.5 | 990.0 | 13.51× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,025.1 | 4,571.1 | 13.57× faster |
| 3D vector distance | pre-existing rows | 1,599.1 | 117.2 | 13.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,986.1 | 217.6 | 13.72× faster |
| unique: axis=0, return index | 512 × 2 | 205,517.6 | 14,968.9 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,346.5 | 952.5 | 14.01× faster |
| Output reuse: mean | 8 × 3, float64 | 3,829.7 | 272.8 | 14.04× faster |
| 3D vector squared distance | pre-existing rows | 1,054.9 | 75.1 | 14.05× faster |
| 2D vector distance | pre-existing rows | 1,629.3 | 115.7 | 14.08× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,525.7 | 5,204.5 | 14.13× faster |
| squared distance | 3 elements | 1,061.3 | 74.8 | 14.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,464.0 | 941.0 | 14.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,918.0 | 343.0 | 14.34× faster |
| 2D vector squared distance | pre-existing rows | 1,088.1 | 73.7 | 14.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,710.0 | 319.0 | 14.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,604.0 | 15,532.5 | 14.78× faster |
| random.randint | 3 elements | 4,246.1 | 284.2 | 14.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,909.4 | 3,928.1 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,001.0 | 784.0 | 15.31× faster |
| normalize | 3 elements | 1,813.1 | 117.8 | 15.39× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,620.4 | 169.6 | 15.45× faster |
| roll | 3 elements | 5,691.4 | 366.9 | 15.51× faster |
| unravel index | 1,024 elements | 19,069.5 | 1,226.6 | 15.55× faster |
| 3D vector normalization | pre-existing rows | 1,843.7 | 118.5 | 15.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,714.5 | 741.0 | 15.81× faster |
| 2D vector normalization | pre-existing rows | 1,852.9 | 116.9 | 15.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,835.0 | 743.0 | 15.93× faster |
| Output reuse: var | 8 × 3, float64 | 9,452.4 | 587.8 | 16.08× faster |
| linspace | 3 elements | 4,052.6 | 248.1 | 16.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,633.5 | 769.5 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,706.0 | 709.0 | 16.51× faster |
| nanmin | 3 elements, finite/NaN | 2,300.1 | 138.9 | 16.56× faster |
| nanmax | 3 elements, finite/NaN | 2,385.7 | 142.1 | 16.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,736.5 | 753.0 | 16.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,243.8 | 190.3 | 17.05× faster |
| Output reuse: std | 8 × 3, float64 | 9,965.2 | 565.3 | 17.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,689.0 | 259.8 | 18.05× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,805.7 | 815.0 | 18.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,791.0 | 703.5 | 18.18× faster |
| unique: return counts | 8 elements | 8,876.6 | 487.5 | 18.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,857.5 | 705.0 | 18.24× faster |
| Arguments: unique equal nan | 8 elements | 8,722.2 | 454.6 | 19.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,884.0 | 527.0 | 20.65× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,111.8 | 482.6 | 20.95× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,196.2 | 2,772.3 | 20.99× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,237.4 | 2,761.3 | 21.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,211.5 | 520.5 | 21.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,698.0 | 490.0 | 21.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,388.8 | 2,659.9 | 22.33× faster |
| Arguments: var correction | 8 × 3, float64 | 9,863.1 | 441.5 | 22.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,486.8 | 465.5 | 22.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,078.5 | 479.0 | 23.13× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,470.3 | 792.1 | 23.32× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,886.4 | 417.7 | 23.67× faster |
| Arguments: std correction | 8 × 3, float64 | 10,194.7 | 430.5 | 23.68× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,725.0 | 527.0 | 24.15× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,261.8 | 424.7 | 24.16× faster |
| Arguments: unique options | 8 elements | 18,193.8 | 751.9 | 24.20× faster |
| isclose | 3 elements | 13,196.6 | 499.4 | 26.42× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,453.0 | 545.5 | 26.49× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,668.0 | 546.5 | 26.84× faster |
| unique | 3 elements | 7,476.0 | 264.3 | 28.29× faster |
| Array protocol: contains | 3 int64 elements | 2,243.4 | 68.8 | 32.61× faster |
| std | 3 elements | 9,507.1 | 277.1 | 34.31× faster |
| unique with inverse indices | 8 elements, int64, reversed | 22,304.0 | 557.0 | 40.04× faster |
| allclose | 3 elements | 15,073.7 | 351.7 | 42.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,982.0 | 858.3 | 48.91× faster |
| unique: axis=0, return index | 8 × 2 | 32,667.8 | 643.4 | 50.77× faster |
| unique: axis=0, return counts | 8 × 2 | 39,049.7 | 665.9 | 58.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,260.4 | 867.5 | 59.09× faster |
| 3D vector cross product | pre-existing rows | 14,563.8 | 124.7 | 116.79× faster |
| cross | 3 elements | 14,806.4 | 126.2 | 117.32× faster |
| Array protocol: repr | 3 int64 elements | 19,364.0 | 100.1 | 193.45× faster |
| coplanar | 4 points | 19,998.7 | 69.0 | 289.84× faster |
| coplanar | 1,024 points | 1,169,176.6 | 2,325.0 | 502.87× faster |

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
