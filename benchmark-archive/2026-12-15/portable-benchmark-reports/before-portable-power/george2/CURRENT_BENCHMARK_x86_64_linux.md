# nvarray full benchmark (x86_64, linux)

**2026-12-15 11:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1902/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 759.2 | 2,871.5 | 3.78× slower |
| rint **NumPy wins** | 1,024 elements | 631.4 | 1,978.4 | 3.13× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 767.0 | 2,241.0 | 2.92× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 772.4 | 2,226.2 | 2.88× slower |
| ceil **NumPy wins** | 1,024 elements | 583.7 | 1,643.9 | 2.82× slower |
| floor **NumPy wins** | 1,024 elements | 597.0 | 1,653.7 | 2.77× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 769.1 | 2,040.8 | 2.65× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,382.0 | 3,296.3 | 2.39× slower |
| trunc **NumPy wins** | 1,024 elements | 672.9 | 1,443.3 | 2.14× slower |
| right shift **NumPy wins** | 1,024 elements | 837.3 | 1,722.1 | 2.06× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 850.7 | 1,705.2 | 2.00× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,209.5 | 12,439.4 | 2.00× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,905.0 | 12,536.2 | 1.59× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,821.7 | 6,035.2 | 1.58× slower |
| power **NumPy wins** | 1,024 elements | 16,869.8 | 25,995.6 | 1.54× slower |
| pow **NumPy wins** | 1,024 elements | 16,889.6 | 25,997.8 | 1.54× slower |
| divide **NumPy wins** | 1,024 elements | 938.6 | 1,442.6 | 1.54× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 771.5 | 1,184.5 | 1.54× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,077.3 | 38,496.8 | 1.54× slower |
| true divide **NumPy wins** | 1,024 elements | 943.4 | 1,443.4 | 1.53× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 774.9 | 1,171.2 | 1.51× slower |
| round **NumPy wins** | 1,024 elements | 1,253.8 | 1,889.6 | 1.51× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,808.5 | 26,354.0 | 1.48× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,995.0 | 26,362.5 | 1.46× slower |
| count nonzero **NumPy wins** | 1,024 elements | 782.6 | 1,104.4 | 1.41× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,237.8 | 12,849.0 | 1.39× slower |
| around **NumPy wins** | 1,024 elements | 1,422.7 | 1,946.8 | 1.37× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 946.0 | 1,231.5 | 1.30× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,141.5 | 2,777.5 | 1.30× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,206.7 | 7,995.6 | 1.29× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,650.2 | 4,578.4 | 1.25× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,656.7 | 4,580.6 | 1.25× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 770.8 | 964.0 | 1.25× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,778.0 | 2,211.0 | 1.24× slower |
| arctan **NumPy wins** | 1,024 elements | 6,254.7 | 7,738.5 | 1.24× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,097.4 | 14,947.8 | 1.24× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 782.0 | 965.6 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,089.5 | 7,505.5 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,140.5 | 7,534.5 | 1.23× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 770.2 | 937.8 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,487.1 | 1,787.5 | 1.20× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,896.1 | 10,556.4 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,541.5 | 21,864.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,458.5 | 21,664.0 | 1.17× slower |
| isfinite **NumPy wins** | 1,024 elements | 612.5 | 718.7 | 1.17× slower |
| left shift **NumPy wins** | 1,024 elements | 680.2 | 798.1 | 1.17× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,631.9 | 15,991.2 | 1.17× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,383.3 | 1,614.2 | 1.17× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,734.5 | 19,500.5 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,738.0 | 19,498.0 | 1.16× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,043.7 | 2,366.3 | 1.16× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 580.5 | 665.6 | 1.15× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,599.9 | 25,696.4 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,037.5 | 19,196.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,035.0 | 19,015.0 | 1.12× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,023.5 | 21,009.0 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 603.6 | 665.1 | 1.10× slower |
| unique **NumPy wins** | 1,024 elements | 10,088.6 | 11,105.7 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,099.5 | 21,025.0 | 1.10× slower |
| vecdot **NumPy wins** | 1,024 elements | 851.4 | 936.7 | 1.10× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 675.8 | 739.6 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,868.0 | 19,522.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,857.5 | 19,488.5 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,764.0 | 21,534.5 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,162.3 | 68,658.0 | 1.09× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,489.5 | 20,044.5 | 1.08× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 607.8 | 658.2 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,825.0 | 21,454.5 | 1.08× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,552.4 | 10,303.9 | 1.08× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,714.0 | 20,033.0 | 1.07× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,386.9 | 1,480.8 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,060.6 | 1,130.8 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,449.8 | 68,675.4 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.7 | 87.9 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 87.9 | 1.06× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,416.0 | 2,557.2 | 1.06× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 942.5 | 995.5 | 1.06× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 638.0 | 673.0 | 1.05× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 750.5 | 790.3 | 1.05× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 639.2 | 672.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 87.5 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,848.6 | 15,540.7 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,317.5 | 19,122.5 | 1.04× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 601.4 | 627.1 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,320.5 | 19,027.0 | 1.04× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,828.7 | 9,146.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 85.2 | 1.03× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 638.6 | 658.8 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 648.1 | 664.8 | 1.03× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 650.7 | 667.1 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 655.1 | 668.1 | 1.02× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 654.4 | 664.9 | 1.02× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 71,648.8 | 71,976.5 | 1.00× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 597.3 | 598.4 | 1.00× slower |
| log **NumPy wins** | 1,024 elements | 6,082.5 | 6,090.7 | 1.00× slower |
| integer abs | 1,024 elements, int64 | 627.0 | 626.8 | 1.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,695.7 | 68,645.7 | 1.00× faster |
| remainder | 1,024 elements | 8,416.3 | 8,344.6 | 1.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 779.9 | 772.9 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,168.0 | 17,008.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.7 | 47.2 | 1.01× faster |
| mod | 1,024 elements | 8,437.5 | 8,333.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.3 | 46.7 | 1.01× faster |
| integer operator.less | 1,024 elements, int64 | 677.3 | 659.9 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,638.5 | 17,090.5 | 1.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,219.9 | 67,017.6 | 1.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 681.4 | 659.7 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 9,798.7 | 9,475.0 | 1.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 627.6 | 606.6 | 1.03× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.5 | 134.5 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 685.6 | 658.9 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 214.3 | 205.2 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 688.7 | 658.5 | 1.05× faster |
| power | 3 elements | 413.7 | 394.9 | 1.05× faster |
| pow | 3 elements | 413.8 | 394.9 | 1.05× faster |
| Output reuse: power | 8 × 3, float64 | 987.5 | 938.2 | 1.05× faster |
| floor divide | 1,024 elements | 9,063.7 | 8,600.5 | 1.05× faster |
| isinf | 1,024 elements | 585.8 | 552.3 | 1.06× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 889.0 | 838.0 | 1.06× faster |
| linalg.norm | 1,024 elements | 1,133.1 | 1,067.3 | 1.06× faster |
| integer operator.absolute | 1,024 elements, int64 | 661.4 | 621.2 | 1.06× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,312.0 | 1,231.0 | 1.07× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,227.8 | 2,087.3 | 1.07× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.2 | 163.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,750.3 | 12,763.5 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,630.5 | 59,753.7 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,691.4 | 2,485.3 | 1.08× faster |
| normalize | 1,024 elements | 2,627.7 | 2,423.9 | 1.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,302.6 | 2,120.9 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,114.0 | 1,023.5 | 1.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,807.0 | 3,497.0 | 1.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,300.0 | 4,859.0 | 1.09× faster |
| Array method: tolist | 3 elements | 124.8 | 113.7 | 1.10× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,929.0 | 22,679.0 | 1.10× faster |
| in-place mod | 1,024 elements | 9,060.0 | 8,234.0 | 1.10× faster |
| Output reuse: arctan | 8 × 3, float64 | 509.0 | 462.1 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,411.0 | 7,626.8 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,450.4 | 7,644.7 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,622.5 | 3,270.5 | 1.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,646.0 | 1,485.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 287.2 | 259.1 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,434.0 | 16,595.8 | 1.11× faster |
| Output reuse: square | 512 × 3, float64 | 770.5 | 691.5 | 1.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,275.5 | 4,729.0 | 1.12× faster |
| Output reuse: log | 8 × 3, float64 | 501.7 | 449.6 | 1.12× faster |
| add | 1,024 elements | 634.5 | 567.0 | 1.12× faster |
| Output reuse: arcsin | 8 × 3, float64 | 526.1 | 469.5 | 1.12× faster |
| log1p | 1,024 elements | 8,369.5 | 7,436.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 239.8 | 212.2 | 1.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,314.5 | 22,384.5 | 1.13× faster |
| arctan2 | 1,024 elements | 16,634.4 | 14,680.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 888.5 | 782.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.1 | 121.2 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.0 | 119.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 119.1 | 1.15× faster |
| Array method: transpose | 3 elements | 238.4 | 208.1 | 1.15× faster |
| bincount | 1,024 elements | 1,287.7 | 1,123.8 | 1.15× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,020.5 | 889.5 | 1.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,872.0 | 17,318.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.0 | 121.1 | 1.15× faster |
| square | 1,024 elements | 635.3 | 553.3 | 1.15× faster |
| logical and | 1,024 elements | 1,600.0 | 1,390.3 | 1.15× faster |
| mod | 3 elements | 390.2 | 338.9 | 1.15× faster |
| remainder | 3 elements | 389.7 | 337.5 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 399.9 | 345.7 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,108.5 | 18,163.5 | 1.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,837.1 | 11,029.6 | 1.16× faster |
| less | 1,024 elements | 530.2 | 454.0 | 1.17× faster |
| less equal | 1,024 elements | 532.8 | 456.1 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 967.0 | 827.0 | 1.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,184.0 | 2,722.5 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.7 | 1,350.5 | 1.17× faster |
| not equal | 1,024 elements | 530.1 | 452.7 | 1.17× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.5 | 480.1 | 1.18× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,778.9 | 9,113.8 | 1.18× faster |
| signbit | 1,024 elements | 538.2 | 454.2 | 1.18× faster |
| trunc | 3 elements | 372.2 | 313.7 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,627.0 | 18,218.5 | 1.19× faster |
| divmod | 1,024 elements | 10,200.4 | 8,591.4 | 1.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,696.0 | 4,791.5 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,366.5 | 3,670.0 | 1.19× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.6 | 324.7 | 1.19× faster |
| bitwise and | 1,024 elements | 645.7 | 541.7 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,693.0 | 3,091.5 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,933.0 | 14,155.5 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,047.7 | 8,372.1 | 1.20× faster |
| log2 | 1,024 elements | 7,412.1 | 6,176.0 | 1.20× faster |
| greater equal | 1,024 elements | 548.3 | 456.0 | 1.20× faster |
| fmax | 1,024 elements | 784.6 | 652.4 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.2 | 89.0 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,126.6 | 8,406.6 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,816.0 | 3,165.5 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,887.5 | 3,221.5 | 1.21× faster |
| interp | 1,024 elements | 7,369.2 | 6,092.1 | 1.21× faster |
| Output reuse: exp | 8 × 3, float64 | 500.1 | 413.3 | 1.21× faster |
| fmin | 1,024 elements | 796.2 | 657.2 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.6 | 441.8 | 1.21× faster |
| maximum | 1,024 elements | 704.1 | 580.5 | 1.21× faster |
| logical xor | 1,024 elements | 1,588.0 | 1,306.5 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,406.5 | 1,156.3 | 1.22× faster |
| square | 3 elements | 370.2 | 303.9 | 1.22× faster |
| fmin.different | 1,024 elements | 734.6 | 603.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 986.5 | 808.5 | 1.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,778.5 | 4,732.5 | 1.22× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,060.8 | 864.8 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,917.5 | 3,187.0 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 384.7 | 311.9 | 1.23× faster |
| minimum | 1,024 elements | 707.1 | 572.9 | 1.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,264.2 | 1,023.2 | 1.24× faster |
| exp | 1,024 elements | 5,994.5 | 4,844.7 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,419.0 | 14,045.0 | 1.24× faster |
| equal | 1,024 elements | 570.8 | 459.0 | 1.24× faster |
| isnan | 1,024 elements | 572.1 | 458.4 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,016.3 | 812.3 | 1.25× faster |
| take | 1,024 elements | 2,277.9 | 1,818.5 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,663.5 | 2,917.5 | 1.26× faster |
| Array method: astype | 1,024 elements | 807.9 | 641.5 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,133.6 | 2,483.0 | 1.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.2 | 468.8 | 1.26× faster |
| greater | 1,024 elements | 575.1 | 455.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,501.9 | 9,836.6 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,291.0 | 45,860.5 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,505.0 | 9,828.3 | 1.27× faster |
| floor divide | 3 elements | 403.2 | 316.4 | 1.27× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 685.3 | 534.9 | 1.28× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,236.6 | 1,745.7 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,337.3 | 50,942.8 | 1.28× faster |
| Output reuse: exp | 512 × 3, float64 | 8,635.9 | 6,696.7 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,777.5 | 2,913.5 | 1.30× faster |
| multiply | 1,024 elements | 772.3 | 594.5 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.5 | 3,513.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,492.5 | 6,526.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,474.2 | 9,572.9 | 1.30× faster |
| random.randint | 1,024 elements | 11,419.6 | 8,755.3 | 1.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,453.5 | 16,443.0 | 1.30× faster |
| arccos | 1,024 elements | 6,334.2 | 4,850.7 | 1.31× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 525.0 | 400.5 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 549.8 | 418.3 | 1.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,606.0 | 16,429.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 206.8 | 156.9 | 1.32× faster |
| integer true divide | 1,024 elements, int64 | 2,366.8 | 1,795.6 | 1.32× faster |
| integer divide | 1,024 elements, int64 | 2,373.2 | 1,795.9 | 1.32× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,242.0 | 939.5 | 1.32× faster |
| Output reuse: divide | 512 × 3, float64 | 1,443.4 | 1,089.8 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,289.6 | 973.5 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,429.5 | 2,582.0 | 1.33× faster |
| Output reuse: isfinite | 512 × 3, float64 | 680.1 | 511.8 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,941.0 | 2,960.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,867.5 | 6,652.0 | 1.33× faster |
| sqrt | 1,024 elements | 1,146.5 | 856.5 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,812.2 | 1,352.4 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,478.0 | 2,586.0 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.1 | 116.8 | 1.35× faster |
| arctan | 3 elements | 375.1 | 278.8 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,327.0 | 986.0 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,720.1 | 1,272.3 | 1.35× faster |
| Output reuse: floor divide | 8 × 3, float64 | 796.2 | 587.2 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.8 | 115.6 | 1.36× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,021.5 | 13,240.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,858.5 | 2,824.5 | 1.37× faster |
| Output reuse: subtract | 512 × 3, float64 | 955.4 | 695.0 | 1.37× faster |
| sign | 1,024 elements | 1,172.5 | 851.4 | 1.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 376.0 | 270.9 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,516.0 | 6,134.0 | 1.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,474.3 | 1,782.2 | 1.39× faster |
| squeeze | 1 × 3 | 281.3 | 202.4 | 1.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,726.5 | 19,860.0 | 1.40× faster |
| hypot | 1,024 elements | 9,157.6 | 6,549.5 | 1.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,171.1 | 835.8 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,077.0 | 2,900.5 | 1.41× faster |
| random.seed | seed value | 1,372.4 | 976.2 | 1.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,568.5 | 2,530.5 | 1.41× faster |
| log10 | 1,024 elements | 9,408.2 | 6,669.5 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,731.0 | 6,176.5 | 1.41× faster |
| repeat | 1,024 elements | 2,830.3 | 2,002.0 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,417.5 | 1,002.1 | 1.41× faster |
| Array method: ravel | 3 elements | 138.1 | 97.5 | 1.42× faster |
| expm1 | 1,024 elements | 7,462.1 | 5,264.9 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,023.0 | 2,837.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,703.7 | 1,199.5 | 1.42× faster |
| Array method: ravel | 1,024 elements | 138.1 | 97.2 | 1.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 772.7 | 543.4 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,741.0 | 2,630.5 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,241.5 | 19,847.5 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,094.0 | 3,577.9 | 1.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,671.0 | 3,280.1 | 1.42× faster |
| Arguments: take clip | 8 × 3, float64 | 989.0 | 692.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,341.1 | 5,827.3 | 1.43× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,566.0 | 8,076.8 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,344.6 | 5,818.2 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,845.5 | 11,731.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,449.5 | 1,007.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,545.0 | 3,155.5 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,177.6 | 817.3 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 242.6 | 168.2 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,010.0 | 14,559.5 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,237.5 | 2,929.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,966.0 | 4,812.5 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,015.0 | 2,081.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,984.5 | 2,748.0 | 1.45× faster |
| iterable | 3 elements | 124.0 | 85.3 | 1.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,253.2 | 861.6 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,136.0 | 6,280.5 | 1.45× faster |
| frombuffer.writable | 3 elements | 242.9 | 166.9 | 1.46× faster |
| nonzero | 1,024 elements | 2,939.4 | 2,019.7 | 1.46× faster |
| float64 | scalar 1,024 | 132.1 | 90.7 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,661.0 | 2,510.5 | 1.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,643.7 | 9,336.4 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,065.0 | 6,202.5 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,925.0 | 14,309.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,976.0 | 4,769.5 | 1.46× faster |
| float64 | scalar 3 | 132.4 | 90.5 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,067.5 | 15,080.5 | 1.46× faster |
| integer multiply | 1,024 elements, int64 | 775.5 | 529.9 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,794.5 | 14,187.5 | 1.47× faster |
| iterable | 1,024 elements | 124.8 | 85.1 | 1.47× faster |
| subtract | 1,024 elements | 780.9 | 530.9 | 1.47× faster |
| Array method: reshape | 3 elements | 206.3 | 140.1 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.5 | 959.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,715.0 | 3,200.5 | 1.47× faster |
| sqrt out | 512 elements | 779.2 | 528.7 | 1.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,101.6 | 747.3 | 1.47× faster |
| interp.periodic | 1,024 elements | 38,206.3 | 25,874.0 | 1.48× faster |
| integer negative | 1,024 elements, int64 | 504.2 | 341.4 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,651.0 | 14,653.5 | 1.48× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 938.6 | 633.7 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,124.0 | 2,108.0 | 1.48× faster |
| fromiter | 1,024 elements | 20,034.9 | 13,510.2 | 1.48× faster |
| atleast 1d | 3 elements | 243.9 | 164.0 | 1.49× faster |
| atleast 1d | 1,024 elements | 243.4 | 163.6 | 1.49× faster |
| Arguments: fromiter count | 512 Python integers | 10,394.5 | 6,984.8 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,804.5 | 3,223.0 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,255.5 | 842.0 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,507.5 | 1,009.5 | 1.49× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,522.2 | 2,348.9 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,804.5 | 2,521.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,650.5 | 3,082.0 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,461.0 | 968.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,814.5 | 3,185.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,741.5 | 3,137.0 | 1.51× faster |
| frombuffer | 1,024 elements | 250.0 | 165.2 | 1.51× faster |
| frombuffer | 3 elements | 249.7 | 164.9 | 1.51× faster |
| Output reuse: invert | 512 × 3, int64 | 666.8 | 440.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,443.0 | 14,809.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,901.5 | 2,574.0 | 1.52× faster |
| integer operator.multiply | 1,024 elements, int64 | 802.9 | 529.0 | 1.52× faster |
| concatenate | 1,024 elements | 1,019.5 | 671.6 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 702.6 | 462.1 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,843.0 | 14,355.0 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 933.0 | 1.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,551.2 | 16,731.5 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,471.5 | 12,065.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,455.0 | 14,629.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,506.0 | 11,402.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.0 | 925.5 | 1.54× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 759.5 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 919.0 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,716.4 | 16,660.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,864.0 | 2,493.5 | 1.55× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 564.0 | 363.0 | 1.55× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,812.8 | 2,450.9 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,414.0 | 11,816.5 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 767.6 | 492.4 | 1.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 991.1 | 634.1 | 1.56× faster |
| concatenate | 3 elements | 580.8 | 370.7 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 467.5 | 298.3 | 1.57× faster |
| flip | 1,024 elements | 410.1 | 261.6 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.1 | 298.6 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,949.5 | 2,512.0 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 957.3 | 608.6 | 1.57× faster |
| flip | 3 elements | 412.3 | 262.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,476.0 | 936.0 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,283.1 | 2,079.5 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,710.4 | 16,870.8 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 401.4 | 253.5 | 1.58× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,415.5 | 893.5 | 1.58× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.5 | 745.0 | 1.58× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,169.0 | 737.5 | 1.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,567.5 | 988.5 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,557.5 | 12,276.5 | 1.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,552.0 | 973.5 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,904.5 | 11,845.0 | 1.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,069.7 | 668.9 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.5 | 741.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,920.5 | 2,449.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,613.0 | 1,004.5 | 1.61× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,106.7 | 1,308.1 | 1.61× faster |
| flatnonzero | 1,024 elements | 3,403.1 | 2,110.7 | 1.61× faster |
| zeros | 3 elements | 169.6 | 105.0 | 1.62× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,388.8 | 3,330.5 | 1.62× faster |
| Arguments: fromiter count | 8 Python integers | 689.9 | 426.3 | 1.62× faster |
| Output reuse: multiply | 512 × 3, float64 | 962.3 | 594.4 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,342.0 | 828.5 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,501.0 | 12,033.5 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,106.0 | 11,786.0 | 1.62× faster |
| arange | 1,024 elements | 668.7 | 412.3 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.5 | 756.5 | 1.62× faster |
| nvarray | 3 elements | 169.6 | 104.3 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.0 | 921.5 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,264.0 | 776.0 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.5 | 745.0 | 1.63× faster |
| integer operator.subtract | 1,024 elements, int64 | 695.3 | 426.3 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.0 | 917.5 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 917.5 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,870.0 | 15,807.5 | 1.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,080.3 | 659.5 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 768.5 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 678.5 | 414.1 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.6 | 238.2 | 1.64× faster |
| empty | 3 elements | 167.6 | 102.2 | 1.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,670.5 | 2,235.5 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.0 | 719.0 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 2,414.9 | 1,463.6 | 1.65× faster |
| integer add | 1,024 elements, int64 | 673.8 | 407.8 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 861.7 | 521.4 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,165.5 | 15,814.5 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.0 | 771.5 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,960.5 | 16,178.5 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,644.0 | 986.0 | 1.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,745.5 | 2,245.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.0 | 771.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 741.4 | 443.3 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,485.5 | 16,431.5 | 1.67× faster |
| integer operator.add | 1,024 elements, int64 | 702.5 | 419.8 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,183.0 | 4,889.5 | 1.67× faster |
| indices | 32 × 32 | 3,161.4 | 1,883.5 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.5 | 781.0 | 1.68× faster |
| logical or | 1,024 elements | 1,602.2 | 953.9 | 1.68× faster |
| in-place floor divide | 1,024 elements | 1,947.0 | 1,157.5 | 1.68× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,358.5 | 807.5 | 1.68× faster |
| ndim | 3 elements | 179.8 | 106.8 | 1.68× faster |
| ndim | 1,024 elements | 179.1 | 106.3 | 1.68× faster |
| diagonal | 1 × 3 | 605.6 | 359.4 | 1.69× faster |
| in-place power | 1,024 elements | 808.0 | 479.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,570.0 | 5,074.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.0 | 712.0 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,580.5 | 933.0 | 1.69× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,115.2 | 657.1 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.9 | 460.1 | 1.70× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 396.0 | 233.0 | 1.70× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 405.5 | 238.5 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,251.5 | 736.0 | 1.70× faster |
| copysign | 1,024 elements | 1,258.3 | 739.9 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.0 | 741.5 | 1.70× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 424.5 | 249.0 | 1.70× faster |
| fromiter | 3 elements | 531.3 | 310.9 | 1.71× faster |
| where(condition): 1d | 8 elements | 371.7 | 217.1 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,873.0 | 2,842.0 | 1.71× faster |
| diagonal | 32 × 32 | 615.3 | 358.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.5 | 664.5 | 1.72× faster |
| Output reuse: divide | 8 × 3, float64 | 592.1 | 344.1 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,167.5 | 4,744.5 | 1.72× faster |
| integer operator.negative | 1,024 elements, int64 | 546.8 | 316.7 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,953.0 | 2,868.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 434.4 | 251.5 | 1.73× faster |
| array | 3 elements | 319.3 | 184.8 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,802.5 | 2,776.5 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 744.0 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.5 | 755.5 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.0 | 725.0 | 1.74× faster |
| var | 1,024 elements | 10,525.1 | 6,059.5 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,097.5 | 2,358.5 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,916.5 | 2,248.0 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.0 | 726.5 | 1.74× faster |
| copysign | 3 elements | 402.5 | 230.8 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,613.5 | 924.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,267.0 | 723.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,765.5 | 5,002.5 | 1.75× faster |
| fmax | 3 elements | 428.9 | 244.4 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,971.0 | 14,227.0 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,293.0 | 736.5 | 1.76× faster |
| Array method: min | 1,024 elements | 703.3 | 400.6 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,858.5 | 2,197.5 | 1.76× faster |
| Array method: max | 1,024 elements | 716.8 | 407.3 | 1.76× faster |
| fmin | 3 elements | 429.0 | 243.6 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,590.0 | 902.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,975.0 | 2,823.5 | 1.76× faster |
| empty like | 3 elements | 279.8 | 158.5 | 1.77× faster |
| nvarray | 1,024 elements | 292.0 | 165.4 | 1.77× faster |
| add | 3 elements | 370.1 | 209.6 | 1.77× faster |
| zeros | 1,024 elements | 320.9 | 181.5 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,055.0 | 2,293.0 | 1.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,105.7 | 624.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,909.0 | 2,770.0 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 393.0 | 221.5 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 400.5 | 225.5 | 1.78× faster |
| negative | 1,024 elements | 531.8 | 299.4 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,261.5 | 1,835.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.5 | 736.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.5 | 720.5 | 1.78× faster |
| abs | 1,024 elements | 592.1 | 332.4 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,115.5 | 14,089.0 | 1.78× faster |
| size | 3 elements | 217.2 | 121.7 | 1.78× faster |
| multiply | 3 elements | 370.2 | 207.2 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,181.0 | 1,780.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,948.0 | 14,502.0 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,085.5 | 2,281.0 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 373.7 | 208.5 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,052.0 | 2,258.5 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,261.0 | 14,633.0 | 1.79× faster |
| Arguments: bincount weights | 8 elements | 498.8 | 277.8 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 2,540.5 | 1,414.6 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,899.6 | 1,614.5 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 528.2 | 294.0 | 1.80× faster |
| size | 1,024 elements | 217.8 | 121.2 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,058.5 | 588.0 | 1.80× faster |
| subtract | 3 elements | 368.9 | 204.9 | 1.80× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,202.0 | 1,223.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,067.5 | 2,259.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,249.0 | 693.5 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.5 | 711.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.7 | 243.5 | 1.80× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,405.2 | 779.7 | 1.80× faster |
| invert | 1,024 elements | 540.7 | 299.8 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,705.5 | 3,716.0 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,837.0 | 13,188.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,204.0 | 1,772.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,153.0 | 2,291.5 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,248.5 | 10,068.0 | 1.81× faster |
| fabs | 3 elements | 361.5 | 199.4 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,225.5 | 12,810.5 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 620.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,096.5 | 2,811.0 | 1.81× faster |
| Output reuse: take | 8 × 3, float64 | 1,544.1 | 851.2 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,777.0 | 1,530.5 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,906.5 | 10,413.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,785.5 | 10,345.0 | 1.82× faster |
| var | 3 elements | 8,731.3 | 4,801.6 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,540.0 | 3,593.5 | 1.82× faster |
| Output reuse: stack | 512 × 3, float64 | 7,104.1 | 3,900.3 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 593.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,880.5 | 1,580.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,158.0 | 9,957.0 | 1.82× faster |
| atleast 2d | 3 elements | 466.2 | 255.6 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,286.5 | 705.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,548.0 | 4,682.5 | 1.83× faster |
| bitwise not | 1,024 elements | 546.1 | 299.0 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.7 | 239.9 | 1.83× faster |
| bitwise invert | 1,024 elements | 547.3 | 299.2 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,618.5 | 2,520.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,027.5 | 2,742.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,394.5 | 12,759.5 | 1.83× faster |
| atleast 2d | 1,024 elements | 466.3 | 254.2 | 1.83× faster |
| expm1 | 3 elements | 376.1 | 204.8 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 398.1 | 216.7 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,058.5 | 576.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,053.5 | 2,203.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,719.5 | 2,563.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,713.5 | 2,559.0 | 1.84× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,846.5 | 1,002.0 | 1.84× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,400.6 | 759.9 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,225.5 | 2,292.5 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,051.5 | 570.0 | 1.84× faster |
| Arguments: tobytes order | 512 × 3, float64 | 943.9 | 511.6 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,936.5 | 2,131.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,433.5 | 2,399.5 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 696.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,249.5 | 2,299.0 | 1.85× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,986.5 | 2,156.5 | 1.85× faster |
| sinh | 1,024 elements | 13,917.0 | 7,512.4 | 1.85× faster |
| column stack | 1,024 elements | 2,629.7 | 1,419.5 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,266.0 | 2,301.0 | 1.85× faster |
| Array method: all | 1,024 elements | 1,266.2 | 682.7 | 1.85× faster |
| bincount | 3 elements | 356.5 | 192.2 | 1.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,020.5 | 2,701.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,216.0 | 2,268.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,765.5 | 2,561.5 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,090.0 | 2,735.5 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,009.0 | 542.0 | 1.86× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,905.5 | 11,766.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,837.0 | 2,591.0 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.2 | 203.1 | 1.87× faster |
| Array method: copy | 3 elements | 241.7 | 129.1 | 1.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,064.5 | 568.5 | 1.87× faster |
| bitwise or | 1,024 elements | 687.2 | 366.8 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,826.5 | 2,037.5 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,413.5 | 12,996.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,130.0 | 600.5 | 1.88× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,902.2 | 14,281.4 | 1.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,004.0 | 1,063.4 | 1.88× faster |
| empty | 1,024 elements | 217.5 | 115.4 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,882.0 | 2,589.5 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.5 | 573.5 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,254.5 | 1,725.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.0 | 2,015.0 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,188.0 | 1,158.0 | 1.89× faster |
| Output reuse: add | 8 × 3, float64 | 603.6 | 319.2 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,957.0 | 3,148.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,759.5 | 4,626.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,421.5 | 2,334.5 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,659.0 | 875.5 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,748.0 | 21,487.0 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,588.5 | 2,418.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.0 | 561.5 | 1.90× faster |
| Array method: flatten | 3 elements | 246.8 | 129.9 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.5 | 576.5 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,682.0 | 884.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,283.0 | 2,250.0 | 1.90× faster |
| exp | 3 elements | 373.1 | 196.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,074.0 | 564.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 697.9 | 366.2 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,513.5 | 2,893.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,298.5 | 2,253.5 | 1.91× faster |
| log1p | 3 elements | 380.4 | 199.4 | 1.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 697.9 | 365.6 | 1.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 603.8 | 316.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 694.2 | 363.3 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,464.0 | 2,335.5 | 1.91× faster |
| arcsin | 3 elements | 374.9 | 196.1 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,172.5 | 2,704.5 | 1.91× faster |
| log | 3 elements | 372.1 | 194.4 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,979.0 | 3,119.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 689.8 | 359.6 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,458.0 | 2,321.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,797.5 | 2,497.0 | 1.92× faster |
| sinh | 3 elements | 395.2 | 205.2 | 1.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,542.5 | 3,397.0 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,272.5 | 660.0 | 1.93× faster |
| Output reuse: multiply | 8 × 3, float64 | 603.5 | 313.0 | 1.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.5 | 581.0 | 1.93× faster |
| log2 | 3 elements | 376.0 | 194.9 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,347.5 | 2,768.5 | 1.93× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,297.5 | 1,707.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,966.0 | 2,567.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,284.5 | 4,798.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,686.5 | 2,937.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,931.0 | 2,546.5 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,244.5 | 21,289.5 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 286.6 | 147.9 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,118.0 | 1,608.5 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,063.5 | 548.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,448.0 | 2,809.5 | 1.94× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 433.5 | 223.5 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,286.5 | 663.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,752.0 | 1,418.0 | 1.94× faster |
| logical xor | 3 elements | 370.5 | 190.9 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,925.5 | 2,534.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,860.5 | 2,496.0 | 1.95× faster |
| log10 | 3 elements | 382.1 | 196.2 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,365.5 | 701.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,676.5 | 860.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,291.0 | 4,763.5 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,797.5 | 2,455.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,108.5 | 1,590.5 | 1.95× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,295.5 | 662.5 | 1.96× faster |
| rint | 3 elements | 361.6 | 184.7 | 1.96× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,102.0 | 562.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,758.5 | 3,448.0 | 1.96× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,849.0 | 11,136.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,960.5 | 2,525.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,662.0 | 11,533.5 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,821.5 | 2,961.0 | 1.97× faster |
| fmin.different | 3 elements | 393.8 | 199.9 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,151.0 | 2,107.0 | 1.97× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,088.5 | 10,684.6 | 1.97× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,975.0 | 1,000.5 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,354.5 | 686.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,179.5 | 2,623.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,841.0 | 11,058.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 399.9 | 202.4 | 1.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,798.0 | 1,414.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.9 | 202.1 | 1.98× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,023.5 | 517.0 | 1.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,212.5 | 2,124.0 | 1.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.5 | 567.5 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,369.5 | 10,760.5 | 1.99× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,303.0 | 1,662.5 | 1.99× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.5 | 194.5 | 1.99× faster |
| operator.xor | 1,024 elements | 708.2 | 356.3 | 1.99× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 721.4 | 362.9 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,322.0 | 2,173.5 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,680.5 | 2,352.0 | 1.99× faster |
| Output reuse: floor | 8 × 3, float64 | 385.7 | 193.8 | 1.99× faster |
| 2D vector addition | pre-existing rows | 399.8 | 200.8 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,649.5 | 11,374.0 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 398.8 | 200.2 | 1.99× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,045.5 | 524.5 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,339.0 | 671.5 | 1.99× faster |
| divide | 3 elements | 357.2 | 179.1 | 1.99× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,398.1 | 2,704.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 400.0 | 200.2 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 397.7 | 199.0 | 2.00× faster |
| rad2deg | 3 elements | 330.2 | 165.2 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,357.0 | 1,679.5 | 2.00× faster |
| true divide | 3 elements | 357.4 | 178.6 | 2.00× faster |
| degrees | 3 elements | 329.6 | 164.7 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,331.0 | 1,663.5 | 2.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,946.3 | 1,968.9 | 2.00× faster |
| absolute | 1,024 elements | 591.9 | 295.2 | 2.01× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,216.5 | 606.5 | 2.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 550.0 | 2.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.5 | 556.0 | 2.01× faster |
| deg2rad | 3 elements | 328.7 | 163.4 | 2.01× faster |
| integer operator.invert | 1,024 elements, int64 | 586.7 | 291.6 | 2.01× faster |
| radians | 3 elements | 328.5 | 163.0 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,486.0 | 2,718.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,450.0 | 10,627.5 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,568.0 | 776.5 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,458.1 | 721.7 | 2.02× faster |
| cumprod | 1,024 elements | 5,138.2 | 2,542.9 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,566.0 | 775.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,287.5 | 11,023.5 | 2.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 532.5 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,644.5 | 2,293.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,103.5 | 10,912.0 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,351.5 | 666.5 | 2.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.0 | 537.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,403.5 | 1,675.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,557.0 | 3,718.0 | 2.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.5 | 534.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,412.0 | 1,677.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,263.0 | 10,922.5 | 2.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.5 | 532.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,440.5 | 3,642.0 | 2.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,794.5 | 5,768.9 | 2.04× faster |
| logical or | 3 elements | 386.0 | 188.7 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,759.5 | 860.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,176.5 | 2,529.0 | 2.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.5 | 529.5 | 2.05× faster |
| array split | 1,024 elements | 5,694.3 | 2,778.6 | 2.05× faster |
| arcsinh | 3 elements | 402.6 | 196.3 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,253.5 | 1,586.0 | 2.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,014.7 | 1,952.8 | 2.06× faster |
| operator.divmod | 3 elements | 983.7 | 478.3 | 2.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.5 | 536.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,390.5 | 1,641.0 | 2.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.5 | 529.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,908.5 | 1,403.5 | 2.07× faster |
| prod | 1,024 elements | 2,374.8 | 1,145.7 | 2.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.0 | 602.5 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,441.7 | 695.0 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 535.0 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,190.0 | 573.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,587.0 | 2,205.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,569.0 | 2,195.5 | 2.08× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.0 | 590.5 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,614.4 | 2,696.8 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,340.0 | 2,562.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,161.5 | 1,516.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,357.0 | 2,566.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,480.0 | 5,974.4 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,180.5 | 1,521.5 | 2.09× faster |
| arange | 3 elements | 354.3 | 169.3 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,640.6 | 7,950.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,049.5 | 1,452.0 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,055.5 | 502.5 | 2.10× faster |
| where(condition): 2d | 8 × 2 | 667.4 | 317.7 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.5 | 594.0 | 2.11× faster |
| empty like | 1,024 elements | 330.1 | 156.7 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,981.0 | 2,364.5 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.5 | 574.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 941.8 | 445.4 | 2.11× faster |
| signbit | 3 elements | 362.7 | 171.5 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,062.5 | 1,919.0 | 2.12× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,015.5 | 951.5 | 2.12× faster |
| arcsinh | 1,024 elements | 16,630.2 | 7,838.6 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.0 | 606.5 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,156.0 | 1,487.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,896.0 | 1,364.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.5 | 570.5 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,333.0 | 1,567.0 | 2.13× faster |
| left shift | 3 elements | 381.0 | 179.1 | 2.13× faster |
| arctan2 | 3 elements | 401.7 | 188.8 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,964.0 | 2,802.5 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,910.0 | 2,767.5 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 394.2 | 184.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,048.5 | 1,425.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 588.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,987.0 | 1,395.5 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,883.0 | 879.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,806.0 | 3,173.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,427.5 | 8,122.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,836.5 | 2,252.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,793.0 | 2,231.0 | 2.15× faster |
| Array method: copy | 1,024 elements | 409.7 | 190.6 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,313.0 | 610.5 | 2.15× faster |
| Output reuse: concatenate | 8 × 3, float64 | 824.0 | 383.1 | 2.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,049.0 | 1,417.5 | 2.15× faster |
| split | 1,024 elements | 6,178.0 | 2,872.0 | 2.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,365.5 | 634.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,944.0 | 1,367.5 | 2.15× faster |
| Array method: astype | 3 elements | 309.2 | 143.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,555.5 | 2,113.0 | 2.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,447.3 | 671.1 | 2.16× faster |
| copy | 3 elements | 424.9 | 196.9 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,817.5 | 2,231.5 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,222.0 | 566.0 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.5 | 614.0 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.0 | 553.5 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,784.5 | 3,137.0 | 2.16× faster |
| argmax | 1,024 elements | 1,131.4 | 522.5 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 712.5 | 329.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 385.1 | 177.6 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,581.5 | 2,112.0 | 2.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,116.5 | 1,436.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 403.5 | 185.8 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 505.5 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,826.5 | 1,759.0 | 2.18× faster |
| unique: return counts | 512 elements | 11,948.8 | 5,491.5 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.5 | 560.0 | 2.18× faster |
| tan | 3 elements | 342.1 | 156.9 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,631.5 | 2,123.5 | 2.18× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 557.5 | 2.18× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.2 | 173.3 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,997.0 | 2,289.0 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.0 | 567.0 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,905.0 | 2,243.5 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,898.0 | 866.0 | 2.19× faster |
| Output reuse: sqrt | 8 × 3, float64 | 374.6 | 170.7 | 2.19× faster |
| squared distance | 1,024 elements | 1,537.0 | 700.3 | 2.19× faster |
| Array method: flatten | 1,024 elements | 415.7 | 189.2 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 497.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,589.5 | 2,084.5 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 703.4 | 319.4 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,915.0 | 1,322.5 | 2.20× faster |
| sin | 3 elements | 341.9 | 155.1 | 2.20× faster |
| isinf | 3 elements | 377.4 | 171.1 | 2.21× faster |
| integer mod | 3 elements, int64 | 391.4 | 177.2 | 2.21× faster |
| isnan | 3 elements | 377.9 | 170.9 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,897.5 | 3,116.5 | 2.21× faster |
| cos | 3 elements | 342.4 | 154.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,735.0 | 1,685.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 706.5 | 318.5 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,390.0 | 626.5 | 2.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,196.5 | 989.5 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 2,227.0 | 2.22× faster |
| searchsorted | 1,024 elements | 13,632.4 | 6,129.8 | 2.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,531.0 | 5,633.0 | 2.22× faster |
| isfinite | 3 elements | 378.9 | 170.3 | 2.22× faster |
| integer power | 1,024 elements, int64 | 2,521.4 | 1,132.3 | 2.23× faster |
| integer less equal | 3 elements, int64 | 366.6 | 164.5 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,256.5 | 1,460.5 | 2.23× faster |
| integer not equal | 3 elements, int64 | 366.0 | 164.1 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,002.5 | 2,240.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,788.5 | 1,694.5 | 2.24× faster |
| integer less | 3 elements, int64 | 366.7 | 164.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,799.0 | 8,394.5 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 724.0 | 323.0 | 2.24× faster |
| Output reuse: tan | 8 × 3, float64 | 547.3 | 244.1 | 2.24× faster |
| sin out | 8 elements | 428.7 | 191.2 | 2.24× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.8 | 175.6 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.0 | 486.0 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 547.0 | 2.25× faster |
| hypot | 3 elements | 376.3 | 167.3 | 2.25× faster |
| array split | 3 elements | 4,900.6 | 2,175.4 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 368.0 | 163.3 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,007.5 | 2,220.5 | 2.26× faster |
| integer equal | 3 elements, int64 | 367.3 | 162.8 | 2.26× faster |
| integer greater | 3 elements, int64 | 367.3 | 162.8 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,844.0 | 8,350.5 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 375.9 | 166.5 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,929.8 | 2,183.4 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,730.0 | 1,652.0 | 2.26× faster |
| right shift | 3 elements | 375.3 | 166.1 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,728.5 | 764.0 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,959.0 | 1,749.5 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,768.0 | 1,663.0 | 2.27× faster |
| isneginf | 1,024 elements | 1,742.2 | 767.6 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,208.0 | 532.0 | 2.27× faster |
| bitwise xor | 3 elements | 375.8 | 165.5 | 2.27× faster |
| sqrt out | 8 elements | 371.5 | 163.6 | 2.27× faster |
| less | 3 elements | 378.8 | 166.6 | 2.27× faster |
| less equal | 3 elements | 377.9 | 166.0 | 2.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,191.7 | 1,401.5 | 2.28× faster |
| arccos | 3 elements | 337.2 | 148.0 | 2.28× faster |
| not equal | 3 elements | 378.1 | 165.9 | 2.28× faster |
| bitwise or | 3 elements | 375.8 | 164.4 | 2.29× faster |
| Output reuse: abs | 8 × 3, float64 | 389.3 | 170.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,974.0 | 2,174.5 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,232.0 | 538.5 | 2.29× faster |
| array equiv | 1,024 elements | 1,919.1 | 838.8 | 2.29× faster |
| diff | 1,024 elements | 2,379.8 | 1,039.7 | 2.29× faster |
| bitwise and | 3 elements | 375.4 | 164.0 | 2.29× faster |
| integer floor divide | 3 elements, int64 | 412.4 | 180.1 | 2.29× faster |
| floor | 3 elements | 338.8 | 147.9 | 2.29× faster |
| equal | 3 elements | 379.1 | 165.2 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,860.5 | 2,118.0 | 2.29× faster |
| where | 1,024 elements | 1,654.5 | 720.9 | 2.30× faster |
| Output reuse: negative | 8 × 3, float64 | 389.6 | 169.7 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.0 | 599.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,964.5 | 2,160.5 | 2.30× faster |
| greater equal | 3 elements | 379.0 | 164.9 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,148.9 | 1,796.6 | 2.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 724.0 | 313.5 | 2.31× faster |
| Output reuse: positive | 8 × 3, float64 | 388.0 | 167.8 | 2.31× faster |
| ceil | 3 elements | 339.8 | 146.9 | 2.31× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 648.5 | 280.0 | 2.32× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 847.9 | 364.8 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.0 | 573.5 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.5 | 1,719.5 | 2.33× faster |
| Output reuse: cos | 8 × 3, float64 | 523.4 | 224.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 808.5 | 347.0 | 2.33× faster |
| copy | 1,024 elements | 647.0 | 277.4 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,989.0 | 2,138.5 | 2.33× faster |
| array equal | 1,024 elements | 1,682.6 | 721.2 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,493.8 | 11,353.5 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.0 | 557.5 | 2.33× faster |
| integer pow | 3 elements, int64 | 386.2 | 165.4 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,373.5 | 2,298.0 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 387.9 | 165.7 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,704.5 | 1,153.5 | 2.34× faster |
| Output reuse: hypot | 8 × 3, float64 | 774.4 | 330.0 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 532.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,034.0 | 2,144.5 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,327.0 | 565.0 | 2.35× faster |
| maximum | 3 elements | 380.7 | 161.9 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,665.5 | 1,132.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 877.0 | 372.5 | 2.35× faster |
| Output reuse: isinf | 8 × 3, float64 | 415.4 | 176.4 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.4 | 169.0 | 2.36× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,519.4 | 1,068.7 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,488.0 | 7,841.5 | 2.36× faster |
| transpose | 16 × 64 | 361.0 | 152.9 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 387.0 | 163.8 | 2.36× faster |
| Output reuse: round | 8 × 3, float64 | 925.5 | 391.4 | 2.36× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,013.0 | 428.0 | 2.37× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,409.5 | 595.5 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,338.5 | 565.5 | 2.37× faster |
| greater | 3 elements | 388.2 | 164.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,851.5 | 1,204.5 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,334.0 | 562.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,227.5 | 11,058.5 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,879.0 | 1,213.0 | 2.37× faster |
| operator.floordiv | 3 elements | 413.5 | 174.2 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,818.5 | 2,028.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,270.5 | 534.5 | 2.38× faster |
| minimum | 3 elements | 382.0 | 160.7 | 2.38× faster |
| split | 3 elements | 5,416.0 | 2,278.2 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,838.0 | 1,192.5 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,421.5 | 2,276.0 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,384.2 | 1,000.1 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,369.5 | 574.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.0 | 2,272.5 | 2.39× faster |
| integer add | 3 elements, int64 | 363.8 | 152.4 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 887.5 | 370.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 832.5 | 347.5 | 2.40× faster |
| integer subtract | 3 elements, int64 | 362.8 | 151.4 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,183.5 | 493.5 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.0 | 556.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 834.5 | 347.5 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,439.0 | 2,264.5 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,427.0 | 2,256.0 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,819.5 | 1,172.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,425.5 | 592.5 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,934.5 | 10,770.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,488.5 | 11,000.0 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.0 | 558.5 | 2.41× faster |
| result type | 3 elements | 183.3 | 76.1 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 911.1 | 378.2 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 168.7 | 2.41× faster |
| unravel index | 3 elements | 780.5 | 323.8 | 2.41× faster |
| result type | 1,024 elements | 183.3 | 75.9 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 645.0 | 267.0 | 2.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,109.5 | 2,115.0 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 751.5 | 311.0 | 2.42× faster |
| integer operator.power | 1,024 elements, int64 | 2,394.3 | 989.3 | 2.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,872.5 | 773.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 834.0 | 344.5 | 2.42× faster |
| Output reuse: sin | 8 × 3, float64 | 547.8 | 225.8 | 2.43× faster |
| linspace: dtype=int64 | 512 samples | 6,825.3 | 2,813.3 | 2.43× faster |
| logical and | 3 elements | 385.5 | 158.8 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,378.5 | 567.0 | 2.43× faster |
| integer multiply | 3 elements, int64 | 370.4 | 152.3 | 2.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 418.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,859.0 | 10,609.5 | 2.44× faster |
| transpose | 1 × 3 | 369.3 | 151.5 | 2.44× faster |
| shape | 3 elements | 204.7 | 83.9 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,246.0 | 509.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 874.5 | 357.5 | 2.45× faster |
| shape | 1,024 elements | 204.8 | 83.7 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 872.0 | 356.0 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,253.5 | 511.5 | 2.45× faster |
| interp.unordered | 3 elements | 776.1 | 316.3 | 2.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,269.0 | 924.1 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 894.0 | 364.0 | 2.46× faster |
| Output reuse: tan | 512 × 3, float64 | 11,271.8 | 4,586.1 | 2.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,422.7 | 984.4 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 386.1 | 156.6 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 672.0 | 272.5 | 2.47× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,298.8 | 526.6 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,814.5 | 1,544.0 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,398.0 | 565.5 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 676.0 | 273.0 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.5 | 533.0 | 2.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,281.5 | 516.5 | 2.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,839.7 | 741.1 | 2.48× faster |
| nonzero | 3 elements | 517.4 | 208.4 | 2.48× faster |
| integer operator.less equal | 3 elements, int64 | 394.2 | 158.7 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 744.0 | 299.5 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 158.6 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 688.5 | 277.0 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,534.5 | 1,823.5 | 2.49× faster |
| integer operator.less | 3 elements, int64 | 394.2 | 158.3 | 2.49× faster |
| integer positive | 3 elements, int64 | 328.6 | 131.9 | 2.49× faster |
| isscalar | 3 elements | 678.9 | 272.3 | 2.49× faster |
| integer operator.greater | 3 elements, int64 | 394.6 | 158.2 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 738.5 | 296.0 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 395.1 | 158.3 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,420.0 | 9,784.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,289.0 | 3,321.0 | 2.50× faster |
| integer power | 3 elements, int64 | 412.9 | 165.4 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,894.0 | 1,559.0 | 2.50× faster |
| reshape | 1,024 elements | 626.6 | 250.7 | 2.50× faster |
| divmod | 3 elements | 958.6 | 383.1 | 2.50× faster |
| invert | 3 elements | 330.2 | 131.9 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 395.2 | 157.6 | 2.51× faster |
| isscalar | 1,024 elements | 679.2 | 270.8 | 2.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,729.5 | 11,435.5 | 2.51× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 397.7 | 158.2 | 2.51× faster |
| bitwise not | 3 elements | 330.1 | 131.2 | 2.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,347.5 | 535.5 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,285.0 | 510.5 | 2.52× faster |
| bitwise invert | 3 elements | 330.4 | 131.2 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,306.0 | 1,709.5 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,271.0 | 3,279.5 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,284.5 | 1,698.0 | 2.52× faster |
| positive | 3 elements | 334.8 | 132.6 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,360.0 | 538.5 | 2.53× faster |
| integer negative | 3 elements, int64 | 334.5 | 132.4 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,836.5 | 1,518.0 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,827.5 | 1,118.5 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 856.0 | 338.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,105.5 | 9,512.0 | 2.53× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,108.5 | 19,754.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,329.5 | 1,705.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 658.0 | 259.0 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,375.0 | 541.0 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 910.0 | 358.0 | 2.54× faster |
| logical not | 3 elements | 336.7 | 132.2 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,428.0 | 560.5 | 2.55× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 791.5 | 310.5 | 2.55× faster |
| sign | 3 elements | 342.3 | 134.1 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.0 | 1,797.5 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,221.0 | 477.0 | 2.56× faster |
| matmul | 1,024 elements | 866.8 | 338.3 | 2.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,467.5 | 19,671.5 | 2.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,580.9 | 1,394.1 | 2.57× faster |
| random.rand | 3 elements | 513.2 | 199.1 | 2.58× faster |
| vstack | 1,024 elements | 2,425.0 | 940.7 | 2.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,194.5 | 10,156.3 | 2.58× faster |
| integer abs | 3 elements, int64 | 330.7 | 128.2 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,342.0 | 520.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,913.5 | 1,516.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,426.5 | 552.5 | 2.58× faster |
| integer maximum | 3 elements, int64 | 372.4 | 144.0 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,306.0 | 505.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,064.0 | 9,299.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,867.0 | 9,219.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 331.9 | 128.1 | 2.59× faster |
| integer operator.bitwise or | 3 elements, int64 | 407.5 | 157.2 | 2.59× faster |
| dot | 1,024 elements | 614.7 | 237.0 | 2.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,873.0 | 7,661.5 | 2.59× faster |
| in-place right shift | 1,024 elements | 1,297.5 | 500.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 1,436.5 | 2.60× faster |
| integer operator.bitwise and | 3 elements, int64 | 407.4 | 156.8 | 2.60× faster |
| integer minimum | 3 elements, int64 | 372.4 | 143.3 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,624.5 | 2,162.0 | 2.60× faster |
| operator.xor | 3 elements | 411.1 | 158.0 | 2.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 685.5 | 263.0 | 2.61× faster |
| interp | 3 elements | 793.5 | 304.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,426.5 | 1,695.0 | 2.61× faster |
| operator.left shift | 3 elements | 409.7 | 156.8 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,672.5 | 1,405.5 | 2.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,695.5 | 10,211.0 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,352.0 | 1,663.0 | 2.62× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,146.1 | 819.8 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,611.5 | 1,759.5 | 2.62× faster |
| round.decimals | 3 elements | 2,321.5 | 885.7 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,446.0 | 2,077.5 | 2.62× faster |
| around.decimals | 3 elements | 2,322.5 | 885.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,339.5 | 2,035.5 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,642.0 | 2,150.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,262.0 | 1,623.5 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,273.5 | 485.0 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.5 | 534.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,933.0 | 1,495.0 | 2.63× faster |
| in-place mod | 3 elements | 862.5 | 327.5 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 473.4 | 179.6 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,406.5 | 533.5 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,440.5 | 546.0 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.0 | 529.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,369.5 | 2,034.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,376.0 | 520.5 | 2.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 394.8 | 149.3 | 2.64× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,031.5 | 1,146.0 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 863.0 | 326.0 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,190.5 | 1,582.0 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,493.0 | 563.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,386.5 | 523.0 | 2.65× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 939.7 | 354.4 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,736.5 | 1,409.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,468.0 | 2,061.0 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,519.0 | 572.0 | 2.66× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 777.0 | 292.5 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,735.0 | 1,406.0 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,433.0 | 1,667.5 | 2.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,361.5 | 1,640.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,075.0 | 404.0 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,271.5 | 477.5 | 2.66× faster |
| frombuffer.offset | 3 elements | 476.5 | 178.4 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,508.0 | 1,684.5 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,594.0 | 2,089.0 | 2.68× faster |
| count nonzero | 3 elements | 268.9 | 100.4 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,619.5 | 2,098.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,134.5 | 1,169.5 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 393.3 | 146.7 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,326.0 | 1,612.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,158.5 | 1,548.0 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.5 | 527.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,482.0 | 1,666.5 | 2.69× faster |
| sort | 3 elements, non-monotonic | 751.3 | 279.1 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,420.5 | 527.5 | 2.69× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 617.7 | 228.9 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,818.5 | 1,412.0 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 726.5 | 268.5 | 2.71× faster |
| sqrt | 3 elements | 327.2 | 120.9 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,241.0 | 1,197.5 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.5 | 480.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,311.0 | 1,589.5 | 2.71× faster |
| operator.right shift | 3 elements | 430.0 | 158.4 | 2.71× faster |
| integer operator.multiply | 3 elements, int64 | 395.5 | 145.6 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,276.5 | 1,206.0 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,454.0 | 535.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,835.0 | 1,411.0 | 2.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,401.5 | 515.0 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,452.5 | 533.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.5 | 1,410.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,183.0 | 1,167.0 | 2.73× faster |
| integer operator.add | 3 elements, int64 | 396.0 | 144.9 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,736.0 | 2,096.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 703.5 | 256.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,649.5 | 1,685.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,782.0 | 2,094.5 | 2.76× faster |
| tan | 1,024 elements | 8,073.1 | 2,916.0 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,829.5 | 1,380.0 | 2.77× faster |
| integer true divide | 3 elements, int64 | 812.1 | 292.5 | 2.78× faster |
| reshape | 3 elements | 643.9 | 231.8 | 2.78× faster |
| sin out | 512 elements | 4,008.9 | 1,441.2 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,401.5 | 503.5 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,389.0 | 499.0 | 2.78× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,676.0 | 7,067.0 | 2.78× faster |
| broadcast arrays | 1,024 elements | 1,047.7 | 376.2 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 348.7 | 125.2 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 343.3 | 123.2 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,472.0 | 2,322.0 | 2.79× faster |
| absolute | 3 elements | 343.5 | 123.2 | 2.79× faster |
| abs | 3 elements | 343.7 | 123.2 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,933.5 | 1,409.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,271.5 | 1,172.0 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 343.2 | 122.9 | 2.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,335.0 | 1,551.5 | 2.79× faster |
| integer divide | 3 elements, int64 | 817.9 | 292.7 | 2.79× faster |
| broadcast arrays | 3 elements | 1,044.2 | 373.6 | 2.79× faster |
| integer operator.invert | 3 elements, int64 | 349.8 | 124.8 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,420.5 | 2,290.5 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,232.4 | 1,152.2 | 2.81× faster |
| fliplr | 3 elements | 347.1 | 123.5 | 2.81× faster |
| Output reuse: minimum | 8 × 3, float64 | 618.6 | 219.9 | 2.81× faster |
| Output reuse: maximum | 8 × 3, float64 | 618.6 | 219.8 | 2.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,482.0 | 526.5 | 2.81× faster |
| in-place bitwise or | 1,024 elements | 1,121.0 | 398.0 | 2.82× faster |
| negative | 3 elements | 344.2 | 122.2 | 2.82× faster |
| stack | 1,024 elements | 2,551.7 | 905.2 | 2.82× faster |
| fliplr | 1,024 elements | 346.8 | 123.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,369.0 | 1,194.0 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 354.7 | 125.7 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 26,687.5 | 9,457.6 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 354.2 | 125.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,442.5 | 2,281.5 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,355.0 | 479.5 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 353.8 | 125.2 | 2.83× faster |
| column stack | 3 elements | 1,662.3 | 588.2 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,357.0 | 1,182.5 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,481.5 | 1,578.5 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,490.5 | 1,578.0 | 2.85× faster |
| Output reuse: sin | 512 × 3, float64 | 10,282.2 | 3,608.3 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,298.5 | 455.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,404.0 | 492.5 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,185.7 | 415.6 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,547.0 | 2,288.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,362.0 | 476.0 | 2.86× faster |
| distance | 1,024 elements | 2,141.2 | 747.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,727.0 | 2,695.5 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,749.0 | 2,697.5 | 2.87× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,312.0 | 5,310.5 | 2.88× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,499.5 | 7,454.0 | 2.88× faster |
| Output reuse: fmin | 8 × 3, float64 | 620.1 | 214.9 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 350.9 | 121.6 | 2.89× faster |
| vstack | 3 elements | 1,787.7 | 618.9 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,376.0 | 476.0 | 2.89× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,240.0 | 428.5 | 2.89× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 621.9 | 214.4 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,135.0 | 4,520.5 | 2.91× faster |
| Output reuse: cos | 512 × 3, float64 | 10,657.5 | 3,666.6 | 2.91× faster |
| isposinf | 1,024 elements | 2,221.7 | 764.3 | 2.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,529.5 | 1,212.0 | 2.91× faster |
| diag | 3 elements | 1,043.1 | 357.1 | 2.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,031.0 | 7,192.0 | 2.92× faster |
| inner | 1,024 elements | 839.3 | 286.9 | 2.93× faster |
| array equiv | 3 elements | 1,533.0 | 523.8 | 2.93× faster |
| in-place floor divide | 3 elements | 936.0 | 319.5 | 2.93× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,902.2 | 4,397.1 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,401.0 | 476.5 | 2.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,363.5 | 463.0 | 2.94× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,394.8 | 3,182.6 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,914.5 | 5,050.5 | 2.95× faster |
| linspace: endpoint=False | 512 samples | 4,580.0 | 1,544.6 | 2.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,859.5 | 625.9 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,980.5 | 2,677.5 | 2.98× faster |
| squared length | 1,024 elements | 685.9 | 230.1 | 2.98× faster |
| Array protocol: iter | 1,024 int64 elements | 29,687.4 | 9,952.4 | 2.98× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 592.4 | 198.3 | 2.99× faster |
| diag | 32 elements | 1,346.9 | 450.1 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,466.5 | 1,491.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,643.5 | 2,217.5 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,179.2 | 726.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,471.5 | 2,152.5 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,371.0 | 454.5 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,376.0 | 453.0 | 3.04× faster |
| flatnonzero | 3 elements | 905.7 | 297.6 | 3.04× faster |
| array equal | 3 elements | 1,280.1 | 420.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,653.0 | 1,524.5 | 3.05× faster |
| argmin | 1,024 elements | 1,125.1 | 368.2 | 3.06× faster |
| linspace: dtype=bool | 512 samples | 6,082.7 | 1,985.4 | 3.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,410.5 | 459.5 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,204.3 | 718.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,665.5 | 5,102.5 | 3.07× faster |
| bool | scalar 3 | 255.5 | 83.2 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,862.0 | 4,834.0 | 3.07× faster |
| eye | 2 × 2 | 1,042.1 | 338.6 | 3.08× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,345.5 | 436.5 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 862.0 | 279.6 | 3.08× faster |
| Array method: sum | 1,024 elements | 763.4 | 247.3 | 3.09× faster |
| bool | scalar 1,024 | 255.6 | 82.7 | 3.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,330.0 | 4,307.5 | 3.09× faster |
| sin | 1,024 elements | 6,784.2 | 2,190.5 | 3.10× faster |
| ptp | 1,024 elements | 2,448.2 | 790.1 | 3.10× faster |
| Array method: prod | 3 elements | 642.1 | 207.1 | 3.10× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,974.1 | 635.9 | 3.10× faster |
| linspace: dtype=float64 | 512 samples | 5,386.9 | 1,727.9 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,931.0 | 1,258.5 | 3.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,548.7 | 815.0 | 3.13× faster |
| all | 1,024 elements | 1,972.8 | 630.8 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,169.5 | 693.6 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,438.5 | 459.5 | 3.13× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,517.3 | 484.3 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,330.0 | 424.0 | 3.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,101.9 | 987.7 | 3.14× faster |
| Output reuse: stack | 8 × 3, float64 | 2,256.0 | 717.2 | 3.15× faster |
| Array method: min | 3 elements | 518.8 | 164.9 | 3.15× faster |
| in-place power | 3 elements | 480.5 | 152.5 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 605.0 | 192.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,415.5 | 448.5 | 3.16× faster |
| moveaxis | 16 × 64 | 2,093.2 | 662.7 | 3.16× faster |
| Array method: max | 3 elements | 516.5 | 163.4 | 3.16× faster |
| Output reuse: clip | 8 × 3, float64 | 1,848.9 | 583.8 | 3.17× faster |
| diff | 3 elements | 1,707.3 | 539.0 | 3.17× faster |
| integer positive | 1,024 elements, int64 | 602.7 | 190.2 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,989.5 | 1,259.0 | 3.17× faster |
| Output reuse: less equal | 8 × 3, float64 | 603.1 | 189.9 | 3.18× faster |
| Output reuse: equal | 8 × 3, float64 | 603.3 | 189.9 | 3.18× faster |
| 3D vector negation | pre-existing rows | 366.7 | 115.4 | 3.18× faster |
| operator.matmul | 1,024 elements | 954.2 | 300.1 | 3.18× faster |
| 2D vector negation | pre-existing rows | 366.0 | 115.1 | 3.18× faster |
| Output reuse: less | 8 × 3, float64 | 601.6 | 188.7 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,380.5 | 433.0 | 3.19× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 772.5 | 242.0 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.0 | 1,427.5 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,373.0 | 430.0 | 3.19× faster |
| Output reuse: copysign | 8 × 3, float64 | 597.8 | 187.2 | 3.19× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 363.4 | 113.2 | 3.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,365.0 | 425.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,557.5 | 1,418.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,840.5 | 1,193.0 | 3.22× faster |
| moveaxis | 1 × 3 | 2,131.5 | 662.1 | 3.22× faster |
| nanmax | 1,024 elements, finite/NaN | 2,899.1 | 898.0 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,019.5 | 1,554.5 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 971.0 | 300.5 | 3.23× faster |
| take | 3 elements | 863.4 | 267.0 | 3.23× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,846.6 | 570.9 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,049.5 | 1,251.0 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,345.0 | 415.5 | 3.24× faster |
| Output reuse: greater equal | 8 × 3, float64 | 601.8 | 185.2 | 3.25× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,107.1 | 340.7 | 3.25× faster |
| integer operator.positive | 1,024 elements, int64 | 594.6 | 182.7 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,665.0 | 1,432.0 | 3.26× faster |
| Output reuse: greater | 8 × 3, float64 | 618.0 | 189.7 | 3.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 680.5 | 208.5 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,598.5 | 1,408.0 | 3.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 689.7 | 211.1 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,616.5 | 1,410.5 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.0 | 1,403.0 | 3.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.0 | 1,409.5 | 3.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,002.0 | 1,219.5 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,346.5 | 410.0 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,899.3 | 577.8 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,947.5 | 1,200.5 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,033.5 | 1,529.5 | 3.29× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,018.0 | 2,129.3 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,017.0 | 3,646.0 | 3.30× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,482.4 | 449.7 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,605.5 | 1,397.0 | 3.30× faster |
| Array protocol: contains | 1,024 int64 elements | 1,879.5 | 569.9 | 3.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,793.5 | 543.8 | 3.30× faster |
| trace | 32 × 32 | 1,026.5 | 311.0 | 3.30× faster |
| in-place bitwise and | 1,024 elements | 1,173.0 | 355.0 | 3.30× faster |
| Array method: any | 3 elements | 1,084.5 | 328.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,871.0 | 1,170.5 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,378.0 | 416.5 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,668.0 | 1,712.0 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,418.5 | 1,334.0 | 3.31× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,056.0 | 922.4 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,051.0 | 1,222.0 | 3.32× faster |
| cumsum | 1,024 elements | 3,869.7 | 1,165.2 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,533.5 | 1,365.0 | 3.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,661.0 | 1,700.5 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.5 | 1,697.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,386.5 | 415.0 | 3.34× faster |
| Arguments: unique equal nan | 512 elements | 10,983.8 | 3,283.7 | 3.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 878.8 | 262.7 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,555.3 | 1,062.5 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,645.5 | 1,686.0 | 3.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,883.5 | 1,756.3 | 3.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,518.5 | 453.1 | 3.35× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,190.5 | 353.5 | 3.37× faster |
| Arguments: index range | 8 × 3, float64 | 2,093.4 | 620.6 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,891.0 | 3,521.0 | 3.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 689.0 | 203.7 | 3.38× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,426.3 | 717.3 | 3.38× faster |
| Output reuse: positive | 512 × 3, float64 | 1,006.0 | 297.2 | 3.38× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,297.0 | 382.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,993.5 | 3,826.0 | 3.40× faster |
| full | 1,024 elements | 1,006.0 | 296.1 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,936.5 | 3,512.0 | 3.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,530.9 | 450.2 | 3.40× faster |
| in-place left shift | 1,024 elements | 1,172.0 | 344.5 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,000.2 | 881.1 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,786.0 | 3,458.0 | 3.41× faster |
| in-place bitwise xor | 1,024 elements | 1,180.0 | 346.0 | 3.41× faster |
| trace | 1 × 3 | 999.2 | 292.8 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,905.5 | 3,781.5 | 3.41× faster |
| nanmin | 1,024 elements, finite/NaN | 2,739.9 | 802.5 | 3.41× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,206.0 | 352.5 | 3.42× faster |
| eye | 32 × 32 | 1,464.1 | 427.2 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,390.0 | 405.0 | 3.43× faster |
| rollaxis | 1 × 3 | 612.8 | 178.5 | 3.43× faster |
| rollaxis | 16 × 64 | 613.8 | 178.5 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,770.5 | 3,711.5 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 893.0 | 259.3 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,738.6 | 1,079.5 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,022.8 | 871.1 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,147.5 | 330.5 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,564.5 | 1,602.5 | 3.47× faster |
| where(condition): 2d | 512 × 2 | 5,479.1 | 1,577.2 | 3.47× faster |
| cos | 1,024 elements | 7,596.3 | 2,185.3 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,037.5 | 3,748.0 | 3.48× faster |
| full like | 1,024 elements | 1,203.6 | 344.5 | 3.49× faster |
| stack | 3 elements | 1,757.7 | 500.4 | 3.51× faster |
| linspace: retstep=True | 512 samples | 5,063.0 | 1,437.9 | 3.52× faster |
| int64 | scalar 1,024 | 289.5 | 81.9 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,826.5 | 3,339.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,264.0 | 3,178.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,973.0 | 3,091.5 | 3.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,572.5 | 1,569.0 | 3.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,399.5 | 675.1 | 3.55× faster |
| ix  | 1,024 elements | 1,919.3 | 537.9 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,336.0 | 3,456.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,252.0 | 3,430.5 | 3.57× faster |
| int64 | scalar 3 | 290.4 | 81.3 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,187.0 | 3,411.5 | 3.57× faster |
| cross | 1,024 × 3 | 22,842.6 | 6,381.8 | 3.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,482.5 | 1,811.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,409.5 | 3,184.5 | 3.58× faster |
| intp | scalar 1,024 | 289.4 | 80.7 | 3.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.3 | 1,012.3 | 3.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,497.5 | 1,811.0 | 3.59× faster |
| intp | scalar 3 | 289.9 | 80.7 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,454.0 | 403.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,403.0 | 3,157.5 | 3.61× faster |
| hstack | 1,024 elements | 1,890.1 | 522.1 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,701.5 | 3,229.0 | 3.62× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,471.5 | 406.0 | 3.62× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,303.5 | 357.5 | 3.65× faster |
| ix  | 3 elements | 1,905.5 | 521.1 | 3.66× faster |
| argwhere | 1,024 elements | 5,181.6 | 1,405.6 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,225.0 | 328.5 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,687.5 | 1,255.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,154.0 | 3,782.5 | 3.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,972.5 | 1,060.5 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,481.5 | 395.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,526.5 | 3,325.5 | 3.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,949.8 | 517.1 | 3.77× faster |
| Output reuse: sum | 512 × 3, float64 | 8,823.0 | 2,335.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,603.5 | 1,217.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,069.5 | 3,719.0 | 3.78× faster |
| ravel multi index | 3 elements | 991.7 | 262.1 | 3.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,284.9 | 6,942.5 | 3.79× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,335.1 | 878.8 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,164.0 | 2,941.5 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,604.0 | 1,213.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,275.0 | 2,969.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,831.0 | 1,798.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,068.0 | 3,698.5 | 3.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,796.3 | 995.3 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,172.0 | 307.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,910.0 | 1,023.0 | 3.82× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,578.9 | 412.8 | 3.82× faster |
| Arguments: searchsorted right | 8 elements | 915.2 | 238.4 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 572.7 | 148.9 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,095.5 | 3,664.5 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,990.0 | 1,297.0 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,621.5 | 1,201.0 | 3.85× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,531.4 | 1,690.7 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,148.0 | 554.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,641.5 | 1,452.5 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.5 | 1,055.0 | 3.89× faster |
| outer | 1,024 elements | 12,074.2 | 3,098.2 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 838.3 | 213.6 | 3.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,554.5 | 1,415.0 | 3.93× faster |
| expand dims | 3 elements | 1,275.9 | 325.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,598.5 | 3,461.0 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 871.6 | 221.3 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,338.5 | 3,386.5 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,191.5 | 1,059.0 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,081.5 | 1,283.5 | 3.96× faster |
| rad2deg | 1,024 elements | 1,734.5 | 437.3 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,642.0 | 3,433.5 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 871.6 | 218.9 | 3.98× faster |
| degrees | 1,024 elements | 1,737.6 | 435.3 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,833.5 | 3,456.0 | 4.00× faster |
| expand dims | 1,024 elements | 1,298.0 | 324.2 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,408.0 | 1,599.0 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 891.7 | 222.4 | 4.01× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,645.8 | 410.4 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,210.0 | 551.0 | 4.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 903.0 | 224.6 | 4.02× faster |
| broadcast shapes | 1,024 elements | 1,110.6 | 276.2 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,521.8 | 2,361.5 | 4.03× faster |
| meshgrid | two 32-element vectors | 11,158.8 | 2,764.8 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,931.5 | 1,468.5 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 886.5 | 219.1 | 4.05× faster |
| amax | 1,024 elements | 1,438.5 | 355.4 | 4.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,216.5 | 546.0 | 4.06× faster |
| identity | 2 × 2 | 1,436.0 | 352.6 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 884.9 | 216.9 | 4.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 911.7 | 223.1 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 904.9 | 221.3 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,675.6 | 2,358.5 | 4.10× faster |
| broadcast shapes | 3 elements | 1,132.5 | 275.8 | 4.11× faster |
| 3D vector addition | indexed row, tuple as right operand | 902.0 | 219.6 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,114.5 | 514.0 | 4.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,312.0 | 3,234.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,548.5 | 618.5 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,198.5 | 1,261.5 | 4.12× faster |
| Array method: any | 1,024 elements | 1,356.2 | 327.8 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 922.8 | 223.0 | 4.14× faster |
| positive | 1,024 elements | 802.9 | 193.9 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,130.5 | 1,238.5 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,571.0 | 620.0 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,174.1 | 282.8 | 4.15× faster |
| amin | 1,024 elements | 1,446.6 | 348.4 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,356.5 | 326.5 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,497.0 | 601.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,552.0 | 614.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,168.1 | 280.1 | 4.17× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 913.5 | 218.9 | 4.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,647.3 | 2,071.8 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,276.5 | 543.5 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,170.8 | 279.4 | 4.19× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,214.1 | 527.4 | 4.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,888.0 | 1,400.5 | 4.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,359.0 | 560.5 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,066.5 | 491.0 | 4.21× faster |
| identity | 32 × 32 | 1,910.6 | 452.7 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,285.5 | 541.5 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 929.8 | 220.1 | 4.22× faster |
| ones | 1,024 elements | 1,070.0 | 253.2 | 4.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,272.0 | 537.5 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,332.5 | 314.5 | 4.24× faster |
| clip | 1,024 elements | 2,358.0 | 556.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 921.2 | 217.1 | 4.24× faster |
| broadcast to | 1,024 elements | 2,085.2 | 491.4 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,513.0 | 592.0 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 951.7 | 224.1 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,216.5 | 521.5 | 4.25× faster |
| full like | 3 elements | 919.0 | 215.5 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,519.0 | 590.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,449.5 | 573.5 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,449.5 | 573.5 | 4.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 918.3 | 214.6 | 4.28× faster |
| full | 3 elements | 716.4 | 167.4 | 4.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 584.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,497.5 | 583.0 | 4.28× faster |
| broadcast to | 3 elements | 2,053.1 | 478.8 | 4.29× faster |
| repeat | 3 elements | 837.0 | 194.9 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,352.7 | 1,712.1 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,427.5 | 564.5 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,149.0 | 499.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,504.0 | 581.0 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,324.5 | 539.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,417.5 | 560.5 | 4.31× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,013.3 | 694.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,509.5 | 577.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 560.5 | 4.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,799.3 | 412.9 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,399.5 | 550.5 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,140.0 | 490.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,390.5 | 547.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,437.0 | 557.0 | 4.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,166.0 | 495.0 | 4.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,524.2 | 1,942.2 | 4.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,496.0 | 568.5 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,130.5 | 485.0 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,515.5 | 571.0 | 4.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,024.5 | 1,367.0 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,483.0 | 563.0 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,675.0 | 1,060.0 | 4.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,748.8 | 396.1 | 4.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,828.6 | 413.6 | 4.42× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,819.0 | 6,513.5 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 553.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,434.5 | 547.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,428.5 | 545.5 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,226.5 | 500.0 | 4.45× faster |
| where | 3 elements | 758.8 | 170.3 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,461.0 | 551.5 | 4.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,526.5 | 566.0 | 4.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 522.5 | 4.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,899.0 | 6,463.0 | 4.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,467.5 | 551.5 | 4.47× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,481.0 | 553.5 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,008.5 | 1,116.1 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,406.0 | 536.0 | 4.49× faster |
| ravel multi index | 1,024 elements | 5,700.3 | 1,267.2 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,293.5 | 4.51× faster |
| matmul | 3 elements | 760.3 | 168.6 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,379.0 | 527.5 | 4.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,465.2 | 768.3 | 4.51× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,391.5 | 530.0 | 4.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,683.5 | 1,037.5 | 4.51× faster |
| linalg.det | 32 × 32 | 9,644.4 | 2,134.3 | 4.52× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,466.0 | 545.5 | 4.52× faster |
| Output reuse: radians | 512 × 3, float64 | 2,410.7 | 532.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,447.0 | 540.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,382.5 | 525.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,381.0 | 525.0 | 4.54× faster |
| determinant | 32 × 32 | 9,646.4 | 2,125.5 | 4.54× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,342.5 | 516.0 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,231.5 | 491.5 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,192.5 | 482.5 | 4.54× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,342.5 | 514.5 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,413.5 | 529.5 | 4.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,409.0 | 747.9 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,106.5 | 462.0 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,878.0 | 631.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,738.0 | 1,254.5 | 4.57× faster |
| 2D vector addition | existing row, tuple as left operand | 690.5 | 150.6 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,372.0 | 517.0 | 4.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,903.8 | 631.6 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,412.5 | 524.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,445.0 | 531.5 | 4.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,114.3 | 1,111.4 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,394.5 | 520.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,385.5 | 518.0 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 684.4 | 148.6 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,447.5 | 531.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,549.0 | 552.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,664.5 | 577.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,556.0 | 1,203.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,404.0 | 520.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,843.0 | 1,264.0 | 4.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,971.5 | 2,154.6 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,475.5 | 534.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,445.5 | 528.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,560.0 | 1,197.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,612.0 | 562.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,798.5 | 1,247.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,259.5 | 486.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,355.5 | 505.0 | 4.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,921.0 | 626.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,408.0 | 516.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,101.5 | 236.0 | 4.67× faster |
| ones like | 1,024 elements | 1,377.5 | 294.6 | 4.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,403.5 | 514.0 | 4.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,979.3 | 637.1 | 4.68× faster |
| fabs | 1,024 elements | 1,780.0 | 380.5 | 4.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,412.5 | 515.0 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,403.5 | 1,366.5 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,689.0 | 573.5 | 4.69× faster |
| vecdot | 3 elements | 720.1 | 153.4 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,402.5 | 510.5 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,625.5 | 1,192.0 | 4.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,399.1 | 720.0 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 684.3 | 144.9 | 4.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 705.2 | 149.2 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,522.5 | 533.5 | 4.73× faster |
| Output reuse: std | 512 × 3, float64 | 29,806.3 | 6,299.4 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,739.5 | 576.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,670.0 | 561.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,299.5 | 483.0 | 4.76× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 936.0 | 196.5 | 4.76× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,478.0 | 520.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,210.0 | 463.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,549.5 | 1,162.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,278.5 | 477.0 | 4.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,904.5 | 5,212.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,582.0 | 540.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,472.5 | 516.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,667.0 | 1,183.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,419.0 | 1,131.0 | 4.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 695.4 | 145.1 | 4.79× faster |
| 3D vector addition | existing row, tuple as left operand | 723.7 | 151.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,370.5 | 494.5 | 4.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,270.5 | 265.0 | 4.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 945.4 | 196.7 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 696.5 | 144.9 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,619.5 | 1,168.5 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,621.0 | 545.0 | 4.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 706.1 | 146.6 | 4.82× faster |
| unique: return index | 512 elements | 14,271.6 | 2,962.9 | 4.82× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,440.5 | 506.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,555.5 | 529.5 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 698.5 | 144.7 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,356.0 | 488.0 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 723.6 | 149.7 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,501.0 | 517.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,538.0 | 1,144.0 | 4.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,124.0 | 1,057.5 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,226.5 | 253.0 | 4.85× faster |
| Array method: sum | 3 elements | 515.3 | 106.1 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.5 | 531.0 | 4.87× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 974.0 | 200.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,980.5 | 1,022.5 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,537.0 | 520.5 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,562.0 | 525.5 | 4.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,397.5 | 490.5 | 4.89× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,447.0 | 500.5 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 735.9 | 150.4 | 4.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 881.5 | 180.0 | 4.90× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,582.0 | 527.0 | 4.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,460.0 | 501.5 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,226.0 | 1,065.0 | 4.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,608.9 | 531.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,780.0 | 1,177.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,718.5 | 553.5 | 4.91× faster |
| 3D vector addition | existing row, tuple as right operand | 718.6 | 146.3 | 4.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,398.0 | 488.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,568.0 | 522.5 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,615.5 | 531.5 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,577.0 | 523.5 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 716.3 | 145.2 | 4.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,315.0 | 266.5 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 691.7 | 139.9 | 4.94× faster |
| Array method: mean | 1,024 elements | 2,217.5 | 448.4 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,398.5 | 484.5 | 4.95× faster |
| Output reuse: mean | 512 × 3, float64 | 11,652.9 | 2,352.6 | 4.95× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,435.0 | 491.0 | 4.96× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,255.7 | 6,098.6 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,168.5 | 235.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,570.5 | 518.0 | 4.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,883.8 | 782.0 | 4.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 703.5 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,468.0 | 496.0 | 4.98× faster |
| Arguments: std correction | 512 × 3, float64 | 29,945.8 | 6,017.9 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,810.4 | 563.7 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,472.0 | 495.5 | 4.99× faster |
| zeros like: dtype=bool | 8 elements | 1,052.0 | 210.8 | 4.99× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,198.1 | 6,043.3 | 5.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,295.8 | 259.3 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 990.5 | 198.0 | 5.00× faster |
| outer | 3 elements | 1,751.3 | 350.0 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,653.6 | 530.3 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,484.5 | 496.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,485.0 | 496.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 731.6 | 146.0 | 5.01× faster |
| Output reuse: var | 512 × 3, float64 | 28,815.1 | 5,745.0 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,679.0 | 534.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,171.5 | 233.5 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 709.6 | 141.1 | 5.03× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,515.0 | 500.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,706.5 | 1,133.5 | 5.03× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,515.5 | 498.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,188.0 | 235.0 | 5.06× faster |
| linspace | 1,024 elements | 5,041.5 | 996.7 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,721.0 | 537.5 | 5.06× faster |
| Array protocol: repr | 1,024 int64 elements | 29,690.8 | 5,858.3 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,184.5 | 233.5 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,185.0 | 233.5 | 5.07× faster |
| interp.unordered | 1,024 elements | 61,258.2 | 12,063.1 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,644.0 | 1,110.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,408.5 | 473.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,220.5 | 1,025.0 | 5.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,486.5 | 487.5 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,362.0 | 463.0 | 5.10× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,422.8 | 1,843.6 | 5.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,389.0 | 467.0 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,421.0 | 473.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,677.0 | 522.5 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,678.0 | 522.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,864.5 | 948.5 | 5.13× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.5 | 487.5 | 5.13× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,508.0 | 488.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,606.0 | 1,091.5 | 5.14× faster |
| Arguments: var correction | 512 × 3, float64 | 28,551.5 | 5,540.2 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,724.0 | 528.5 | 5.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,402.0 | 466.0 | 5.15× faster |
| searchsorted | 3 elements | 873.9 | 169.5 | 5.16× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,260.5 | 244.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,387.5 | 462.0 | 5.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 926.5 | 179.0 | 5.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,412.5 | 466.0 | 5.18× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 932.0 | 179.5 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 743.5 | 143.0 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,189.5 | 228.5 | 5.21× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,184.5 | 227.5 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,654.5 | 509.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,597.5 | 498.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,881.5 | 935.0 | 5.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,520.0 | 481.0 | 5.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,193.0 | 227.5 | 5.24× faster |
| radians | 1,024 elements | 1,731.2 | 328.9 | 5.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,102.4 | 5,519.1 | 5.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,360.7 | 5,543.3 | 5.30× faster |
| deg2rad | 1,024 elements | 1,737.0 | 327.0 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,535.5 | 477.0 | 5.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,537.5 | 475.0 | 5.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,680.8 | 500.7 | 5.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,309.0 | 4,534.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,662.0 | 496.5 | 5.36× faster |
| meshgrid | two 3-element vectors | 9,962.9 | 1,855.8 | 5.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,406.3 | 447.2 | 5.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,686.0 | 499.0 | 5.38× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,955.1 | 734.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,089.5 | 945.0 | 5.39× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,486.1 | 1,563.6 | 5.43× faster |
| argsort | 3 elements, non-monotonic | 1,120.2 | 205.1 | 5.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,461.0 | 450.5 | 5.46× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,582.5 | 471.5 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 1,033.4 | 188.3 | 5.49× faster |
| zeros like: dtype=bool | 512 elements | 1,118.0 | 203.3 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,967.0 | 901.5 | 5.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,508.0 | 454.0 | 5.52× faster |
| zeros like: dtype=int | 8 elements | 1,038.8 | 187.4 | 5.54× faster |
| Array method: all | 3 elements | 976.8 | 175.7 | 5.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,537.0 | 455.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,527.5 | 450.0 | 5.62× faster |
| around | 3 elements | 975.4 | 172.5 | 5.65× faster |
| Arguments: interp period | 8 elements | 9,313.7 | 1,627.2 | 5.72× faster |
| array | 1,024 elements | 30,540.5 | 5,326.1 | 5.73× faster |
| interp.periodic | 3 elements | 8,823.8 | 1,534.2 | 5.75× faster |
| argmax | 3 elements | 888.1 | 153.7 | 5.78× faster |
| argmin | 3 elements | 890.7 | 153.8 | 5.79× faster |
| zeros like: dtype=int | 512 elements | 1,283.5 | 221.1 | 5.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,722.9 | 11,663.3 | 5.81× faster |
| in-place right shift | 3 elements | 900.5 | 155.0 | 5.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,427.0 | 413.0 | 5.88× faster |
| zeros like: dtype=float | 512 elements | 1,280.7 | 217.4 | 5.89× faster |
| isclose | 1,024 elements | 16,632.4 | 2,823.2 | 5.89× faster |
| inner | 3 elements | 700.4 | 118.7 | 5.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,313.3 | 11,557.3 | 5.91× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,797.8 | 979.6 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 405.0 | 5.97× faster |
| std | 1,024 elements | 10,690.9 | 1,778.0 | 6.01× faster |
| sum | 1,024 elements | 1,559.5 | 256.6 | 6.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,913.7 | 478.9 | 6.08× faster |
| 2D vector cross product | pre-existing rows | 444.7 | 72.9 | 6.10× faster |
| in-place bitwise xor | 3 elements | 854.5 | 139.0 | 6.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,255.3 | 854.5 | 6.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,688.1 | 272.1 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,493.3 | 398.1 | 6.26× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,535.1 | 9,799.2 | 6.28× faster |
| Array method: mean | 3 elements | 1,884.3 | 299.0 | 6.30× faster |
| hstack | 3 elements | 1,190.7 | 188.8 | 6.31× faster |
| in-place left shift | 3 elements | 894.0 | 141.0 | 6.34× faster |
| in-place bitwise and | 3 elements | 886.0 | 139.0 | 6.37× faster |
| operator.matmul | 3 elements | 844.0 | 132.2 | 6.38× faster |
| ptp | 3 elements | 1,997.4 | 310.4 | 6.43× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,620.7 | 9,730.2 | 6.44× faster |
| in-place bitwise or | 3 elements | 904.0 | 139.0 | 6.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,077.8 | 2,001.6 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,322.5 | 353.0 | 6.58× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,283.8 | 3,514.3 | 6.63× faster |
| ones like | 3 elements | 1,083.1 | 163.1 | 6.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,303.1 | 345.3 | 6.67× faster |
| Output reuse: sum | 8 × 3, float64 | 1,853.7 | 276.9 | 6.69× faster |
| random.uniform | 3 elements | 1,670.1 | 249.1 | 6.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,655.9 | 246.6 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,803.5 | 562.0 | 6.77× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,654.6 | 244.4 | 6.77× faster |
| Output reuse: all | 512 × 3, float64 | 8,371.6 | 1,234.6 | 6.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,864.0 | 569.5 | 6.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,299.4 | 629.7 | 6.83× faster |
| zeros like | 1,024 elements | 1,220.4 | 177.4 | 6.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,463.3 | 938.3 | 6.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,060.0 | 589.0 | 6.89× faster |
| tile | 1,024 elements | 2,833.1 | 408.3 | 6.94× faster |
| round | 3 elements | 887.1 | 127.8 | 6.94× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,238.0 | 176.3 | 7.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,805.0 | 5,222.6 | 7.05× faster |
| isneginf | 3 elements | 1,213.5 | 170.8 | 7.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,447.2 | 202.7 | 7.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,470.5 | 344.5 | 7.17× faster |
| allclose | 1,024 elements | 18,731.8 | 2,602.1 | 7.20× faster |
| linspace: dtype=int64 | 8 samples | 5,564.1 | 771.3 | 7.21× faster |
| indices | 2 × 2 | 2,244.0 | 309.2 | 7.26× faster |
| nansum | 1,024 elements, finite/NaN | 7,341.8 | 1,009.5 | 7.27× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,542.0 | 4,060.5 | 7.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,561.5 | 350.0 | 7.32× faster |
| ones | 3 elements | 784.7 | 107.2 | 7.32× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,842.1 | 2,698.8 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,616.5 | 355.5 | 7.36× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,791.5 | 243.2 | 7.37× faster |
| cumsum | 3 elements | 1,340.3 | 180.6 | 7.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,446.5 | 328.0 | 7.46× faster |
| Output reuse: prod | 8 × 3, float64 | 1,786.4 | 239.0 | 7.47× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,347.3 | 581.2 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,401.5 | 321.0 | 7.48× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,527.4 | 601.4 | 7.53× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,453.9 | 590.3 | 7.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,658.0 | 2,074.5 | 7.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,386.5 | 310.5 | 7.69× faster |
| 3D vector dot product | pre-existing rows | 521.1 | 67.6 | 7.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,633.8 | 210.8 | 7.75× faster |
| mean | 1,024 elements | 2,563.9 | 330.2 | 7.76× faster |
| Output reuse: all | 8 × 3, float64 | 1,869.2 | 240.4 | 7.78× faster |
| clip | 3 elements | 1,745.4 | 224.3 | 7.78× faster |
| 2D vector dot product | pre-existing rows | 520.0 | 66.8 | 7.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,424.5 | 310.5 | 7.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,919.5 | 1,521.5 | 7.83× faster |
| dot | 3 elements | 527.1 | 67.2 | 7.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,296.0 | 292.5 | 7.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,322.0 | 1,950.0 | 7.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,458.5 | 312.0 | 7.88× faster |
| Output reuse: amax | 8 × 3, float64 | 2,090.5 | 264.8 | 7.89× faster |
| diagflat | 32 elements | 4,215.3 | 530.8 | 7.94× faster |
| zeros like | 3 elements | 931.3 | 117.2 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,106.0 | 389.0 | 7.98× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,860.4 | 3,985.1 | 7.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,503.5 | 313.0 | 8.00× faster |
| Arguments: unique options | 512 elements | 31,515.5 | 3,939.5 | 8.00× faster |
| Output reuse: amin | 8 × 3, float64 | 2,148.2 | 267.1 | 8.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,780.7 | 590.7 | 8.09× faster |
| Output reuse: amin | 512 × 3, float64 | 18,898.1 | 2,326.5 | 8.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,355.5 | 288.0 | 8.18× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,427.4 | 174.3 | 8.19× faster |
| any | 3 elements | 1,765.3 | 214.7 | 8.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,201.5 | 3,306.5 | 8.23× faster |
| Output reuse: any | 8 × 3, float64 | 1,926.2 | 234.1 | 8.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,305.0 | 278.5 | 8.28× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,825.8 | 2,390.5 | 8.29× faster |
| unique: return index | 8 elements | 4,591.2 | 550.9 | 8.33× faster |
| prod | 3 elements | 1,290.7 | 154.7 | 8.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.5 | 304.5 | 8.38× faster |
| diagflat | 3 elements | 3,652.7 | 434.3 | 8.41× faster |
| squared length | 3 elements | 560.5 | 66.3 | 8.45× faster |
| 2D vector squared length | pre-existing rows | 563.2 | 66.4 | 8.48× faster |
| Output reuse: amax | 512 × 3, float64 | 18,828.5 | 2,202.3 | 8.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,486.5 | 283.5 | 8.77× faster |
| 3D vector squared length | pre-existing rows | 579.8 | 66.1 | 8.77× faster |
| linalg.det | 3 × 3 | 2,338.5 | 263.7 | 8.87× faster |
| determinant | 3 × 3 | 2,339.9 | 263.1 | 8.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,996.8 | 560.0 | 8.92× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,597.5 | 178.2 | 8.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,897.0 | 546.2 | 8.97× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,979.3 | 552.3 | 9.02× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,558.6 | 172.0 | 9.06× faster |
| linspace: dtype=float64 | 8 samples | 4,700.0 | 517.9 | 9.08× faster |
| cumprod | 3 elements | 1,236.5 | 136.0 | 9.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,871.5 | 2,283.2 | 9.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,215.3 | 2,197.4 | 9.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,210.4 | 2,191.1 | 9.22× faster |
| isposinf | 3 elements | 1,554.1 | 166.9 | 9.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,745.2 | 186.9 | 9.34× faster |
| linspace: dtype=bool | 8 samples | 5,197.3 | 545.1 | 9.53× faster |
| any | 1,024 elements | 2,079.3 | 215.5 | 9.65× faster |
| Output reuse: prod | 512 × 3, float64 | 8,553.2 | 883.7 | 9.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,327.0 | 1,566.5 | 9.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,273.5 | 1,546.5 | 9.88× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,899.4 | 192.1 | 9.89× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,026.4 | 895.2 | 10.08× faster |
| linspace: endpoint=False | 8 samples | 3,945.9 | 389.3 | 10.14× faster |
| linspace: retstep=True | 8 samples | 4,285.0 | 421.1 | 10.18× faster |
| Output reuse: any | 512 × 3, float64 | 7,520.9 | 736.0 | 10.22× faster |
| amin | 3 elements | 1,220.1 | 117.8 | 10.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,817.0 | 270.3 | 10.42× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,798.8 | 265.1 | 10.56× faster |
| amax | 3 elements | 1,227.6 | 115.1 | 10.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,074.0 | 193.5 | 10.72× faster |
| sum | 3 elements | 1,247.1 | 115.4 | 10.81× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,795.0 | 347.1 | 10.93× faster |
| squared distance | 3 elements | 985.7 | 89.5 | 11.01× faster |
| 3D vector squared distance | pre-existing rows | 990.6 | 89.7 | 11.04× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,831.8 | 341.2 | 11.23× faster |
| nansum | 3 elements, finite/NaN | 3,531.1 | 311.0 | 11.35× faster |
| unravel index | 1,024 elements | 15,418.1 | 1,353.7 | 11.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,552.9 | 5,259.6 | 11.51× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,698.2 | 5,247.9 | 11.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,003.6 | 258.8 | 11.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,942.0 | 1,284.5 | 11.63× faster |
| mean | 3 elements | 2,213.5 | 189.0 | 11.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,447.9 | 5,241.1 | 11.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,916.0 | 1,259.0 | 11.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,360.5 | 5,319.6 | 11.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,842.3 | 1,315.3 | 12.04× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,570.6 | 5,276.9 | 12.05× faster |
| roll | 1,024 elements | 6,334.9 | 522.6 | 12.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,004.7 | 5,275.4 | 12.13× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,224.7 | 5,214.7 | 12.32× faster |
| tile | 3 elements | 2,359.7 | 190.0 | 12.42× faster |
| distance | 3 elements | 1,517.5 | 121.2 | 12.52× faster |
| 3D vector distance | pre-existing rows | 1,524.1 | 121.3 | 12.56× faster |
| 2D vector distance | pre-existing rows | 1,522.6 | 120.2 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,895.5 | 995.5 | 12.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,821.5 | 983.5 | 13.04× faster |
| argwhere | 3 elements | 1,876.3 | 143.5 | 13.08× faster |
| 2D vector squared distance | pre-existing rows | 981.3 | 74.5 | 13.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,004.4 | 4,698.8 | 13.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,896.7 | 218.8 | 13.24× faster |
| linalg.norm | 3 elements | 1,028.9 | 77.5 | 13.28× faster |
| unique: axis=0, return counts | 512 × 2 | 195,170.3 | 14,600.6 | 13.37× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,711.0 | 4,605.4 | 13.40× faster |
| all | 3 elements | 1,673.2 | 124.7 | 13.42× faster |
| 2D vector length (norm) | pre-existing rows | 1,066.6 | 79.1 | 13.48× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,239.6 | 4,576.4 | 13.60× faster |
| 3D vector length (norm) | pre-existing rows | 1,058.6 | 77.7 | 13.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,470.5 | 4,577.8 | 13.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,824.5 | 930.0 | 13.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,889.5 | 931.5 | 13.84× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,148.8 | 5,210.2 | 13.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,953.5 | 991.0 | 14.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,807.5 | 978.0 | 14.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,097.4 | 19,189.1 | 14.18× faster |
| unique: axis=0, return index | 512 × 2 | 205,302.2 | 14,361.5 | 14.30× faster |
| random.randint | 3 elements | 4,104.4 | 286.9 | 14.31× faster |
| roll | 3 elements | 5,635.5 | 389.1 | 14.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,913.5 | 937.0 | 14.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,943.0 | 330.5 | 14.96× faster |
| normalize | 3 elements | 1,756.3 | 117.1 | 15.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,008.0 | 929.0 | 15.08× faster |
| Output reuse: mean | 8 × 3, float64 | 4,039.1 | 266.6 | 15.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,553.0 | 166.5 | 15.33× faster |
| linspace | 3 elements | 3,910.3 | 253.0 | 15.46× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,166.7 | 14,876.1 | 15.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,716.0 | 304.0 | 15.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,019.6 | 3,797.6 | 15.54× faster |
| 3D vector normalization | pre-existing rows | 1,854.6 | 116.8 | 15.88× faster |
| 2D vector normalization | pre-existing rows | 1,889.5 | 116.4 | 16.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,363.5 | 759.0 | 16.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,310.5 | 751.5 | 16.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,120.8 | 189.2 | 16.49× faster |
| nanmin | 3 elements, finite/NaN | 2,366.1 | 139.8 | 16.92× faster |
| nanmax | 3 elements, finite/NaN | 2,380.0 | 138.7 | 17.16× faster |
| unique: return counts | 8 elements | 8,603.1 | 488.2 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,077.5 | 683.0 | 17.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,374.5 | 698.5 | 17.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,175.0 | 739.5 | 17.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,732.3 | 826.2 | 17.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,407.0 | 747.5 | 17.94× faster |
| Output reuse: var | 8 × 3, float64 | 10,035.6 | 557.9 | 17.99× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,768.2 | 260.5 | 18.30× faster |
| Arguments: unique equal nan | 8 elements | 8,357.4 | 450.8 | 18.54× faster |
| Output reuse: std | 8 × 3, float64 | 10,547.0 | 564.4 | 18.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,269.0 | 692.0 | 19.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,289.5 | 685.0 | 19.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,853.2 | 2,788.1 | 20.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,070.3 | 2,746.7 | 21.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,014.0 | 511.0 | 21.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,262.5 | 475.8 | 21.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,292.1 | 2,683.0 | 22.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,552.0 | 505.5 | 22.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,042.5 | 483.0 | 22.86× faster |
| Arguments: var correction | 8 × 3, float64 | 9,957.5 | 434.6 | 22.91× faster |
| Array protocol: contains | 3 int64 elements | 1,546.9 | 67.3 | 22.99× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,379.8 | 778.9 | 23.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,762.0 | 452.6 | 23.78× faster |
| Arguments: unique options | 8 elements | 17,890.2 | 749.0 | 23.89× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,168.5 | 410.9 | 24.75× faster |
| Arguments: std correction | 8 × 3, float64 | 10,534.7 | 423.2 | 24.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,799.5 | 473.0 | 24.95× faster |
| isclose | 3 elements | 13,255.9 | 528.3 | 25.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,517.8 | 418.3 | 25.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,832.5 | 489.0 | 26.24× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,732.0 | 483.0 | 26.36× faster |
| unique | 3 elements | 7,381.0 | 269.1 | 27.43× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,204.0 | 494.0 | 28.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,605.5 | 483.0 | 30.24× faster |
| std | 3 elements | 9,291.0 | 284.0 | 32.71× faster |
| allclose | 3 elements | 15,004.4 | 352.2 | 42.60× faster |
| unique: axis=0, return index | 8 × 2 | 32,008.3 | 661.1 | 48.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,811.3 | 862.7 | 48.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,722.6 | 905.4 | 57.13× faster |
| unique: axis=0, return counts | 8 × 2 | 38,900.2 | 669.0 | 58.15× faster |
| cross | 3 elements | 14,698.5 | 127.0 | 115.74× faster |
| 3D vector cross product | pre-existing rows | 14,842.6 | 127.2 | 116.69× faster |
| Array protocol: repr | 3 int64 elements | 19,256.3 | 100.0 | 192.56× faster |
| coplanar | 4 points | 20,182.9 | 69.0 | 292.51× faster |
| coplanar | 1,024 points | 1,073,091.5 | 1,830.6 | 586.20× faster |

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
