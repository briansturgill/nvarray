# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:02 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1865/1997**
Median nvarray vs NumPy: **2.49× faster** · Average nvarray vs NumPy: **4.37× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 753.4 | 2,882.4 | 3.83× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 762.3 | 2,847.7 | 3.74× slower |
| rint **NumPy wins** | 1,024 elements | 645.9 | 1,977.0 | 3.06× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 759.9 | 2,233.6 | 2.94× slower |
| floor **NumPy wins** | 1,024 elements | 599.8 | 1,655.3 | 2.76× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 772.8 | 2,041.9 | 2.64× slower |
| ceil **NumPy wins** | 1,024 elements | 598.0 | 1,486.3 | 2.49× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,370.9 | 3,347.7 | 2.44× slower |
| trunc **NumPy wins** | 1,024 elements | 669.4 | 1,446.4 | 2.16× slower |
| divide **NumPy wins** | 1,024 elements | 935.2 | 1,944.6 | 2.08× slower |
| true divide **NumPy wins** | 1,024 elements | 938.1 | 1,942.0 | 2.07× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,153.6 | 12,453.2 | 2.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,415.0 | 8,922.5 | 2.02× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,594.3 | 3,188.8 | 2.00× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 9,014.5 | 1.94× slower |
| fmin.different **NumPy wins** | 1,024 elements | 694.3 | 1,287.1 | 1.85× slower |
| fmin **NumPy wins** | 1,024 elements | 728.9 | 1,332.9 | 1.83× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,696.4 | 4,745.6 | 1.76× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,084.0 | 8,933.0 | 1.76× slower |
| fmax **NumPy wins** | 1,024 elements | 774.7 | 1,326.9 | 1.71× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 803.2 | 1,354.1 | 1.69× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.5 | 9,011.0 | 1.68× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,756.3 | 6,097.7 | 1.62× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,021.1 | 3,260.1 | 1.61× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,747.4 | 2,817.5 | 1.61× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,905.3 | 12,596.3 | 1.59× slower |
| right shift **NumPy wins** | 1,024 elements | 746.8 | 1,167.2 | 1.56× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,033.5 | 4,739.6 | 1.56× slower |
| sign **NumPy wins** | 1,024 elements | 1,190.2 | 1,858.5 | 1.56× slower |
| maximum **NumPy wins** | 1,024 elements | 665.9 | 1,027.9 | 1.54× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 632.5 | 970.9 | 1.54× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,608.1 | 2,454.7 | 1.53× slower |
| Array method: min **NumPy wins** | 1,024 elements | 717.9 | 1,087.2 | 1.51× slower |
| minimum **NumPy wins** | 1,024 elements | 669.3 | 1,011.0 | 1.51× slower |
| Array method: max **NumPy wins** | 1,024 elements | 725.0 | 1,087.0 | 1.50× slower |
| around **NumPy wins** | 1,024 elements | 1,329.3 | 1,970.1 | 1.48× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,335.0 | 6,422.0 | 1.48× slower |
| round **NumPy wins** | 1,024 elements | 1,297.0 | 1,896.0 | 1.46× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 796.0 | 1,160.3 | 1.46× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 819.7 | 1,177.2 | 1.44× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,390.8 | 1,990.4 | 1.43× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,387.8 | 1,984.5 | 1.43× slower |
| count nonzero **NumPy wins** | 1,024 elements | 784.0 | 1,107.7 | 1.41× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 659.7 | 927.8 | 1.41× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 686.2 | 958.5 | 1.40× slower |
| not equal **NumPy wins** | 1,024 elements | 536.7 | 746.1 | 1.39× slower |
| equal **NumPy wins** | 1,024 elements | 533.2 | 739.4 | 1.39× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,372.2 | 1,898.0 | 1.38× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,151.2 | 1,584.4 | 1.38× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,740.0 | 6,468.5 | 1.36× slower |
| bincount **NumPy wins** | 1,024 elements | 1,280.2 | 1,729.7 | 1.35× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,407.3 | 1,897.6 | 1.35× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,469.6 | 4,628.5 | 1.33× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,439.1 | 12,467.2 | 1.32× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,230.8 | 8,165.5 | 1.31× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,582.9 | 4,671.5 | 1.30× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,452.0 | 3,179.3 | 1.30× slower |
| greater **NumPy wins** | 1,024 elements | 533.4 | 689.8 | 1.29× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,035.5 | 6,472.5 | 1.29× slower |
| arctan **NumPy wins** | 1,024 elements | 6,214.8 | 7,938.1 | 1.28× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,236.5 | 2,856.0 | 1.28× slower |
| argmax **NumPy wins** | 1,024 elements | 1,109.2 | 1,406.6 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,164.0 | 6,537.0 | 1.27× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,329.5 | 1,665.0 | 1.25× slower |
| less **NumPy wins** | 1,024 elements | 553.3 | 692.3 | 1.25× slower |
| isnan **NumPy wins** | 1,024 elements | 565.3 | 705.6 | 1.25× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,117.7 | 14,935.5 | 1.23× slower |
| left shift **NumPy wins** | 1,024 elements | 658.5 | 806.6 | 1.22× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,884.7 | 10,877.1 | 1.22× slower |
| less equal **NumPy wins** | 1,024 elements | 551.4 | 673.7 | 1.22× slower |
| greater equal **NumPy wins** | 1,024 elements | 543.3 | 659.0 | 1.21× slower |
| logical or **NumPy wins** | 1,024 elements | 1,596.5 | 1,935.7 | 1.21× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 791.5 | 955.1 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,501.4 | 1,793.0 | 1.19× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,571.5 | 5,388.0 | 1.18× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,190.4 | 1,401.3 | 1.18× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,951.0 | 2,294.5 | 1.18× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,633.6 | 15,969.9 | 1.17× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,619.5 | 5,385.5 | 1.17× slower |
| isfinite **NumPy wins** | 1,024 elements | 604.8 | 704.4 | 1.16× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 828.2 | 963.7 | 1.16× slower |
| sqrt out **NumPy wins** | 512 elements | 781.2 | 902.6 | 1.16× slower |
| unique **NumPy wins** | 1,024 elements | 10,110.3 | 11,609.6 | 1.15× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 580.8 | 665.3 | 1.15× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,020.2 | 1,168.6 | 1.15× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,665.5 | 25,807.4 | 1.14× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 695.5 | 790.8 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,823.0 | 5,437.5 | 1.13× slower |
| vecdot **NumPy wins** | 1,024 elements | 791.6 | 888.9 | 1.12× slower |
| isinf **NumPy wins** | 1,024 elements | 599.2 | 672.6 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,451.5 | 20,702.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,093.5 | 19,033.5 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,038.4 | 69,837.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,040.5 | 18,871.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,118.5 | 18,913.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,129.5 | 21,034.0 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 604.2 | 663.4 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,892.0 | 5,370.5 | 1.10× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,103.8 | 75,591.3 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 939.5 | 1,023.0 | 1.09× slower |
| logical and **NumPy wins** | 1,024 elements | 1,593.2 | 1,728.0 | 1.08× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,564.1 | 10,330.3 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,074.5 | 18,399.5 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,207.3 | 69,805.2 | 1.07× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 615.7 | 657.2 | 1.07× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,072.5 | 5,412.0 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,066.5 | 1,131.2 | 1.06× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 595.2 | 628.1 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 87.4 | 1.05× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 597.3 | 628.3 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,000.8 | 15,775.5 | 1.05× slower |
| argmin **NumPy wins** | 1,024 elements | 1,117.3 | 1,174.0 | 1.05× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 5,114.0 | 5,365.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,682.0 | 20,576.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 86.4 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 85.7 | 1.04× slower |
| mod **NumPy wins** | 1,024 elements | 8,045.3 | 8,369.0 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,862.0 | 18,522.5 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,975.5 | 18,520.0 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 977.5 | 1,004.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 82.6 | 84.5 | 1.02× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,887.0 | 20,319.0 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 650.3 | 663.3 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 652.2 | 664.7 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 653.4 | 664.3 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,339.0 | 5,427.0 | 1.02× slower |
| remainder **NumPy wins** | 1,024 elements | 8,281.3 | 8,409.5 | 1.02× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 2,485.5 | 2,521.9 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 657.4 | 665.0 | 1.01× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,533.4 | 2,561.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.2 | 47.6 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,437.9 | 69,856.1 | 1.01× slower |
| integer operator.not equal | 1,024 elements, int64 | 656.7 | 656.3 | 1.00× faster |
| integer operator.absolute | 1,024 elements, int64 | 622.7 | 621.5 | 1.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,349.5 | 18,312.0 | 1.00× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,382.8 | 1,372.0 | 1.01× faster |
| integer maximum | 1,024 elements, int64 | 678.2 | 672.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,058.3 | 24,740.4 | 1.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 813.8 | 803.4 | 1.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,435.0 | 5,357.5 | 1.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,111.8 | 1,095.3 | 1.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,482.0 | 5,394.5 | 1.02× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,127.5 | 1,108.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,424.0 | 18,102.5 | 1.02× faster |
| integer minimum | 1,024 elements, int64 | 684.1 | 670.4 | 1.02× faster |
| Output reuse: less equal | 512 × 3, float64 | 791.3 | 772.8 | 1.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,546.0 | 5,400.5 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 683.1 | 657.2 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,451.1 | 60,985.1 | 1.04× faster |
| Array protocol: len | 1,024 int64 elements | 48.8 | 46.9 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,804.5 | 8,425.2 | 1.05× faster |
| log | 1,024 elements | 6,096.4 | 5,831.5 | 1.05× faster |
| integer operator.less equal | 1,024 elements, int64 | 687.6 | 657.0 | 1.05× faster |
| floor divide | 1,024 elements | 8,989.3 | 8,585.8 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,607.8 | 67,235.7 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 691.5 | 658.3 | 1.05× faster |
| integer operator.greater | 1,024 elements, int64 | 690.8 | 656.6 | 1.05× faster |
| Output reuse: arctan | 8 × 3, float64 | 512.7 | 482.9 | 1.06× faster |
| linalg.norm | 1,024 elements | 1,122.8 | 1,051.2 | 1.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,291.7 | 2,144.5 | 1.07× faster |
| pow | 1,024 elements | 17,081.5 | 15,913.4 | 1.07× faster |
| power | 1,024 elements | 17,095.4 | 15,915.7 | 1.07× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,878.2 | 2,666.8 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 213.6 | 197.1 | 1.08× faster |
| Array method: tolist | 3 elements | 125.4 | 115.4 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.0 | 128.6 | 1.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,454.0 | 4,993.0 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 924.0 | 844.0 | 1.09× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,420.1 | 7,677.8 | 1.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,601.3 | 3,281.6 | 1.10× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,207.0 | 16,580.5 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,481.0 | 4,987.0 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,447.2 | 7,681.4 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,452.1 | 7,684.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 286.7 | 260.6 | 1.10× faster |
| ptp | 1,024 elements | 2,395.9 | 2,170.2 | 1.10× faster |
| pow | 3 elements | 414.5 | 374.6 | 1.11× faster |
| in-place mod | 1,024 elements | 9,157.0 | 8,260.5 | 1.11× faster |
| power | 3 elements | 413.8 | 373.1 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 918.0 | 826.0 | 1.11× faster |
| log1p | 1,024 elements | 8,367.1 | 7,504.8 | 1.11× faster |
| Array method: transpose | 1,024 elements | 234.0 | 208.9 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,591.0 | 4,982.5 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,636.0 | 4,988.0 | 1.13× faster |
| Output reuse: log | 8 × 3, float64 | 506.5 | 447.8 | 1.13× faster |
| integer multiply | 1,024 elements, int64 | 748.0 | 661.2 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.9 | 154.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.5 | 121.9 | 1.14× faster |
| Array method: transpose | 3 elements | 234.9 | 206.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.9 | 121.1 | 1.14× faster |
| mod | 3 elements | 389.5 | 340.0 | 1.15× faster |
| remainder | 3 elements | 389.9 | 340.1 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 140.3 | 122.3 | 1.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 601.4 | 523.3 | 1.15× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,027.0 | 893.0 | 1.15× faster |
| arctan2 | 1,024 elements | 16,683.7 | 14,483.7 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.4 | 347.5 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 119.0 | 1.16× faster |
| normalize | 1,024 elements | 2,792.2 | 2,414.0 | 1.16× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 989.0 | 854.0 | 1.16× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,822.5 | 3,283.5 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,738.5 | 1,491.0 | 1.17× faster |
| exp | 1,024 elements | 6,014.4 | 5,149.5 | 1.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,087.1 | 17,195.8 | 1.17× faster |
| divmod | 1,024 elements | 10,152.3 | 8,679.4 | 1.17× faster |
| Array method: tolist | 1,024 elements | 15,103.9 | 12,897.7 | 1.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,384.7 | 1,173.6 | 1.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,716.5 | 3,144.0 | 1.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,809.9 | 10,796.2 | 1.19× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,143.8 | 1,799.3 | 1.19× faster |
| operator.divmod | 1,024 elements | 10,106.3 | 8,446.8 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 505.6 | 421.0 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,217.5 | 5,158.5 | 1.21× faster |
| trunc | 3 elements | 375.5 | 311.5 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,099.2 | 8,372.8 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.3 | 88.9 | 1.21× faster |
| log2 | 1,024 elements | 7,426.6 | 6,152.3 | 1.21× faster |
| interp | 1,024 elements | 7,380.0 | 6,109.2 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 3,550.5 | 1.21× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,304.0 | 2,720.0 | 1.21× faster |
| square | 3 elements | 378.9 | 310.3 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,191.0 | 5,062.5 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,922.5 | 2,389.0 | 1.22× faster |
| Output reuse: log1p | 8 × 3, float64 | 587.1 | 479.7 | 1.22× faster |
| floor divide | 3 elements | 391.9 | 320.2 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,828.0 | 3,124.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,804.0 | 3,099.0 | 1.23× faster |
| Output reuse: log2 | 8 × 3, float64 | 538.6 | 438.5 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 388.2 | 315.8 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,620.5 | 3,752.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,867.0 | 3,139.5 | 1.23× faster |
| Array method: astype | 1,024 elements | 788.8 | 639.4 | 1.23× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 986.0 | 798.0 | 1.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,687.5 | 2,950.0 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,061.8 | 845.4 | 1.26× faster |
| Output reuse: exp | 512 × 3, float64 | 8,634.9 | 6,867.3 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 503.7 | 400.3 | 1.26× faster |
| Output reuse: trunc | 8 × 3, float64 | 409.7 | 325.3 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,423.5 | 3,496.0 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,870.7 | 45,730.3 | 1.27× faster |
| Output reuse: arcsin | 8 × 3, float64 | 594.7 | 469.3 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,705.3 | 51,047.8 | 1.27× faster |
| Output reuse: invert | 512 × 3, int64 | 694.6 | 547.3 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,805.0 | 6,936.0 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 595.8 | 468.7 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,751.0 | 2,950.0 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,802.9 | 8,490.2 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,583.1 | 9,863.0 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,566.3 | 9,839.4 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 771.0 | 600.1 | 1.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.8 | 270.6 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,503.5 | 6,596.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,614.6 | 9,765.4 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,338.1 | 1,032.4 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,239.4 | 951.5 | 1.30× faster |
| random.randint | 1,024 elements | 11,429.5 | 8,753.7 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,911.0 | 2,985.0 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.6 | 420.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,492.0 | 6,475.5 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,592.5 | 5,026.5 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,585.5 | 5,009.5 | 1.31× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,249.0 | 948.5 | 1.32× faster |
| clip | 1,024 elements | 2,275.3 | 1,722.8 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,089.0 | 824.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,695.0 | 5,046.0 | 1.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,155.1 | 866.5 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,077.5 | 2,307.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,731.5 | 5,040.0 | 1.34× faster |
| subtract | 1,024 elements | 685.1 | 511.7 | 1.34× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,131.3 | 13,499.3 | 1.34× faster |
| Array method: reshape | 1,024 elements | 207.5 | 154.4 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,850.0 | 6,581.0 | 1.34× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,382.0 | 1,027.5 | 1.35× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,378.4 | 1,024.4 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,455.6 | 1,074.2 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,980.0 | 2,928.0 | 1.36× faster |
| square | 1,024 elements | 636.8 | 468.4 | 1.36× faster |
| signbit | 1,024 elements | 542.2 | 398.8 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.3 | 117.8 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 161.0 | 117.5 | 1.37× faster |
| multiply | 1,024 elements | 702.9 | 512.4 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,030.5 | 2,930.0 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,192.2 | 862.9 | 1.38× faster |
| amax | 1,024 elements | 1,431.4 | 1,032.9 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.3 | 272.7 | 1.39× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,089.9 | 785.5 | 1.39× faster |
| hypot | 1,024 elements | 9,085.1 | 6,537.3 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,214.5 | 3,031.5 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,469.7 | 1,053.1 | 1.40× faster |
| amin | 1,024 elements | 1,442.8 | 1,033.8 | 1.40× faster |
| expm1 | 1,024 elements | 7,460.6 | 5,321.4 | 1.40× faster |
| Array method: ravel | 3 elements | 138.1 | 98.1 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,127.5 | 3,639.2 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,009.5 | 6,394.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,424.5 | 1,010.0 | 1.41× faster |
| squeeze | 1 × 3 | 284.5 | 201.4 | 1.41× faster |
| sin out | 512 elements | 4,002.4 | 2,815.9 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,565.0 | 1,100.5 | 1.42× faster |
| Output reuse: power | 8 × 3, float64 | 1,009.2 | 709.2 | 1.42× faster |
| random.seed | seed value | 1,389.5 | 975.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,444.5 | 14,338.5 | 1.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 837.3 | 587.2 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,287.2 | 5,809.9 | 1.43× faster |
| Array method: ravel | 1,024 elements | 138.1 | 96.8 | 1.43× faster |
| nonzero | 1,024 elements | 2,900.8 | 2,025.7 | 1.43× faster |
| integer subtract | 1,024 elements, int64 | 653.7 | 456.1 | 1.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 525.8 | 366.8 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,682.0 | 3,251.5 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,371.5 | 6,508.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 8,371.8 | 5,811.4 | 1.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 790.0 | 546.0 | 1.45× faster |
| interp.periodic | 1,024 elements | 38,397.2 | 26,478.2 | 1.45× faster |
| log10 | 1,024 elements | 9,346.0 | 6,439.6 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,743.7 | 1,200.4 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,693.5 | 2,538.0 | 1.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,833.7 | 3,313.9 | 1.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,198.0 | 2,876.5 | 1.46× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,552.1 | 7,913.9 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,748.5 | 2,567.0 | 1.46× faster |
| float64 | scalar 3 | 132.3 | 90.6 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 995.7 | 680.8 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,681.5 | 2,515.5 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 2,917.5 | 1.46× faster |
| float64 | scalar 1,024 | 132.3 | 90.1 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,478.5 | 1,006.0 | 1.47× faster |
| take | 1,024 elements | 2,294.1 | 1,555.3 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,859.5 | 3,290.0 | 1.48× faster |
| integer add | 1,024 elements, int64 | 650.7 | 440.1 | 1.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,057.2 | 715.0 | 1.48× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,734.7 | 2,518.6 | 1.48× faster |
| Array method: reshape | 3 elements | 207.6 | 139.9 | 1.48× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,457.5 | 981.0 | 1.49× faster |
| add | 1,024 elements | 769.7 | 517.7 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 251.9 | 169.4 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,873.7 | 17,393.3 | 1.49× faster |
| concatenate | 1,024 elements | 995.2 | 668.9 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,183.5 | 2,138.5 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,633.5 | 3,112.0 | 1.49× faster |
| frombuffer.writable | 3 elements | 253.4 | 169.9 | 1.49× faster |
| atleast 1d | 3 elements | 244.2 | 163.6 | 1.49× faster |
| Arguments: fromiter count | 512 Python integers | 10,393.2 | 6,944.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,284.5 | 858.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,056.8 | 704.3 | 1.50× faster |
| frombuffer | 1,024 elements | 250.2 | 166.7 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,243.0 | 14,817.0 | 1.50× faster |
| iterable | 1,024 elements | 126.7 | 84.2 | 1.50× faster |
| fromiter | 1,024 elements | 19,970.2 | 13,265.5 | 1.51× faster |
| frombuffer | 3 elements | 250.7 | 166.5 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,213.0 | 14,738.5 | 1.51× faster |
| abs | 1,024 elements | 575.8 | 381.1 | 1.51× faster |
| atleast 1d | 1,024 elements | 246.2 | 162.8 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,062.0 | 2,024.5 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,713.0 | 11,037.0 | 1.51× faster |
| Arguments: take wrap | 8 × 3, float64 | 986.7 | 651.5 | 1.51× faster |
| iterable | 3 elements | 127.0 | 83.8 | 1.52× faster |
| Output reuse: sinh | 8 × 3, float64 | 706.3 | 466.0 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 979.8 | 644.7 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,882.0 | 14,394.5 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,442.0 | 948.5 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,513.0 | 992.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,662.0 | 3,056.0 | 1.53× faster |
| integer operator.multiply | 1,024 elements, int64 | 799.8 | 523.9 | 1.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,548.7 | 17,373.4 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.0 | 306.3 | 1.53× faster |
| concatenate | 3 elements | 578.5 | 377.8 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,380.2 | 1,553.1 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,137.0 | 14,438.0 | 1.53× faster |
| zeros | 1,024 elements | 284.9 | 185.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,920.0 | 14,262.5 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,216.5 | 12,429.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,322.1 | 3,436.7 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.0 | 303.1 | 1.55× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 830.1 | 534.8 | 1.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,186.5 | 12,352.5 | 1.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,644.9 | 8,782.7 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,229.7 | 17,518.5 | 1.55× faster |
| integer true divide | 1,024 elements, int64 | 2,420.4 | 1,554.6 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 773.1 | 495.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,608.5 | 2,954.0 | 1.56× faster |
| absolute | 1,024 elements | 596.2 | 381.6 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,540.5 | 985.0 | 1.56× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,002.8 | 638.6 | 1.57× faster |
| bitwise xor | 1,024 elements | 667.6 | 425.0 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,370.0 | 2,145.0 | 1.57× faster |
| Arguments: fromiter count | 8 Python integers | 697.4 | 443.8 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,489.5 | 947.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,336.5 | 2,118.5 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,118.5 | 14,010.5 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 407.1 | 257.6 | 1.58× faster |
| where(condition): 1d | 8 elements | 372.8 | 235.7 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,973.0 | 2,510.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,017.0 | 2,535.0 | 1.58× faster |
| Output reuse: sin | 512 × 3, float64 | 10,306.6 | 6,496.7 | 1.59× faster |
| integer negative | 1,024 elements, int64 | 514.5 | 323.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,470.0 | 5,322.0 | 1.59× faster |
| flip | 3 elements | 414.8 | 260.5 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,128.5 | 3,216.5 | 1.59× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,610.5 | 1,010.0 | 1.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 928.5 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,429.5 | 3,402.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,285.5 | 13,959.0 | 1.60× faster |
| flip | 1,024 elements | 415.0 | 259.8 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,173.0 | 1,979.5 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.5 | 934.0 | 1.61× faster |
| flatnonzero | 1,024 elements | 3,394.0 | 2,113.3 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.4 | 241.4 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,787.0 | 5,460.0 | 1.61× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,423.0 | 884.0 | 1.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,506.0 | 935.0 | 1.61× faster |
| nvarray | 3 elements | 170.1 | 105.6 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,071.0 | 3,148.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,776.0 | 12,274.0 | 1.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,512.0 | 938.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 710.4 | 440.1 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,983.0 | 3,086.5 | 1.61× faster |
| array equiv | 1,024 elements | 1,851.0 | 1,146.2 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,483.2 | 1,537.3 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,325.5 | 11,943.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,240.0 | 765.5 | 1.62× faster |
| array equal | 1,024 elements | 1,611.6 | 994.8 | 1.62× faster |
| invert | 1,024 elements | 551.8 | 340.2 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,509.0 | 929.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,226.5 | 2,600.0 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,514.5 | 929.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,692.5 | 11,466.0 | 1.63× faster |
| operator.xor | 1,024 elements | 656.7 | 402.3 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,257.5 | 16,059.5 | 1.64× faster |
| zeros | 3 elements | 169.5 | 103.6 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,146.5 | 1,310.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,877.0 | 12,124.5 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,309.0 | 11,709.5 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,063.5 | 11,558.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.0 | 776.0 | 1.65× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 985.5 | 596.0 | 1.65× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,313.5 | 794.0 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,466.0 | 2,092.5 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 975.9 | 588.6 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 424.0 | 255.5 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 678.7 | 408.4 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,496.0 | 2,103.0 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 603.5 | 1.66× faster |
| Arguments: take clip | 512 × 3, float64 | 2,443.3 | 1,464.8 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,549.0 | 11,109.5 | 1.67× faster |
| empty | 3 elements | 167.5 | 100.2 | 1.67× faster |
| Output reuse: cos | 512 × 3, float64 | 10,706.5 | 6,389.5 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.7 | 467.3 | 1.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.5 | 792.0 | 1.68× faster |
| empty | 1,024 elements | 197.9 | 117.8 | 1.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 899.3 | 535.3 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,462.0 | 869.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,344.0 | 2,580.5 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,079.5 | 16,080.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,093.0 | 4,800.0 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 738.5 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 763.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,665.0 | 5,129.5 | 1.69× faster |
| ndim | 1,024 elements | 180.8 | 106.7 | 1.69× faster |
| Output reuse: multiply | 512 × 3, float64 | 996.8 | 587.3 | 1.70× faster |
| fromiter | 3 elements | 529.3 | 311.4 | 1.70× faster |
| indices | 32 × 32 | 3,144.5 | 1,849.0 | 1.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,373.0 | 1,982.0 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,503.2 | 882.7 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 714.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,976.3 | 1,746.1 | 1.70× faster |
| ndim | 3 elements | 182.2 | 106.8 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,751.5 | 1,025.5 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.5 | 714.5 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.5 | 728.0 | 1.71× faster |
| integer operator.add | 1,024 elements, int64 | 698.2 | 408.1 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,628.5 | 2,120.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.0 | 782.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,359.5 | 4,878.0 | 1.71× faster |
| var | 1,024 elements | 10,357.9 | 6,042.1 | 1.71× faster |
| bitwise or | 1,024 elements | 661.0 | 385.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,610.5 | 5,010.5 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,281.0 | 744.0 | 1.72× faster |
| bitwise and | 1,024 elements | 661.2 | 383.9 | 1.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,845.0 | 2,231.0 | 1.72× faster |
| nvarray | 1,024 elements | 291.2 | 168.8 | 1.73× faster |
| copysign | 3 elements | 397.2 | 229.9 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,823.5 | 14,319.0 | 1.73× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,503.0 | 866.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,431.5 | 3,699.0 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.5 | 726.5 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.5 | 754.0 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.0 | 700.5 | 1.74× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 719.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 400.0 | 229.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,741.0 | 2,714.0 | 1.75× faster |
| diagonal | 32 × 32 | 620.1 | 354.6 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,584.5 | 3,190.5 | 1.75× faster |
| diagonal | 1 × 3 | 623.2 | 356.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 421.1 | 240.3 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,092.0 | 2,899.5 | 1.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,218.5 | 14,909.5 | 1.76× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,151.5 | 654.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,725.0 | 3,816.0 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.0 | 651.0 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.5 | 742.5 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 503.5 | 284.7 | 1.77× faster |
| add | 3 elements | 370.2 | 209.0 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.5 | 716.5 | 1.77× faster |
| empty like | 3 elements | 280.8 | 158.4 | 1.77× faster |
| var | 3 elements | 8,626.0 | 4,862.7 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,611.0 | 908.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,127.5 | 2,886.0 | 1.78× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,417.5 | 797.0 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 444.0 | 249.5 | 1.78× faster |
| in-place floor divide | 1,024 elements | 2,152.0 | 1,208.0 | 1.78× faster |
| multiply | 3 elements | 369.3 | 207.3 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,338.5 | 1,873.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 11,190.9 | 6,274.8 | 1.78× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,169.6 | 1,773.9 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,268.0 | 1,268.0 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,878.1 | 1,049.8 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,837.5 | 2,144.0 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.5 | 736.0 | 1.79× faster |
| subtract | 3 elements | 368.1 | 205.6 | 1.79× faster |
| in-place right shift | 1,024 elements | 1,454.5 | 810.5 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.5 | 615.0 | 1.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,009.0 | 561.0 | 1.80× faster |
| Output reuse: add | 8 × 3, float64 | 614.4 | 341.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 444.3 | 246.6 | 1.80× faster |
| size | 1,024 elements | 218.2 | 121.1 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 730.3 | 405.3 | 1.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,483.5 | 15,243.0 | 1.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,169.5 | 3,976.1 | 1.80× faster |
| fabs | 3 elements | 362.3 | 200.9 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,283.5 | 711.0 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 728.9 | 403.6 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,287.5 | 712.5 | 1.81× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,664.5 | 921.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,623.5 | 2,554.0 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.5 | 627.5 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 451.4 | 248.4 | 1.82× faster |
| size | 3 elements | 218.9 | 120.4 | 1.82× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,038.0 | 570.5 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,149.0 | 14,371.5 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 725.0 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,399.0 | 13,944.5 | 1.82× faster |
| negative | 1,024 elements | 536.6 | 294.6 | 1.82× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,033.0 | 9,351.0 | 1.82× faster |
| column stack | 1,024 elements | 2,591.6 | 1,420.7 | 1.82× faster |
| atleast 2d | 1,024 elements | 466.9 | 255.8 | 1.83× faster |
| bitwise invert | 1,024 elements | 547.8 | 300.1 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.5 | 600.5 | 1.83× faster |
| Array method: all | 1,024 elements | 1,266.5 | 692.6 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 405.4 | 221.5 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,057.0 | 10,411.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,333.5 | 2,907.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,648.5 | 898.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,245.5 | 5,039.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,295.0 | 705.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,192.5 | 2,279.5 | 1.84× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,155.8 | 628.3 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 425.0 | 231.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,033.5 | 10,344.5 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 377.6 | 205.2 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,292.0 | 9,938.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,925.5 | 2,131.5 | 1.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,217.0 | 660.5 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 584.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,736.0 | 2,569.0 | 1.84× faster |
| bincount | 3 elements | 351.4 | 190.6 | 1.84× faster |
| Output reuse: divide | 8 × 3, float64 | 607.8 | 329.5 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,518.5 | 10,033.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 444.0 | 240.5 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.0 | 718.0 | 1.85× faster |
| fmax | 3 elements | 433.3 | 234.5 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,340.0 | 12,620.0 | 1.85× faster |
| atleast 2d | 3 elements | 472.9 | 255.4 | 1.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,831.0 | 2,066.5 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,119.5 | 2,221.5 | 1.85× faster |
| sinh | 1,024 elements | 13,906.8 | 7,498.7 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 432.5 | 233.0 | 1.86× faster |
| integer operator.negative | 1,024 elements, int64 | 583.3 | 314.2 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.5 | 712.5 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.5 | 714.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,474.5 | 1,866.5 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,235.5 | 1.86× faster |
| fmin | 3 elements | 438.8 | 235.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,591.0 | 2,462.5 | 1.86× faster |
| bitwise not | 1,024 elements | 555.0 | 297.6 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,288.0 | 690.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.5 | 733.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,055.5 | 2,168.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,276.5 | 681.5 | 1.87× faster |
| expm1 | 3 elements | 376.2 | 200.8 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,290.0 | 2,286.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,560.0 | 9,358.5 | 1.88× faster |
| searchsorted | 1,024 elements | 13,606.3 | 7,242.1 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,155.0 | 2,210.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,021.0 | 11,179.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,095.0 | 2,177.0 | 1.88× faster |
| array | 3 elements | 345.9 | 183.8 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,446.5 | 2,893.5 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,818.0 | 2,557.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.5 | 630.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,194.0 | 2,755.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,606.8 | 2,443.1 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,898.5 | 2,065.5 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,970.0 | 3,162.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,512.5 | 5,037.5 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,044.5 | 2,139.5 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,863.0 | 985.5 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.5 | 584.5 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,209.0 | 638.5 | 1.89× faster |
| Array method: copy | 3 elements | 241.8 | 127.6 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,063.5 | 13,753.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,290.5 | 2,259.0 | 1.90× faster |
| Output reuse: sign | 8 × 3, float64 | 407.6 | 214.5 | 1.90× faster |
| log2 | 3 elements | 379.2 | 199.5 | 1.90× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.5 | 205.4 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.5 | 583.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,134.0 | 3,218.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,686.5 | 3,503.0 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 592.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,316.0 | 2,779.5 | 1.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.5 | 588.0 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 726.6 | 379.0 | 1.92× faster |
| in-place power | 1,024 elements | 918.0 | 478.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,727.0 | 1,941.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,898.5 | 1,509.5 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,799.5 | 12,390.0 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,057.5 | 550.5 | 1.92× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 589.0 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,359.0 | 707.0 | 1.92× faster |
| Output reuse: arccos | 8 × 3, float64 | 574.0 | 298.6 | 1.92× faster |
| log1p | 3 elements | 381.2 | 198.3 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,582.0 | 12,759.5 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 681.5 | 353.7 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,902.0 | 2,543.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,549.5 | 11,689.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,165.0 | 2,159.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,862.5 | 2,519.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,864.5 | 3,543.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,504.0 | 1,808.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,711.5 | 2,947.5 | 1.94× faster |
| arctan | 3 elements | 375.0 | 193.5 | 1.94× faster |
| logical xor | 3 elements | 374.0 | 192.8 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,718.0 | 2,946.5 | 1.94× faster |
| arcsin | 3 elements | 375.9 | 193.7 | 1.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,864.2 | 13,838.8 | 1.94× faster |
| log | 3 elements | 377.9 | 194.1 | 1.95× faster |
| Output reuse: subtract | 8 × 3, float64 | 622.9 | 319.5 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,205.0 | 618.0 | 1.95× faster |
| Array method: flatten | 3 elements | 250.9 | 128.6 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,450.6 | 743.4 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,585.0 | 812.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,941.0 | 2,530.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,500.0 | 11,008.5 | 1.95× faster |
| log10 | 3 elements | 382.7 | 195.6 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 664.5 | 339.5 | 1.96× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.5 | 581.5 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 289.8 | 147.7 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 611.5 | 1.96× faster |
| Output reuse: cos | 8 × 3, float64 | 526.4 | 268.2 | 1.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,063.5 | 12,257.0 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.5 | 2,174.5 | 1.96× faster |
| Output reuse: floor | 8 × 3, float64 | 391.3 | 199.1 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,609.5 | 11,501.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,398.5 | 1,728.5 | 1.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,361.0 | 692.0 | 1.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.5 | 573.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,110.0 | 2,595.0 | 1.97× faster |
| operator.divmod | 3 elements | 998.8 | 507.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,744.5 | 2,407.5 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,114.0 | 2,590.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,096.0 | 11,154.5 | 1.98× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,669.5 | 842.5 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,273.5 | 1,651.0 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,187.0 | 598.5 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,002.0 | 2,522.0 | 1.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 560.5 | 1.99× faster |
| sinh | 3 elements | 398.1 | 200.3 | 1.99× faster |
| rint | 3 elements | 366.3 | 184.3 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.5 | 2,865.0 | 1.99× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,597.5 | 10,850.5 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,172.5 | 589.0 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,501.5 | 1,758.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,033.0 | 2,526.5 | 1.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,367.0 | 685.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,554.5 | 777.5 | 2.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,020.9 | 10,505.7 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.0 | 576.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,467.5 | 733.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,053.5 | 1,525.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 770.8 | 384.5 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 379.0 | 189.0 | 2.01× faster |
| logical or | 3 elements | 377.8 | 188.1 | 2.01× faster |
| exp | 3 elements | 384.5 | 191.3 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 724.4 | 360.1 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,844.0 | 2,407.5 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,688.0 | 838.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,654.5 | 11,249.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,162.0 | 2,561.5 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,442.0 | 715.0 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 692.0 | 343.0 | 2.02× faster |
| empty like | 1,024 elements | 313.4 | 155.3 | 2.02× faster |
| sin out | 8 elements | 428.7 | 212.3 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,650.0 | 11,214.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,891.5 | 2,915.5 | 2.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.5 | 552.5 | 2.02× faster |
| integer operator.invert | 1,024 elements, int64 | 585.0 | 289.1 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 401.6 | 198.4 | 2.02× faster |
| divide | 3 elements | 357.4 | 176.5 | 2.02× faster |
| true divide | 3 elements | 357.9 | 176.7 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 401.2 | 198.0 | 2.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,995.5 | 1,970.9 | 2.03× faster |
| degrees | 3 elements | 329.6 | 162.5 | 2.03× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,035.5 | 1,003.5 | 2.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.5 | 563.5 | 2.03× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.5 | 546.0 | 2.03× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,333.5 | 655.5 | 2.03× faster |
| Output reuse: sin | 8 × 3, float64 | 547.0 | 268.8 | 2.03× faster |
| rad2deg | 3 elements | 327.7 | 161.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,769.0 | 2,342.5 | 2.04× faster |
| fmin.different | 3 elements | 401.2 | 197.0 | 2.04× faster |
| arange | 1,024 elements | 684.1 | 335.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,246.5 | 10,893.5 | 2.04× faster |
| deg2rad | 3 elements | 327.0 | 160.0 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 406.3 | 198.8 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 405.5 | 198.4 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,376.5 | 673.0 | 2.05× faster |
| cumprod | 1,024 elements | 5,175.5 | 2,530.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,972.5 | 2,919.5 | 2.05× faster |
| radians | 3 elements | 327.0 | 159.7 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,533.0 | 2,700.5 | 2.05× faster |
| 2D vector addition | pre-existing rows | 406.1 | 198.2 | 2.05× faster |
| 3D vector addition | pre-existing rows | 406.9 | 198.5 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 647.4 | 315.8 | 2.05× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.5 | 556.0 | 2.05× faster |
| array split | 1,024 elements | 5,663.3 | 2,757.6 | 2.05× faster |
| Output reuse: minimum | 8 × 3, float64 | 630.9 | 306.9 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,875.0 | 3,829.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,109.0 | 1,508.5 | 2.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.0 | 549.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,123.5 | 10,719.5 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.0 | 1,850.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,546.7 | 2,685.2 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,195.0 | 577.5 | 2.07× faster |
| arcsinh | 3 elements | 402.5 | 194.4 | 2.07× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,321.1 | 1,120.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,632.5 | 3,681.5 | 2.07× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,083.2 | 522.3 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 898.5 | 432.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,119.5 | 2,940.5 | 2.08× faster |
| Arguments: interp period | 512 elements | 16,354.9 | 7,852.7 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,517.0 | 2,167.5 | 2.08× faster |
| prod | 1,024 elements | 2,385.8 | 1,143.3 | 2.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 635.1 | 304.3 | 2.09× faster |
| arange | 3 elements | 355.5 | 170.1 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,795.5 | 3,248.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,850.0 | 884.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,554.0 | 2,174.0 | 2.09× faster |
| signbit | 3 elements | 368.3 | 175.8 | 2.09× faster |
| integer divmod | 3 elements, int64 | 949.9 | 453.2 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,682.0 | 1,756.5 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.0 | 546.5 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,521.0 | 5,970.5 | 2.10× faster |
| split | 1,024 elements | 6,120.0 | 2,916.2 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 711.5 | 338.5 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.0 | 552.5 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,391.5 | 1,609.5 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,152.5 | 1,494.5 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,328.5 | 1,574.5 | 2.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,713.2 | 5,539.9 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,302.5 | 1,558.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 711.5 | 335.5 | 2.12× faster |
| Output reuse: take | 512 × 3, float64 | 3,511.1 | 1,653.7 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.0 | 547.0 | 2.13× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,986.9 | 933.4 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 817.0 | 383.5 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,816.5 | 3,195.5 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,944.5 | 911.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.5 | 567.5 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,898.0 | 1,355.5 | 2.14× faster |
| isneginf | 1,024 elements | 1,764.0 | 823.9 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 386.0 | 179.6 | 2.15× faster |
| Output reuse: tan | 8 × 3, float64 | 570.7 | 264.8 | 2.16× faster |
| integer remainder | 3 elements, int64 | 384.9 | 178.1 | 2.16× faster |
| integer mod | 3 elements, int64 | 385.3 | 177.9 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,740.5 | 1,727.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 514.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,261.0 | 581.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,730.5 | 1,718.5 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,956.5 | 899.0 | 2.18× faster |
| copy | 3 elements | 429.4 | 197.3 | 2.18× faster |
| Array method: astype | 3 elements | 309.5 | 142.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,858.5 | 1,769.0 | 2.18× faster |
| cos | 3 elements | 342.1 | 156.8 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,871.5 | 2,231.0 | 2.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,158.6 | 1,446.0 | 2.18× faster |
| arcsinh | 1,024 elements | 17,021.6 | 7,784.1 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,478.5 | 676.0 | 2.19× faster |
| unique: return counts | 512 elements | 11,960.4 | 5,464.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,626.0 | 2,113.0 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,563.5 | 2,078.5 | 2.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,439.0 | 5,662.9 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,149.0 | 977.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,670.0 | 2,122.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 858.5 | 390.0 | 2.20× faster |
| Output reuse: signbit | 8 × 3, float64 | 383.8 | 174.3 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 803.0 | 364.5 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,900.5 | 3,130.5 | 2.20× faster |
| Output reuse: invert | 8 × 3, int64 | 380.5 | 172.6 | 2.20× faster |
| sin | 3 elements | 342.9 | 155.2 | 2.21× faster |
| right shift | 3 elements | 363.2 | 164.3 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,457.5 | 1,563.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,863.0 | 2,198.5 | 2.21× faster |
| Output reuse: round | 8 × 3, float64 | 935.2 | 422.6 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.1 | 181.2 | 2.21× faster |
| isnan | 3 elements | 378.6 | 170.4 | 2.22× faster |
| Output reuse: isinf | 8 × 3, float64 | 398.3 | 179.1 | 2.22× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,975.0 | 11,230.0 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,111.5 | 1,399.0 | 2.22× faster |
| sqrt out | 8 elements | 370.6 | 166.6 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 557.5 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 823.4 | 369.6 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,860.0 | 1,732.5 | 2.23× faster |
| integer greater | 3 elements, int64 | 367.2 | 164.8 | 2.23× faster |
| bitwise or | 3 elements | 364.1 | 163.3 | 2.23× faster |
| arctan2 | 3 elements | 422.0 | 189.2 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,494.0 | 1,566.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,384.0 | 7,786.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 783.0 | 350.5 | 2.23× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,441.0 | 645.0 | 2.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,262.0 | 1,012.0 | 2.24× faster |
| bitwise xor | 3 elements | 364.2 | 162.9 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.5 | 553.5 | 2.24× faster |
| bitwise and | 3 elements | 364.0 | 162.8 | 2.24× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.8 | 179.2 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,981.0 | 2,226.5 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,791.5 | 800.5 | 2.24× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,379.0 | 616.0 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 367.9 | 164.2 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 739.5 | 330.0 | 2.24× faster |
| integer less equal | 3 elements, int64 | 366.7 | 163.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,846.5 | 2,160.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,327.0 | 1,481.5 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,131.8 | 1,838.8 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,232.5 | 548.5 | 2.25× faster |
| integer equal | 3 elements, int64 | 367.0 | 163.3 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 890.0 | 396.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,854.0 | 2,156.5 | 2.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 731.8 | 325.1 | 2.25× faster |
| array split | 3 elements | 4,955.7 | 2,200.9 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,264.5 | 561.5 | 2.25× faster |
| isfinite | 3 elements | 383.9 | 170.4 | 2.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 735.2 | 326.3 | 2.25× faster |
| isinf | 3 elements | 385.1 | 170.9 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 882.5 | 391.5 | 2.25× faster |
| linspace: dtype=int64 | 512 samples | 6,854.1 | 3,039.2 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.5 | 561.5 | 2.26× faster |
| integer less | 3 elements, int64 | 367.1 | 162.7 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 809.0 | 358.5 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.0 | 553.0 | 2.26× faster |
| left shift | 3 elements | 368.4 | 163.2 | 2.26× faster |
| integer not equal | 3 elements, int64 | 366.7 | 162.4 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,417.0 | 1,956.0 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,822.0 | 2,133.0 | 2.26× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,990.7 | 1,321.7 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,338.5 | 591.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 877.0 | 387.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 906.5 | 400.0 | 2.27× faster |
| Array method: copy | 1,024 elements | 417.6 | 184.2 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,459.5 | 1,964.5 | 2.27× faster |
| arccos | 3 elements | 337.2 | 148.5 | 2.27× faster |
| squared distance | 1,024 elements | 1,598.6 | 703.9 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,021.0 | 2,207.5 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 392.0 | 172.3 | 2.28× faster |
| floor | 3 elements | 338.8 | 148.8 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,402.5 | 1,932.0 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 580.5 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,793.5 | 1,223.5 | 2.28× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,301.0 | 11,073.5 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.5 | 566.0 | 2.29× faster |
| hypot | 3 elements | 376.4 | 164.6 | 2.29× faster |
| not equal | 3 elements | 377.7 | 165.1 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,468.0 | 1,514.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,962.0 | 2,164.5 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 670.0 | 292.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,032.5 | 2,192.5 | 2.30× faster |
| less equal | 3 elements | 377.6 | 164.0 | 2.30× faster |
| transpose | 16 × 64 | 360.1 | 156.3 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,382.5 | 600.0 | 2.30× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 674.0 | 292.5 | 2.30× faster |
| greater equal | 3 elements | 378.9 | 164.4 | 2.30× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,958.8 | 1,717.5 | 2.30× faster |
| equal | 3 elements | 379.4 | 164.4 | 2.31× faster |
| Output reuse: positive | 8 × 3, float64 | 389.9 | 168.9 | 2.31× faster |
| greater | 3 elements | 379.4 | 164.3 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,053.5 | 2,188.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,579.5 | 1,548.5 | 2.31× faster |
| Output reuse: negative | 8 × 3, float64 | 392.6 | 169.7 | 2.31× faster |
| integer add | 3 elements, int64 | 363.1 | 156.9 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 655.0 | 283.0 | 2.31× faster |
| ceil | 3 elements | 338.9 | 146.3 | 2.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,003.0 | 7,764.5 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,168.5 | 1,797.0 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,251.5 | 539.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 840.0 | 362.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,230.5 | 2,254.0 | 2.32× faster |
| integer power | 3 elements, int64 | 381.0 | 164.1 | 2.32× faster |
| less | 3 elements | 380.5 | 163.7 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,348.5 | 580.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 643.0 | 276.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,317.5 | 564.5 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.0 | 501.5 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 677.5 | 290.0 | 2.34× faster |
| integer pow | 3 elements, int64 | 380.9 | 163.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,107.5 | 7,748.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 827.0 | 353.5 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 551.0 | 2.34× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,319.0 | 562.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 655.0 | 279.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 728.0 | 310.0 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.5 | 557.5 | 2.35× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 672.0 | 286.0 | 2.35× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 835.5 | 355.5 | 2.35× faster |
| isscalar | 3 elements | 676.1 | 287.3 | 2.35× faster |
| minimum | 3 elements | 380.9 | 161.8 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,083.0 | 2,158.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 401.2 | 170.3 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 547.5 | 2.36× faster |
| maximum | 3 elements | 381.0 | 161.7 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,163.5 | 10,675.5 | 2.36× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,502.0 | 11,227.7 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,245.5 | 8,146.0 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,340.5 | 567.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,995.0 | 843.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,406.0 | 11,156.5 | 2.37× faster |
| Array method: flatten | 1,024 elements | 438.8 | 185.2 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 535.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,584.5 | 668.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,946.5 | 1,243.0 | 2.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,937.5 | 1,659.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,399.5 | 8,168.0 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,244.0 | 7,254.5 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,048.0 | 1,701.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,806.5 | 7,896.5 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,350.1 | 986.7 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,350.0 | 986.4 | 2.38× faster |
| logical and | 3 elements | 377.0 | 158.2 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.5 | 487.5 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.5 | 530.5 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 391.8 | 163.8 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,592.5 | 11,103.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,377.5 | 575.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.0 | 558.0 | 2.40× faster |
| split | 3 elements | 5,512.7 | 2,299.7 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,021.0 | 1,260.0 | 2.40× faster |
| copysign | 1,024 elements | 1,257.2 | 524.0 | 2.40× faster |
| divmod | 3 elements | 926.8 | 386.1 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,293.0 | 2,205.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.0 | 543.0 | 2.40× faster |
| nonzero | 3 elements | 505.1 | 210.2 | 2.40× faster |
| isscalar | 1,024 elements | 675.6 | 281.1 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,345.0 | 559.0 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,335.5 | 555.0 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.5 | 558.0 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 884.3 | 367.1 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,469.9 | 1,024.2 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 702.5 | 291.0 | 2.41× faster |
| result type | 3 elements | 183.2 | 75.6 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 392.6 | 161.8 | 2.43× faster |
| result type | 1,024 elements | 183.2 | 75.5 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,376.0 | 567.0 | 2.43× faster |
| operator.floordiv | 3 elements | 420.0 | 172.7 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,762.0 | 1,546.0 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 413.2 | 169.8 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,627.0 | 668.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,077.0 | 10,713.0 | 2.43× faster |
| Arguments: tobytes order | 8 × 3, float64 | 370.6 | 152.0 | 2.44× faster |
| shape | 3 elements | 205.8 | 84.4 | 2.44× faster |
| vstack | 1,024 elements | 2,293.0 | 940.1 | 2.44× faster |
| integer operator.power | 1,024 elements, int64 | 2,403.1 | 984.9 | 2.44× faster |
| Output reuse: hypot | 8 × 3, float64 | 808.6 | 331.0 | 2.44× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,345.6 | 1,368.8 | 2.44× faster |
| transpose | 1 × 3 | 358.1 | 146.4 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,258.5 | 3,375.5 | 2.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,340.5 | 547.5 | 2.45× faster |
| where | 1,024 elements | 1,687.7 | 688.8 | 2.45× faster |
| tan | 3 elements | 390.7 | 159.2 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,546.0 | 1,849.0 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 755.0 | 307.0 | 2.46× faster |
| linspace: dtype=float64 | 512 samples | 5,594.5 | 2,270.5 | 2.46× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,328.5 | 538.0 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,424.0 | 576.5 | 2.47× faster |
| shape | 1,024 elements | 205.4 | 83.1 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,527.0 | 1,831.5 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,911.0 | 1,176.5 | 2.47× faster |
| interp.unordered | 3 elements | 773.8 | 312.7 | 2.47× faster |
| integer subtract | 3 elements, int64 | 377.3 | 152.2 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,435.5 | 2,192.5 | 2.48× faster |
| unravel index | 3 elements | 771.2 | 311.0 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,123.9 | 856.3 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,456.5 | 586.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,320.0 | 531.0 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.0 | 523.0 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,622.0 | 651.5 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,383.0 | 555.5 | 2.49× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 684.5 | 274.8 | 2.49× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,712.5 | 8,683.0 | 2.50× faster |
| copy | 1,024 elements | 682.3 | 272.8 | 2.50× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,320.3 | 526.7 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,396.0 | 2,152.5 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,026.5 | 1,603.5 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,642.0 | 1,848.0 | 2.51× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 852.0 | 339.0 | 2.51× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,768.0 | 7,069.5 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,965.5 | 1,177.5 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,019.5 | 1,198.5 | 2.52× faster |
| interp | 3 elements | 772.1 | 306.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,347.0 | 1,325.5 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,009.5 | 9,111.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,408.5 | 557.5 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,819.0 | 1,903.0 | 2.53× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,195.0 | 8,761.0 | 2.53× faster |
| sign | 3 elements | 342.3 | 135.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,604.0 | 3,393.0 | 2.54× faster |
| Arguments: unique equal nan | 512 elements | 10,595.4 | 4,176.8 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,395.5 | 549.5 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,451.5 | 571.5 | 2.54× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 587.8 | 231.2 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,453.0 | 571.5 | 2.54× faster |
| integer positive | 3 elements, int64 | 331.4 | 130.3 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,006.0 | 1,573.5 | 2.55× faster |
| operator.right shift | 3 elements | 399.9 | 157.0 | 2.55× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,882.8 | 738.9 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.5 | 524.5 | 2.55× faster |
| reshape | 1,024 elements | 631.4 | 247.5 | 2.55× faster |
| integer operator.less | 3 elements, int64 | 400.9 | 157.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,921.0 | 2,710.0 | 2.55× faster |
| bitwise invert | 3 elements | 330.3 | 129.3 | 2.55× faster |
| integer operator.greater equal | 3 elements, int64 | 402.6 | 157.6 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,416.5 | 9,556.5 | 2.55× faster |
| invert | 3 elements | 330.0 | 129.0 | 2.56× faster |
| integer operator.equal | 3 elements, int64 | 402.8 | 157.3 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,109.5 | 1,214.0 | 2.56× faster |
| integer operator.not equal | 3 elements, int64 | 401.4 | 156.6 | 2.56× faster |
| integer operator.greater | 3 elements, int64 | 401.8 | 156.7 | 2.56× faster |
| Output reuse: vecdot | 8 × 3, float64 | 967.5 | 377.2 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,423.5 | 554.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,443.0 | 561.5 | 2.57× faster |
| positive | 3 elements | 335.2 | 130.4 | 2.57× faster |
| bitwise not | 3 elements | 331.1 | 128.8 | 2.57× faster |
| operator.xor | 3 elements | 401.8 | 156.3 | 2.57× faster |
| logical not | 3 elements | 336.5 | 130.8 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 401.0 | 155.7 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,378.5 | 1,698.5 | 2.58× faster |
| random.rand | 3 elements | 515.6 | 200.0 | 2.58× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,728.0 | 7,264.5 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,154.5 | 1,223.5 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,696.0 | 1,433.0 | 2.58× faster |
| round.decimals | 3 elements | 2,258.1 | 875.1 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,519.5 | 588.5 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.0 | 1,297.0 | 2.58× faster |
| integer operator.power | 3 elements, int64 | 399.1 | 154.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,047.5 | 2,724.0 | 2.59× faster |
| integer maximum | 3 elements, int64 | 371.3 | 143.4 | 2.59× faster |
| operator.left shift | 3 elements | 403.5 | 155.7 | 2.59× faster |
| integer abs | 3 elements, int64 | 329.7 | 127.2 | 2.59× faster |
| integer operator.bitwise or | 3 elements, int64 | 402.3 | 155.2 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,392.0 | 1,694.0 | 2.59× faster |
| repeat | 1,024 elements | 2,816.4 | 1,083.9 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.0 | 529.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,633.0 | 9,091.5 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,924.5 | 7,275.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.5 | 1,441.5 | 2.61× faster |
| integer minimum | 3 elements, int64 | 373.3 | 143.2 | 2.61× faster |
| integer absolute | 3 elements, int64 | 332.0 | 127.3 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,334.5 | 511.5 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,977.0 | 757.5 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,691.5 | 2,179.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,732.0 | 9,453.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,240.0 | 1,238.0 | 2.62× faster |
| integer negative | 3 elements, int64 | 337.5 | 128.9 | 2.62× faster |
| matmul | 1,024 elements | 881.2 | 336.5 | 2.62× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,338.1 | 10,046.2 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,661.0 | 2,156.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,251.5 | 1,237.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,585.0 | 2,123.5 | 2.63× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,248.0 | 11,497.5 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,291.5 | 5,051.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,387.0 | 1,286.5 | 2.63× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,775.5 | 10,541.0 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,677.5 | 2,153.5 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,510.5 | 572.5 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 395.4 | 149.8 | 2.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,465.9 | 933.9 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,596.0 | 2,117.5 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 534.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,429.0 | 539.0 | 2.65× faster |
| count nonzero | 3 elements | 268.4 | 101.2 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,370.0 | 1,270.5 | 2.65× faster |
| frombuffer.offset | 3 elements | 475.7 | 179.3 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,372.0 | 1,270.0 | 2.66× faster |
| integer operator.less equal | 3 elements, int64 | 417.9 | 156.9 | 2.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,440.5 | 540.0 | 2.67× faster |
| around.decimals | 3 elements | 2,265.6 | 848.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,113.5 | 417.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,420.0 | 531.5 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,465.0 | 547.0 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,360.0 | 507.5 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 480.1 | 179.1 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,215.9 | 453.3 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,790.0 | 1,410.5 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,512.5 | 1,304.5 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,528.0 | 565.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,413.0 | 1,263.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,785.5 | 1,400.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,829.5 | 1,416.0 | 2.70× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,435.4 | 530.0 | 2.71× faster |
| dot | 1,024 elements | 634.9 | 234.4 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,900.0 | 1,805.4 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,540.0 | 1,303.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,889.5 | 1,428.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,446.5 | 530.0 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,469.5 | 537.5 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,472.0 | 538.0 | 2.74× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,631.5 | 7,172.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,530.5 | 1,289.5 | 2.74× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,320.5 | 5,594.5 | 2.74× faster |
| column stack | 3 elements | 1,585.3 | 578.8 | 2.74× faster |
| integer operator.multiply | 3 elements, int64 | 399.7 | 145.7 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 692.0 | 252.0 | 2.75× faster |
| diff | 1,024 elements | 2,304.9 | 839.3 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,329.5 | 1,572.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,896.5 | 1,412.0 | 2.76× faster |
| operator.matmul | 1,024 elements | 829.6 | 300.2 | 2.76× faster |
| sin | 1,024 elements | 6,818.9 | 2,467.4 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.0 | 1,599.5 | 2.76× faster |
| integer operator.subtract | 3 elements, int64 | 401.5 | 144.6 | 2.78× faster |
| integer operator.add | 3 elements, int64 | 404.1 | 145.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,487.0 | 1,255.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,531.5 | 551.0 | 2.78× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,504.6 | 540.9 | 2.78× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,016.0 | 7,181.0 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.0 | 1,394.0 | 2.80× faster |
| integer true divide | 3 elements, int64 | 816.4 | 291.6 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,114.5 | 2,183.0 | 2.80× faster |
| Arguments: index range | 512 × 3, float64 | 26,881.2 | 9,590.8 | 2.80× faster |
| reshape | 3 elements | 645.1 | 230.1 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.5 | 1,366.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,475.0 | 525.5 | 2.81× faster |
| inner | 1,024 elements | 826.0 | 293.9 | 2.81× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 512.5 | 2.81× faster |
| sort | 3 elements, non-monotonic | 785.7 | 279.2 | 2.81× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,094.5 | 7,479.5 | 2.82× faster |
| fliplr | 3 elements | 345.2 | 122.3 | 2.82× faster |
| fliplr | 1,024 elements | 345.2 | 122.3 | 2.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,717.0 | 2,733.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,456.5 | 1,576.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,134.5 | 5,338.5 | 2.83× faster |
| sqrt | 3 elements | 327.6 | 115.5 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,737.0 | 2,721.5 | 2.84× faster |
| abs | 3 elements | 343.1 | 120.5 | 2.85× faster |
| 2D vector absolute value | pre-existing rows | 342.8 | 120.3 | 2.85× faster |
| array equiv | 3 elements | 1,515.8 | 531.7 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,456.0 | 1,212.0 | 2.85× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,518.6 | 532.4 | 2.85× faster |
| linspace: dtype=bool | 512 samples | 6,263.4 | 2,195.8 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 343.5 | 120.4 | 2.85× faster |
| negative | 3 elements | 343.9 | 120.5 | 2.85× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,134.4 | 747.5 | 2.86× faster |
| absolute | 3 elements | 344.0 | 120.3 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,410.0 | 5,367.5 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,576.0 | 547.0 | 2.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,215.7 | 768.9 | 2.88× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,536.0 | 532.7 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,557.5 | 540.0 | 2.88× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,155.8 | 746.8 | 2.89× faster |
| vstack | 3 elements | 1,758.9 | 609.2 | 2.89× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,425.9 | 493.4 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,565.5 | 541.0 | 2.89× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,791.4 | 618.7 | 2.90× faster |
| Array protocol: iter | 1,024 int64 elements | 28,769.6 | 9,934.0 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 355.9 | 122.7 | 2.90× faster |
| integer positive | 1,024 elements, int64 | 572.7 | 197.3 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 357.7 | 123.1 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,838.2 | 631.4 | 2.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 596.9 | 204.9 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 358.4 | 123.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,622.0 | 2,272.5 | 2.91× faster |
| in-place mod | 3 elements | 1,034.5 | 355.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.5 | 2,333.5 | 2.91× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,956.6 | 669.8 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,916.5 | 2,710.0 | 2.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,856.2 | 634.9 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,931.0 | 5,103.0 | 2.93× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 842.5 | 287.5 | 2.93× faster |
| diag | 3 elements | 1,024.0 | 347.4 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 353.9 | 120.0 | 2.95× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,405.5 | 476.0 | 2.95× faster |
| stack | 1,024 elements | 2,677.0 | 906.3 | 2.95× faster |
| arccos | 1,024 elements | 6,431.4 | 2,171.9 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,605.0 | 542.0 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,388.5 | 1,481.5 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 361.4 | 122.0 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,748.0 | 1,601.5 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,518.5 | 511.0 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,486.5 | 499.5 | 2.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,814.5 | 7,330.0 | 2.98× faster |
| Output reuse: radians | 512 × 3, float64 | 2,401.2 | 805.6 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,409.5 | 472.5 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,058.0 | 1,695.5 | 2.98× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,594.7 | 3,215.7 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,697.0 | 1,570.5 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.5 | 1,474.5 | 2.99× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,782.0 | 1,261.0 | 3.00× faster |
| flatnonzero | 3 elements | 889.5 | 296.4 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 362.3 | 120.6 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,589.0 | 528.0 | 3.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,825.8 | 4,261.8 | 3.01× faster |
| Output reuse: stack | 8 × 3, float64 | 2,229.2 | 739.6 | 3.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,249.5 | 4,384.0 | 3.02× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,052.3 | 347.3 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,139.0 | 1,364.5 | 3.03× faster |
| broadcast arrays | 1,024 elements | 1,079.8 | 355.9 | 3.03× faster |
| broadcast arrays | 3 elements | 1,087.4 | 357.8 | 3.04× faster |
| integer operator.true divide | 3 elements, int64 | 847.8 | 278.4 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,989.5 | 1,307.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,519.0 | 497.5 | 3.05× faster |
| bool | scalar 3 | 255.4 | 83.4 | 3.06× faster |
| moveaxis | 1 × 3 | 2,018.3 | 658.6 | 3.06× faster |
| isposinf | 1,024 elements | 2,225.5 | 725.5 | 3.07× faster |
| bool | scalar 1,024 | 255.4 | 83.1 | 3.07× faster |
| in-place bitwise and | 1,024 elements | 1,263.5 | 410.5 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,647.0 | 1,507.5 | 3.08× faster |
| array equal | 3 elements | 1,240.8 | 402.2 | 3.09× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 358.4 | 116.0 | 3.09× faster |
| Array method: prod | 3 elements | 658.9 | 213.2 | 3.09× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,404.5 | 453.5 | 3.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 647.2 | 208.3 | 3.11× faster |
| in-place floor divide | 3 elements | 1,038.5 | 334.0 | 3.11× faster |
| Arguments: searchsorted right | 512 elements | 957.7 | 308.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,273.5 | 1,695.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,111.5 | 1,321.0 | 3.11× faster |
| linspace: retstep=True | 512 samples | 5,290.9 | 1,698.2 | 3.12× faster |
| squared length | 1,024 elements | 725.9 | 232.7 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,951.5 | 1,266.0 | 3.12× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,144.0 | 366.5 | 3.12× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 658.5 | 210.2 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,923.5 | 1,564.5 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 656.1 | 208.4 | 3.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,658.5 | 1,796.9 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,554.5 | 493.5 | 3.15× faster |
| eye | 2 × 2 | 1,038.3 | 329.3 | 3.15× faster |
| trace | 32 × 32 | 978.6 | 309.3 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,588.0 | 501.5 | 3.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,747.3 | 547.8 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 657.4 | 205.9 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,139.5 | 356.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,067.5 | 1,270.0 | 3.20× faster |
| all | 1,024 elements | 2,069.2 | 645.7 | 3.20× faster |
| distance | 1,024 elements | 2,410.6 | 751.0 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,862.5 | 1,201.5 | 3.21× faster |
| Output reuse: not equal | 8 × 3, float64 | 627.3 | 195.1 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.5 | 1,431.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,991.5 | 1,239.0 | 3.22× faster |
| Output reuse: equal | 8 × 3, float64 | 616.4 | 190.9 | 3.23× faster |
| deg2rad | 1,024 elements | 1,729.6 | 535.4 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,048.0 | 1,253.0 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,155.5 | 1,285.5 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,299.5 | 1,330.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,647.5 | 1,437.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,141.0 | 1,280.0 | 3.24× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,226.6 | 2,233.3 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,122.5 | 1,274.0 | 3.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,894.5 | 584.5 | 3.24× faster |
| diff | 3 elements | 1,694.2 | 522.1 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,629.0 | 1,426.5 | 3.25× faster |
| radians | 1,024 elements | 1,737.5 | 534.9 | 3.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,189.6 | 981.6 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,619.5 | 1,419.5 | 3.25× faster |
| 2D vector negation | pre-existing rows | 369.7 | 113.6 | 3.25× faster |
| moveaxis | 16 × 64 | 2,053.4 | 630.8 | 3.26× faster |
| 3D vector negation | pre-existing rows | 370.7 | 113.7 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,614.5 | 1,415.0 | 3.26× faster |
| Output reuse: less equal | 8 × 3, float64 | 622.1 | 190.3 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,503.5 | 3,813.5 | 3.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,063.5 | 1,238.5 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,794.0 | 3,899.0 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.0 | 1,400.5 | 3.28× faster |
| Array method: max | 3 elements | 539.2 | 164.3 | 3.28× faster |
| cumsum | 1,024 elements | 3,884.9 | 1,182.1 | 3.29× faster |
| Array method: sum | 1,024 elements | 763.2 | 232.1 | 3.29× faster |
| diag | 32 elements | 1,450.3 | 440.6 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,502.0 | 455.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,161.5 | 351.5 | 3.30× faster |
| trace | 1 × 3 | 967.0 | 292.6 | 3.30× faster |
| Array method: min | 3 elements | 543.2 | 164.3 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,569.0 | 474.5 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,652.0 | 499.5 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,004.0 | 3,622.5 | 3.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 629.5 | 189.9 | 3.31× faster |
| 2D vector addition | indexed row, tuple as left operand | 810.2 | 243.6 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,395.0 | 1,321.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,896.5 | 3,875.5 | 3.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,962.7 | 589.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,420.0 | 425.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,929.0 | 3,562.0 | 3.35× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,392.5 | 415.5 | 3.35× faster |
| tan | 1,024 elements | 8,240.0 | 2,454.8 | 3.36× faster |
| full | 1,024 elements | 996.3 | 296.4 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,534.5 | 456.5 | 3.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,080.5 | 618.5 | 3.36× faster |
| integer operator.positive | 1,024 elements, int64 | 614.9 | 182.6 | 3.37× faster |
| integer divide | 3 elements, int64 | 1,014.2 | 301.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,953.5 | 3,546.0 | 3.37× faster |
| full like | 1,024 elements | 1,151.8 | 340.9 | 3.38× faster |
| vecdot | 3 elements | 694.6 | 205.5 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,548.5 | 457.5 | 3.38× faster |
| Output reuse: greater | 8 × 3, float64 | 645.7 | 190.4 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,381.0 | 1,289.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,426.5 | 1,302.0 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.5 | 296.0 | 3.41× faster |
| eye | 32 × 32 | 1,452.3 | 424.5 | 3.42× faster |
| Output reuse: argmin | 8 × 3, float64 | 896.3 | 261.9 | 3.42× faster |
| nanmin | 1,024 elements, finite/NaN | 2,808.7 | 820.5 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,203.0 | 3,564.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,583.0 | 1,338.0 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,743.0 | 1,384.5 | 3.43× faster |
| where(condition): 2d | 512 × 2 | 5,436.9 | 1,584.7 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 650.6 | 189.6 | 3.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,281.6 | 1,830.5 | 3.43× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,236.0 | 360.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,326.5 | 1,840.5 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 898.9 | 260.8 | 3.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.5 | 188.7 | 3.45× faster |
| Array method: any | 3 elements | 1,144.1 | 331.3 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,409.0 | 407.5 | 3.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,449.0 | 1,863.5 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,100.0 | 3,491.0 | 3.47× faster |
| rollaxis | 1 × 3 | 606.5 | 174.9 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,652.0 | 3,356.5 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,338.0 | 3,265.0 | 3.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,079.2 | 886.6 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,729.0 | 3,375.5 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,672.0 | 1,343.5 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,171.5 | 3,784.5 | 3.48× faster |
| rollaxis | 16 × 64 | 608.5 | 174.8 | 3.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,067.9 | 879.9 | 3.49× faster |
| outer | 1,024 elements | 12,082.8 | 3,461.4 | 3.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.9 | 928.9 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,154.5 | 3,471.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,309.0 | 3,515.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,445.0 | 3,552.5 | 3.50× faster |
| nanmax | 1,024 elements, finite/NaN | 2,844.7 | 810.4 | 3.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,890.2 | 537.3 | 3.52× faster |
| take | 3 elements | 874.5 | 248.5 | 3.52× faster |
| ix  | 1,024 elements | 1,884.3 | 535.4 | 3.52× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,197.4 | 908.4 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,424.0 | 3,244.5 | 3.52× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,155.5 | 327.5 | 3.53× faster |
| ravel multi index | 3 elements | 919.1 | 260.1 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,409.0 | 3,217.5 | 3.55× faster |
| hstack | 1,024 elements | 1,896.4 | 534.0 | 3.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,655.1 | 1,027.1 | 3.56× faster |
| cross | 1,024 × 3 | 22,657.5 | 6,365.8 | 3.56× faster |
| Arguments: index range | 8 × 3, float64 | 2,183.3 | 612.3 | 3.57× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,400.7 | 673.2 | 3.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,556.3 | 716.6 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,716.5 | 1,600.5 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,748.0 | 3,845.5 | 3.58× faster |
| 3D vector addition | indexed row, tuple as left operand | 873.9 | 244.4 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,840.5 | 3,304.0 | 3.58× faster |
| degrees | 1,024 elements | 1,731.3 | 482.6 | 3.59× faster |
| rad2deg | 1,024 elements | 1,733.3 | 482.4 | 3.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,725.0 | 1,585.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,173.0 | 1,431.5 | 3.61× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,336.5 | 1,199.5 | 3.62× faster |
| in-place bitwise xor | 1,024 elements | 1,260.5 | 348.5 | 3.62× faster |
| ix  | 3 elements | 1,876.7 | 518.5 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,441.0 | 1,225.5 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,676.0 | 3,770.0 | 3.63× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,076.0 | 5,799.0 | 3.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.0 | 1,478.0 | 3.64× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,582.0 | 434.5 | 3.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,491.2 | 6,995.4 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,743.5 | 1,299.5 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 805.1 | 220.4 | 3.65× faster |
| meshgrid | two 32-element vectors | 11,325.4 | 3,099.9 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,831.2 | 1,047.3 | 3.66× faster |
| stack | 3 elements | 1,865.2 | 508.4 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,902.0 | 1,336.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,965.0 | 3,792.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,234.5 | 3,857.5 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,383.5 | 1,457.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,139.0 | 1,390.0 | 3.70× faster |
| Output reuse: sum | 512 × 3, float64 | 8,917.2 | 2,408.9 | 3.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,837.5 | 1,305.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 830.0 | 223.7 | 3.71× faster |
| int64 | scalar 1,024 | 299.9 | 80.6 | 3.72× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,606.5 | 5,803.5 | 3.72× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,475.0 | 664.5 | 3.72× faster |
| Arguments: searchsorted right | 8 elements | 920.7 | 247.0 | 3.73× faster |
| intp | scalar 1,024 | 299.6 | 80.2 | 3.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,360.5 | 630.0 | 3.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,718.9 | 992.1 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,507.0 | 668.5 | 3.75× faster |
| linspace: endpoint=False | 512 samples | 4,710.6 | 1,254.9 | 3.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,894.5 | 1,303.5 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,248.0 | 3,527.5 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 839.8 | 223.5 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,462.0 | 1,187.0 | 3.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 828.5 | 220.4 | 3.76× faster |
| int64 | scalar 3 | 305.4 | 81.2 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,041.0 | 1,073.5 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,299.0 | 345.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,816.5 | 1,276.5 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 824.7 | 218.4 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,371.0 | 3,538.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,069.5 | 1,076.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 838.5 | 221.5 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,696.0 | 1,240.0 | 3.79× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,864.0 | 1,547.0 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 813.5 | 214.6 | 3.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,446.0 | 1,436.5 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,294.0 | 3,504.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,317.5 | 2,981.5 | 3.80× faster |
| intp | scalar 3 | 305.2 | 80.3 | 3.80× faster |
| expand dims | 3 elements | 1,237.0 | 324.9 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,384.0 | 3,513.0 | 3.81× faster |
| expand dims | 1,024 elements | 1,240.8 | 325.0 | 3.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,448.0 | 640.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,142.5 | 1,083.0 | 3.83× faster |
| fabs | 1,024 elements | 1,763.0 | 460.8 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,069.0 | 1,585.5 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,716.5 | 1,754.0 | 3.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,706.0 | 1,488.5 | 3.83× faster |
| cos | 1,024 elements | 7,544.2 | 1,967.9 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,179.0 | 1,090.0 | 3.83× faster |
| in-place bitwise or | 1,024 elements | 1,307.5 | 341.0 | 3.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,502.0 | 650.0 | 3.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,776.0 | 7,214.5 | 3.85× faster |
| argwhere | 1,024 elements | 5,261.9 | 1,366.0 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,715.5 | 1,483.0 | 3.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,349.0 | 609.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,350.5 | 2,931.5 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 850.9 | 219.7 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,851.7 | 2,542.6 | 3.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,878.0 | 1,508.0 | 3.90× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,366.5 | 350.5 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 857.2 | 219.2 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,438.5 | 622.5 | 3.92× faster |
| Array protocol: iter | 3 int64 elements | 584.7 | 149.1 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 877.4 | 223.6 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,463.5 | 626.5 | 3.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,411.5 | 612.0 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,643.3 | 416.8 | 3.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,273.5 | 576.0 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 872.3 | 220.6 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 886.9 | 224.2 | 3.96× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,340.5 | 589.5 | 3.97× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,163.5 | 7,090.0 | 3.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,383.0 | 599.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,118.5 | 281.0 | 3.98× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,551.5 | 639.0 | 3.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,862.1 | 965.3 | 4.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,660.7 | 414.7 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,241.0 | 309.5 | 4.01× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,437.0 | 607.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,103.0 | 274.5 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 884.2 | 219.8 | 4.02× faster |
| identity | 2 × 2 | 1,433.2 | 355.3 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 872.3 | 215.6 | 4.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,289.5 | 565.0 | 4.05× faster |
| full like | 3 elements | 860.0 | 211.7 | 4.06× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,187.7 | 538.3 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,234.5 | 303.5 | 4.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,554.5 | 627.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 589.0 | 4.07× faster |
| broadcast shapes | 3 elements | 1,112.9 | 273.0 | 4.08× faster |
| broadcast shapes | 1,024 elements | 1,115.5 | 273.2 | 4.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,553.0 | 622.0 | 4.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,654.5 | 646.5 | 4.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,558.5 | 623.0 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,854.5 | 695.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,211.5 | 1,268.5 | 4.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,493.0 | 606.0 | 4.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,588.0 | 629.0 | 4.11× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,543.0 | 618.0 | 4.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,825.0 | 443.4 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,255.0 | 304.5 | 4.12× faster |
| in-place power | 3 elements | 569.0 | 138.0 | 4.12× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,050.1 | 3,159.9 | 4.13× faster |
| identity | 32 × 32 | 1,853.4 | 448.6 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,467.0 | 1,321.5 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,656.5 | 641.0 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,298.5 | 1,277.0 | 4.15× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,118.5 | 269.5 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,340.5 | 563.5 | 4.15× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,442.0 | 587.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,429.5 | 583.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,400.5 | 1,294.5 | 4.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,696.0 | 646.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,439.0 | 584.0 | 4.18× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,140.5 | 272.5 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,599.5 | 620.0 | 4.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,317.5 | 552.5 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,716.5 | 1,361.5 | 4.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,161.0 | 276.5 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,718.5 | 647.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,483.5 | 589.5 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,528.0 | 600.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.5 | 623.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,681.0 | 635.5 | 4.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,207.6 | 285.5 | 4.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,589.5 | 612.0 | 4.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,592.5 | 611.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,487.5 | 586.5 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,189.3 | 280.1 | 4.25× faster |
| Array method: any | 1,024 elements | 1,416.4 | 333.4 | 4.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,189.8 | 279.9 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,753.0 | 647.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,492.0 | 585.0 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,172.5 | 275.0 | 4.26× faster |
| ones | 1,024 elements | 1,097.7 | 257.4 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,397.5 | 562.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,701.0 | 1,333.5 | 4.28× faster |
| positive | 1,024 elements | 805.4 | 188.3 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,484.0 | 580.5 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,953.0 | 1,388.5 | 4.29× faster |
| full | 3 elements | 711.4 | 165.5 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,494.0 | 579.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,509.5 | 1,279.5 | 4.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,667.5 | 1,316.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,365.5 | 549.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,458.5 | 569.5 | 4.32× faster |
| Output reuse: std | 512 × 3, float64 | 29,968.2 | 6,938.1 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,447.5 | 566.5 | 4.32× faster |
| where | 3 elements | 806.7 | 186.7 | 4.32× faster |
| Output reuse: var | 512 × 3, float64 | 28,937.1 | 6,681.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,573.0 | 1,285.0 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,434.0 | 1,482.0 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,262.0 | 290.5 | 4.34× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,504.5 | 576.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,618.0 | 602.5 | 4.35× faster |
| repeat | 3 elements | 840.7 | 193.4 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,394.0 | 550.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,533.5 | 582.0 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,480.6 | 1,715.3 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,643.0 | 604.5 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,695.5 | 616.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,663.5 | 608.0 | 4.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,841.0 | 9,322.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,635.0 | 601.0 | 4.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,383.0 | 543.5 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,999.5 | 1,367.0 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,471.0 | 563.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,609.5 | 594.5 | 4.39× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,559.0 | 582.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,840.0 | 1,329.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,855.5 | 649.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,665.5 | 606.0 | 4.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,340.5 | 531.5 | 4.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,479.5 | 562.0 | 4.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,317.0 | 9,359.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,271.0 | 514.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,501.0 | 566.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,402.0 | 543.5 | 4.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,687.5 | 608.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,729.5 | 617.5 | 4.42× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,855.2 | 419.4 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,341.5 | 529.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,468.0 | 557.5 | 4.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,987.7 | 1,126.6 | 4.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,091.8 | 698.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,490.0 | 562.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,795.5 | 630.5 | 4.43× faster |
| broadcast to | 1,024 elements | 2,067.5 | 465.4 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,815.0 | 1,083.5 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,757.5 | 620.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,344.0 | 1,202.0 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,107.0 | 248.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,583.0 | 1,251.5 | 4.46× faster |
| determinant | 32 × 32 | 9,462.2 | 2,118.1 | 4.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.5 | 1,242.0 | 4.47× faster |
| Arguments: var correction | 512 × 3, float64 | 29,171.3 | 6,525.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,079.0 | 1,135.5 | 4.47× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,488.0 | 556.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,515.5 | 1,232.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,568.5 | 573.5 | 4.48× faster |
| linalg.det | 32 × 32 | 9,504.2 | 2,121.4 | 4.48× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,747.7 | 389.9 | 4.48× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,807.5 | 624.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,685.5 | 1,263.5 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,735.5 | 1,052.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,010.0 | 668.5 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,042.7 | 1,118.2 | 4.51× faster |
| matmul | 3 elements | 753.0 | 166.9 | 4.51× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,511.5 | 556.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,459.5 | 544.0 | 4.52× faster |
| Arguments: std correction | 512 × 3, float64 | 30,404.0 | 6,722.9 | 4.52× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,682.0 | 593.0 | 4.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,506.0 | 554.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,767.0 | 1,274.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,547.0 | 1,225.0 | 4.53× faster |
| broadcast to | 3 elements | 2,115.8 | 466.6 | 4.53× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,631.8 | 6,738.7 | 4.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,364.5 | 520.0 | 4.55× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,647.1 | 6,728.3 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,558.5 | 561.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,335.5 | 512.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,719.5 | 595.0 | 4.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,603.3 | 6,471.2 | 4.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,427.0 | 747.3 | 4.59× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,827.9 | 6,502.6 | 4.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,517.0 | 548.0 | 4.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 671.5 | 146.1 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,414.0 | 1,395.5 | 4.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,617.0 | 1,217.5 | 4.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,621.0 | 567.5 | 4.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,458.5 | 531.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,660.5 | 574.0 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,928.0 | 6,236.5 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,572.0 | 552.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,651.5 | 569.5 | 4.66× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,931.5 | 6,212.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,582.5 | 554.5 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,337.0 | 501.5 | 4.66× faster |
| ones like | 1,024 elements | 1,374.6 | 294.8 | 4.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,061.8 | 2,156.7 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,151.0 | 246.5 | 4.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 950.8 | 203.6 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,425.0 | 518.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,447.5 | 522.5 | 4.68× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,579.5 | 550.5 | 4.69× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,317.5 | 494.5 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,568.0 | 547.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,723.0 | 580.5 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 690.4 | 147.0 | 4.70× faster |
| Array protocol: repr | 1,024 int64 elements | 30,062.2 | 6,383.8 | 4.71× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,299.4 | 275.7 | 4.71× faster |
| integer multiply | 3 elements, int64 | 777.8 | 165.0 | 4.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,610.5 | 765.7 | 4.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,587.5 | 548.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,733.0 | 579.0 | 4.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,005.5 | 636.7 | 4.72× faster |
| outer | 3 elements | 1,655.7 | 350.2 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,633.5 | 556.5 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,515.5 | 531.0 | 4.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,992.9 | 631.2 | 4.74× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,870.7 | 816.1 | 4.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,689.5 | 566.0 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,157.5 | 243.5 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,721.5 | 572.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,728.5 | 572.0 | 4.77× faster |
| 2D vector addition | existing row, tuple as left operand | 702.8 | 147.3 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 705.7 | 147.9 | 4.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,383.5 | 499.5 | 4.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,524.3 | 528.9 | 4.77× faster |
| Array method: mean | 1,024 elements | 2,391.2 | 500.8 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 682.6 | 142.9 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 704.8 | 147.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,537.5 | 531.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,692.0 | 562.5 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 689.4 | 144.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,714.0 | 1,193.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,932.5 | 1,238.0 | 4.79× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,561.4 | 532.8 | 4.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,573.0 | 534.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.0 | 536.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,646.0 | 549.0 | 4.82× faster |
| ravel multi index | 1,024 elements | 6,088.8 | 1,263.1 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,256.5 | 1,089.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,976.0 | 1,030.0 | 4.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 930.5 | 192.5 | 4.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,132.0 | 1,061.5 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,453.0 | 507.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,938.5 | 1,020.5 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,735.5 | 565.0 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 673.5 | 139.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,286.0 | 471.5 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,501.0 | 515.5 | 4.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,488.3 | 717.8 | 4.86× faster |
| 3D vector addition | existing row, tuple as left operand | 724.1 | 149.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,477.0 | 509.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,741.5 | 562.0 | 4.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 698.1 | 143.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,570.5 | 526.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,616.0 | 535.5 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,308.5 | 472.5 | 4.89× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,749.0 | 561.5 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 908.5 | 185.5 | 4.90× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,732.0 | 557.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,529.0 | 515.5 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,611.0 | 532.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 725.4 | 147.6 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,582.5 | 525.0 | 4.92× faster |
| unique: return index | 512 elements | 14,586.9 | 2,964.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,623.5 | 532.0 | 4.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,738.2 | 554.6 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,611.0 | 528.5 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 894.5 | 181.0 | 4.94× faster |
| Output reuse: mean | 512 × 3, float64 | 11,902.7 | 2,406.4 | 4.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,296.0 | 1,070.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,561.0 | 516.5 | 4.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,814.5 | 1,978.2 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,501.5 | 504.0 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,843.0 | 572.6 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,522.5 | 507.0 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 739.5 | 148.5 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 717.0 | 143.8 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,602.0 | 521.5 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 911.5 | 182.5 | 4.99× faster |
| 3D vector addition | existing row, tuple as right operand | 723.3 | 144.7 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,610.0 | 521.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,651.5 | 529.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,683.5 | 534.5 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 709.3 | 141.2 | 5.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,857.2 | 567.0 | 5.04× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,283.2 | 1,838.5 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 733.1 | 144.7 | 5.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,906.0 | 967.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,775.0 | 546.5 | 5.08× faster |
| searchsorted | 3 elements | 862.7 | 169.2 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,104.0 | 1,000.0 | 5.10× faster |
| Array method: sum | 3 elements | 536.6 | 105.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,668.0 | 522.0 | 5.11× faster |
| meshgrid | two 3-element vectors | 10,173.2 | 1,986.8 | 5.12× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,110.5 | 4,878.0 | 5.15× faster |
| std | 1,024 elements | 11,015.4 | 2,139.3 | 5.15× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,004.5 | 194.5 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.5 | 506.0 | 5.19× faster |
| interp.unordered | 1,024 elements | 61,375.9 | 11,814.7 | 5.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,637.9 | 700.1 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,675.5 | 512.5 | 5.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,856.0 | 1,696.0 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,589.5 | 494.5 | 5.24× faster |
| Array method: mean | 3 elements | 1,969.8 | 375.5 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,539.5 | 481.0 | 5.28× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,465.0 | 4,602.0 | 5.32× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,892.3 | 543.2 | 5.32× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,028.5 | 192.0 | 5.36× faster |
| integer operator.matmul | 3 elements, int64 | 766.6 | 143.0 | 5.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,402.4 | 445.4 | 5.39× faster |
| around | 3 elements | 940.9 | 173.0 | 5.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,644.0 | 482.5 | 5.48× faster |
| nansum | 1,024 elements, finite/NaN | 7,315.3 | 1,331.7 | 5.49× faster |
| argsort | 3 elements, non-monotonic | 1,102.2 | 200.3 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 1,080.2 | 196.0 | 5.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,486.8 | 992.9 | 5.53× faster |
| zeros like: dtype=bool | 512 elements | 1,134.6 | 204.8 | 5.54× faster |
| Array method: all | 3 elements | 1,006.7 | 177.2 | 5.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,122.6 | 900.0 | 5.69× faster |
| array | 1,024 elements | 30,373.6 | 5,325.4 | 5.70× faster |
| zeros like: dtype=int | 8 elements | 1,070.2 | 187.1 | 5.72× faster |
| Arguments: interp period | 8 elements | 9,304.0 | 1,626.5 | 5.72× faster |
| argmin | 3 elements | 889.0 | 154.9 | 5.74× faster |
| zeros like: dtype=float | 8 elements | 1,087.1 | 187.1 | 5.81× faster |
| operator.matmul | 3 elements | 766.1 | 131.5 | 5.83× faster |
| argmax | 3 elements | 893.1 | 153.0 | 5.84× faster |
| inner | 3 elements | 723.9 | 124.0 | 5.84× faster |
| zeros like: dtype=int | 512 elements | 1,286.1 | 220.3 | 5.84× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,244.9 | 383.7 | 5.85× faster |
| zeros like: dtype=float | 512 elements | 1,286.7 | 218.5 | 5.89× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,200.0 | 8,505.5 | 5.90× faster |
| isclose | 1,024 elements | 16,593.5 | 2,802.5 | 5.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,258.5 | 3,884.5 | 5.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,348.5 | 8,511.0 | 6.03× faster |
| 2D vector cross product | pre-existing rows | 444.7 | 73.7 | 6.03× faster |
| interp.periodic | 3 elements | 9,019.7 | 1,488.3 | 6.06× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,915.9 | 6,086.1 | 6.07× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,789.4 | 2,101.0 | 6.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,142.4 | 11,110.4 | 6.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,560.3 | 253.4 | 6.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,636.0 | 11,246.2 | 6.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,726.1 | 1,402.2 | 6.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,491.9 | 398.8 | 6.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,776.5 | 601.5 | 6.28× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,658.6 | 260.7 | 6.36× faster |
| in-place left shift | 3 elements | 980.0 | 153.0 | 6.41× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,792.2 | 278.3 | 6.44× faster |
| in-place bitwise or | 3 elements | 979.5 | 152.0 | 6.44× faster |
| in-place right shift | 3 elements | 994.0 | 154.0 | 6.45× faster |
| ptp | 3 elements | 2,000.5 | 309.9 | 6.46× faster |
| sum | 1,024 elements | 1,519.1 | 235.0 | 6.46× faster |
| ones like | 3 elements | 1,065.0 | 163.0 | 6.53× faster |
| hstack | 3 elements | 1,242.5 | 189.9 | 6.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,213.1 | 946.0 | 6.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,777.5 | 269.9 | 6.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,746.5 | 416.0 | 6.60× faster |
| in-place bitwise xor | 3 elements | 1,015.0 | 153.0 | 6.63× faster |
| in-place bitwise and | 3 elements | 1,011.0 | 152.0 | 6.65× faster |
| cumsum | 3 elements | 1,282.0 | 192.5 | 6.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,719.0 | 408.0 | 6.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,279.8 | 642.1 | 6.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,002.5 | 598.5 | 6.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,988.0 | 595.5 | 6.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,325.0 | 1,691.0 | 6.70× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,499.7 | 9,445.0 | 6.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,627.5 | 390.0 | 6.74× faster |
| Output reuse: all | 512 × 3, float64 | 8,490.1 | 1,237.2 | 6.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,294.0 | 331.0 | 6.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,636.5 | 378.5 | 6.97× faster |
| zeros like | 1,024 elements | 1,242.5 | 178.3 | 6.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,493.0 | 356.0 | 7.00× faster |
| linspace: dtype=int64 | 8 samples | 5,600.9 | 798.1 | 7.02× faster |
| random.uniform | 3 elements | 1,685.0 | 240.0 | 7.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,333.8 | 616.2 | 7.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,495.7 | 638.2 | 7.04× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,266.2 | 179.2 | 7.07× faster |
| Output reuse: sum | 8 × 3, float64 | 1,913.9 | 270.5 | 7.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,535.0 | 358.0 | 7.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,439.5 | 343.0 | 7.11× faster |
| Output reuse: amin | 512 × 3, float64 | 18,869.3 | 2,645.5 | 7.13× faster |
| round | 3 elements | 932.4 | 130.1 | 7.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,540.0 | 353.5 | 7.19× faster |
| linspace | 1,024 elements | 5,402.9 | 749.3 | 7.21× faster |
| indices | 2 × 2 | 2,240.1 | 309.9 | 7.23× faster |
| tile | 1,024 elements | 2,846.9 | 389.2 | 7.31× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,973.0 | 3,922.0 | 7.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,774.4 | 9,421.9 | 7.41× faster |
| isneginf | 3 elements | 1,245.5 | 167.9 | 7.42× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,515.1 | 202.3 | 7.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,302.5 | 306.5 | 7.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,585.0 | 609.3 | 7.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,363.0 | 311.0 | 7.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,662.2 | 613.5 | 7.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,615.5 | 344.0 | 7.60× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,608.4 | 211.2 | 7.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,428.0 | 318.5 | 7.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,183.0 | 415.5 | 7.66× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,324.2 | 1,216.7 | 7.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,875.3 | 243.6 | 7.70× faster |
| ones | 3 elements | 819.5 | 106.2 | 7.72× faster |
| Output reuse: all | 8 × 3, float64 | 1,887.4 | 244.5 | 7.72× faster |
| dot | 3 elements | 538.2 | 69.3 | 7.77× faster |
| clip | 3 elements | 1,741.9 | 222.9 | 7.81× faster |
| 3D vector dot product | pre-existing rows | 542.1 | 69.2 | 7.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,463.5 | 313.5 | 7.86× faster |
| 2D vector dot product | pre-existing rows | 541.0 | 68.8 | 7.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,319.5 | 1,941.5 | 7.89× faster |
| Output reuse: amax | 512 × 3, float64 | 18,869.3 | 2,388.5 | 7.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,040.8 | 2,535.1 | 7.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,330.5 | 1,934.0 | 7.93× faster |
| Output reuse: amin | 8 × 3, float64 | 2,145.7 | 269.9 | 7.95× faster |
| Output reuse: any | 8 × 3, float64 | 1,869.9 | 235.0 | 7.96× faster |
| diagflat | 32 elements | 4,200.5 | 526.1 | 7.98× faster |
| any | 3 elements | 1,715.5 | 214.7 | 7.99× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.4 | 266.4 | 8.03× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,828.0 | 3,955.7 | 8.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,790.0 | 3,315.5 | 8.08× faster |
| Arguments: unique options | 512 elements | 31,000.5 | 3,833.5 | 8.09× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,848.9 | 596.6 | 8.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,583.5 | 1,910.0 | 8.16× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,604.9 | 7,638.9 | 8.20× faster |
| zeros like | 3 elements | 943.9 | 114.2 | 8.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,556.5 | 309.0 | 8.27× faster |
| mean | 1,024 elements | 2,672.5 | 319.7 | 8.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,811.9 | 574.7 | 8.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,084.0 | 1,785.5 | 8.45× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,746.9 | 1,029.9 | 8.49× faster |
| unique: return index | 8 elements | 4,723.4 | 555.8 | 8.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,311.0 | 1,797.5 | 8.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,463.8 | 171.8 | 8.52× faster |
| diagflat | 3 elements | 3,695.3 | 431.5 | 8.56× faster |
| prod | 3 elements | 1,322.7 | 154.3 | 8.57× faster |
| 3D vector squared length | pre-existing rows | 586.5 | 67.9 | 8.64× faster |
| 2D vector squared length | pre-existing rows | 583.9 | 67.5 | 8.65× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,963.8 | 570.3 | 8.70× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,587.4 | 181.7 | 8.74× faster |
| squared length | 3 elements | 584.4 | 66.8 | 8.75× faster |
| linalg.det | 3 × 3 | 2,325.1 | 265.2 | 8.77× faster |
| determinant | 3 × 3 | 2,324.8 | 264.8 | 8.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,415.0 | 1,745.5 | 8.83× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,745.4 | 6,861.9 | 9.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,860.3 | 6,828.0 | 9.06× faster |
| cumprod | 3 elements | 1,235.5 | 135.8 | 9.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,755.8 | 2,493.4 | 9.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,099.4 | 6,900.0 | 9.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,479.2 | 6,902.5 | 9.20× faster |
| linspace: dtype=float64 | 8 samples | 4,968.5 | 536.3 | 9.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,507.1 | 2,210.9 | 9.28× faster |
| isposinf | 3 elements | 1,565.6 | 166.5 | 9.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,859.7 | 2,206.5 | 9.45× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,654.9 | 174.7 | 9.47× faster |
| Output reuse: prod | 512 × 3, float64 | 8,557.1 | 902.5 | 9.48× faster |
| linspace: dtype=bool | 8 samples | 5,380.1 | 562.0 | 9.57× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,767.7 | 177.8 | 9.94× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,965.9 | 197.0 | 9.98× faster |
| any | 1,024 elements | 2,170.0 | 214.6 | 10.11× faster |
| allclose | 1,024 elements | 18,708.7 | 1,817.8 | 10.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,028.9 | 1,945.9 | 10.29× faster |
| linspace: endpoint=False | 8 samples | 3,986.8 | 381.8 | 10.44× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,661.8 | 5,402.8 | 10.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,591.5 | 5,366.0 | 10.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,088.1 | 194.2 | 10.75× faster |
| sum | 3 elements | 1,271.9 | 116.2 | 10.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,964.4 | 270.3 | 10.97× faster |
| amax | 3 elements | 1,247.4 | 113.7 | 10.97× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,808.2 | 343.8 | 11.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,661.8 | 5,374.7 | 11.10× faster |
| linspace: retstep=True | 8 samples | 4,595.5 | 413.9 | 11.10× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,997.6 | 269.9 | 11.11× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,828.7 | 344.3 | 11.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,385.3 | 5,428.0 | 11.12× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,221.2 | 5,315.8 | 11.14× faster |
| amin | 3 elements | 1,257.9 | 112.3 | 11.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,473.1 | 5,377.1 | 11.25× faster |
| mean | 3 elements | 2,238.9 | 196.2 | 11.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,993.4 | 258.7 | 11.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,601.5 | 1,076.5 | 11.71× faster |
| tile | 3 elements | 2,257.0 | 191.9 | 11.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,740.0 | 5,333.6 | 11.76× faster |
| nansum | 3 elements, finite/NaN | 3,487.3 | 295.7 | 11.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,569.3 | 5,382.8 | 11.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,007.0 | 1,092.0 | 11.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,160.3 | 1,356.3 | 11.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,994.9 | 5,350.8 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,578.0 | 1,048.5 | 12.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,463.5 | 5,451.2 | 12.01× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 1,049.5 | 12.05× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,698.8 | 5,416.5 | 12.13× faster |
| 3D vector squared distance | pre-existing rows | 1,016.7 | 79.0 | 12.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,867.5 | 1,076.5 | 12.88× faster |
| linalg.norm | 3 elements | 1,021.6 | 78.5 | 13.01× faster |
| unique: axis=0, return counts | 512 × 2 | 195,096.2 | 14,969.1 | 13.03× faster |
| 2D vector distance | pre-existing rows | 1,557.9 | 118.8 | 13.11× faster |
| 3D vector length (norm) | pre-existing rows | 1,035.4 | 78.9 | 13.12× faster |
| 3D vector distance | pre-existing rows | 1,566.9 | 119.3 | 13.13× faster |
| Output reuse: any | 512 × 3, float64 | 7,495.6 | 569.9 | 13.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,881.0 | 1,055.0 | 13.16× faster |
| roll | 1,024 elements | 6,359.1 | 479.7 | 13.26× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,893.3 | 217.4 | 13.31× faster |
| 2D vector length (norm) | pre-existing rows | 1,032.5 | 77.5 | 13.32× faster |
| all | 3 elements | 1,687.0 | 126.2 | 13.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,661.0 | 1,021.0 | 13.38× faster |
| distance | 3 elements | 1,608.6 | 119.5 | 13.46× faster |
| argwhere | 3 elements | 1,924.9 | 142.0 | 13.56× faster |
| squared distance | 3 elements | 1,020.2 | 75.1 | 13.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,793.0 | 1,010.0 | 13.66× faster |
| unique: axis=0, return index | 512 × 2 | 204,288.7 | 14,824.7 | 13.78× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,540.8 | 19,670.9 | 13.80× faster |
| 2D vector squared distance | pre-existing rows | 1,030.5 | 74.5 | 13.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,041.0 | 359.5 | 14.02× faster |
| Output reuse: mean | 8 × 3, float64 | 3,950.1 | 273.6 | 14.44× faster |
| random.randint | 3 elements | 4,105.3 | 283.9 | 14.46× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,130.4 | 15,448.1 | 14.70× faster |
| unravel index | 1,024 elements | 15,525.1 | 1,048.5 | 14.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,225.5 | 799.0 | 15.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,934.5 | 321.5 | 15.35× faster |
| normalize | 3 elements | 1,828.8 | 118.4 | 15.45× faster |
| 3D vector normalization | pre-existing rows | 1,837.2 | 118.6 | 15.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,210.5 | 786.5 | 15.53× faster |
| 2D vector normalization | pre-existing rows | 1,845.8 | 118.0 | 15.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,854.5 | 755.0 | 15.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,585.1 | 164.0 | 15.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,969.0 | 756.5 | 15.82× faster |
| roll | 3 elements | 5,719.5 | 360.8 | 15.85× faster |
| nanmin | 3 elements, finite/NaN | 2,328.9 | 140.3 | 16.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,164.5 | 786.0 | 16.75× faster |
| linspace | 3 elements | 4,245.5 | 249.6 | 17.01× faster |
| Output reuse: var | 8 × 3, float64 | 9,758.5 | 571.3 | 17.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,487.5 | 787.5 | 17.13× faster |
| nanmax | 3 elements, finite/NaN | 2,371.3 | 137.8 | 17.21× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,181.1 | 184.0 | 17.29× faster |
| unique: return counts | 8 elements | 8,607.2 | 494.2 | 17.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,191.0 | 750.0 | 17.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,192.0 | 745.5 | 17.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,860.6 | 839.4 | 17.70× faster |
| Output reuse: std | 8 × 3, float64 | 10,298.9 | 573.2 | 17.97× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,806.0 | 266.7 | 18.02× faster |
| Arguments: unique equal nan | 8 elements | 8,425.7 | 457.2 | 18.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,170.5 | 558.5 | 20.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,956.0 | 528.5 | 20.73× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,130.9 | 476.5 | 21.26× faster |
| Arguments: var correction | 8 × 3, float64 | 9,941.1 | 447.5 | 22.21× faster |
| Array protocol: contains | 3 int64 elements | 1,450.7 | 64.6 | 22.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,673.6 | 474.1 | 22.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,603.0 | 511.0 | 22.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,142.3 | 790.0 | 22.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,610.0 | 501.5 | 23.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,942.7 | 423.8 | 23.46× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,391.2 | 429.8 | 24.18× faster |
| Arguments: std correction | 8 × 3, float64 | 10,545.6 | 432.8 | 24.37× faster |
| Arguments: unique options | 8 elements | 18,407.9 | 741.4 | 24.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,940.5 | 514.0 | 25.18× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,713.0 | 501.5 | 25.35× faster |
| isclose | 3 elements | 13,104.4 | 504.2 | 25.99× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,387.5 | 516.5 | 27.86× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,382.0 | 512.0 | 28.09× faster |
| unique | 3 elements | 7,354.0 | 259.6 | 28.33× faster |
| std | 3 elements | 9,193.8 | 299.4 | 30.71× faster |
| allclose | 3 elements | 14,928.5 | 349.1 | 42.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,334.6 | 918.7 | 46.08× faster |
| unique: axis=0, return index | 8 × 2 | 32,123.5 | 644.7 | 49.83× faster |
| unique: axis=0, return counts | 8 × 2 | 38,919.1 | 669.2 | 58.16× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,508.8 | 872.6 | 59.03× faster |
| 3D vector cross product | pre-existing rows | 14,911.5 | 126.4 | 117.97× faster |
| cross | 3 elements | 15,076.0 | 126.3 | 119.37× faster |
| Array protocol: repr | 3 int64 elements | 19,793.6 | 103.2 | 191.80× faster |
| coplanar | 4 points | 20,174.0 | 69.8 | 289.03× faster |
| coplanar | 1,024 points | 1,171,184.0 | 1,698.9 | 689.38× faster |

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
