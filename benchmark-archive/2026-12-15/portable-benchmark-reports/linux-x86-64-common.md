# nvarray common-path full benchmark (x86_64, linux)

Measured on December 15, 2026 on George2 with GCC 11.4. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1867/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.30× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 770.4 | 2,887.4 | 3.75× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 766.3 | 2,844.5 | 3.71× slower |
| rint **NumPy wins** | 1,024 elements | 650.6 | 1,975.2 | 3.04× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 782.2 | 2,233.0 | 2.85× slower |
| floor **NumPy wins** | 1,024 elements | 633.0 | 1,677.0 | 2.65× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 778.2 | 2,042.7 | 2.62× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,378.4 | 3,341.9 | 2.42× slower |
| ceil **NumPy wins** | 1,024 elements | 639.7 | 1,487.7 | 2.33× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,068.0 | 8,972.0 | 2.21× slower |
| trunc **NumPy wins** | 1,024 elements | 656.8 | 1,442.6 | 2.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,159.5 | 8,995.0 | 2.16× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,171.2 | 12,482.4 | 2.02× slower |
| divide **NumPy wins** | 1,024 elements | 980.6 | 1,949.1 | 1.99× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,618.1 | 3,190.7 | 1.97× slower |
| true divide **NumPy wins** | 1,024 elements | 995.7 | 1,948.6 | 1.96× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,798.5 | 8,918.5 | 1.86× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,943.0 | 8,967.0 | 1.81× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,708.5 | 4,742.5 | 1.75× slower |
| fmin.different **NumPy wins** | 1,024 elements | 774.7 | 1,285.8 | 1.66× slower |
| fmax **NumPy wins** | 1,024 elements | 814.2 | 1,336.2 | 1.64× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 829.5 | 1,353.7 | 1.63× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,723.7 | 2,812.9 | 1.63× slower |
| fmin **NumPy wins** | 1,024 elements | 822.2 | 1,325.2 | 1.61× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,037.0 | 3,261.6 | 1.60× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,873.4 | 12,597.3 | 1.60× slower |
| sign **NumPy wins** | 1,024 elements | 1,197.7 | 1,860.6 | 1.55× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,585.0 | 2,454.0 | 1.55× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,179.5 | 6,463.5 | 1.55× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,962.9 | 6,072.0 | 1.53× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,182.0 | 6,389.0 | 1.53× slower |
| right shift **NumPy wins** | 1,024 elements | 768.9 | 1,169.8 | 1.52× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 640.0 | 966.5 | 1.51× slower |
| Array method: min **NumPy wins** | 1,024 elements | 723.2 | 1,090.6 | 1.51× slower |
| round **NumPy wins** | 1,024 elements | 1,256.8 | 1,894.7 | 1.51× slower |
| Array method: max **NumPy wins** | 1,024 elements | 722.3 | 1,087.1 | 1.51× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,171.8 | 4,742.2 | 1.50× slower |
| around **NumPy wins** | 1,024 elements | 1,337.7 | 1,962.7 | 1.47× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 823.2 | 1,177.7 | 1.43× slower |
| not equal **NumPy wins** | 1,024 elements | 533.0 | 753.6 | 1.41× slower |
| maximum **NumPy wins** | 1,024 elements | 739.6 | 1,045.6 | 1.41× slower |
| minimum **NumPy wins** | 1,024 elements | 738.2 | 1,043.3 | 1.41× slower |
| count nonzero **NumPy wins** | 1,024 elements | 782.9 | 1,104.3 | 1.41× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,036.0 | 2,865.0 | 1.41× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 659.6 | 928.1 | 1.41× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 681.2 | 958.1 | 1.41× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,197.5 | 1,674.0 | 1.40× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,423.2 | 1,982.3 | 1.39× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 838.3 | 1,166.8 | 1.39× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,444.5 | 1,983.2 | 1.37× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,754.0 | 6,458.0 | 1.36× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,833.5 | 6,532.5 | 1.35× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,176.8 | 1,588.0 | 1.35× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,421.1 | 1,893.5 | 1.33× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,424.9 | 1,890.0 | 1.33× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,546.2 | 4,686.8 | 1.32× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,740.0 | 2,290.0 | 1.32× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,565.2 | 4,674.1 | 1.31× slower |
| equal **NumPy wins** | 1,024 elements | 575.0 | 747.5 | 1.30× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,200.5 | 1,547.4 | 1.29× slower |
| greater **NumPy wins** | 1,024 elements | 538.2 | 693.5 | 1.29× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,499.1 | 3,169.8 | 1.27× slower |
| bincount **NumPy wins** | 1,024 elements | 1,378.0 | 1,730.4 | 1.26× slower |
| less equal **NumPy wins** | 1,024 elements | 538.8 | 675.6 | 1.25× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,146.4 | 15,150.1 | 1.25× slower |
| isnan **NumPy wins** | 1,024 elements | 565.6 | 705.0 | 1.25× slower |
| argmax **NumPy wins** | 1,024 elements | 1,133.1 | 1,406.8 | 1.24× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,413.0 | 5,339.5 | 1.21× slower |
| less **NumPy wins** | 1,024 elements | 576.7 | 695.1 | 1.21× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,205.7 | 7,463.2 | 1.20× slower |
| logical or **NumPy wins** | 1,024 elements | 1,618.8 | 1,937.9 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,500.7 | 1,788.7 | 1.19× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,575.0 | 5,370.0 | 1.17× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,808.6 | 26,758.6 | 1.17× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,668.5 | 15,987.1 | 1.17× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,659.5 | 5,430.0 | 1.17× slower |
| sqrt out **NumPy wins** | 512 elements | 775.9 | 902.9 | 1.16× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,627.0 | 5,351.5 | 1.16× slower |
| vecdot **NumPy wins** | 1,024 elements | 766.8 | 881.9 | 1.15× slower |
| isinf **NumPy wins** | 1,024 elements | 586.2 | 673.9 | 1.15× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 831.7 | 955.2 | 1.15× slower |
| greater equal **NumPy wins** | 1,024 elements | 577.9 | 660.7 | 1.14× slower |
| isfinite **NumPy wins** | 1,024 elements | 614.4 | 701.8 | 1.14× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,050.2 | 1,188.4 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,735.0 | 18,883.0 | 1.13× slower |
| unique **NumPy wins** | 1,024 elements | 10,146.7 | 11,442.3 | 1.13× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 850.1 | 955.8 | 1.12× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,811.5 | 5,373.5 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,988.0 | 18,966.5 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,488.0 | 20,639.0 | 1.12× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,455.2 | 10,530.8 | 1.11× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 597.7 | 665.1 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,975.0 | 18,847.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,170.5 | 21,040.0 | 1.10× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,017.0 | 69,757.2 | 1.09× slower |
| left shift **NumPy wins** | 1,024 elements | 737.0 | 800.1 | 1.09× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 4,968.5 | 5,371.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,497.0 | 18,869.0 | 1.08× slower |
| arctan **NumPy wins** | 1,024 elements | 6,249.6 | 6,696.6 | 1.07× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 744.6 | 797.2 | 1.07× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,824.4 | 68,269.9 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,063.5 | 1,135.0 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,622.6 | 1,726.3 | 1.06× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 628.9 | 668.9 | 1.06× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 631.5 | 671.1 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,948.5 | 15,842.9 | 1.06× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 626.8 | 664.2 | 1.06× slower |
| argmin **NumPy wins** | 1,024 elements | 1,119.4 | 1,178.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 86.7 | 1.05× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 598.4 | 629.2 | 1.05× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 602.8 | 629.9 | 1.04× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,125.0 | 5,354.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.8 | 87.4 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,806.5 | 18,559.5 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,752.5 | 20,571.5 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,885.5 | 18,604.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 85.9 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,116.4 | 8,370.3 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,127.4 | 8,362.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,225.0 | 5,365.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.2 | 86.4 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,857.5 | 20,280.5 | 1.02× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 1,100.5 | 1,117.3 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,317.5 | 5,393.0 | 1.01× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 842.4 | 853.5 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,303.0 | 5,354.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 661.2 | 665.3 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,921.5 | 8,969.8 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,473.9 | 69,847.7 | 1.01× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,555.6 | 2,563.8 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.0 | 1.00× slower |
| Output reuse: arccos | 512 × 3, float64 | 9,610.0 | 9,562.7 | 1.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,345.0 | 18,235.0 | 1.01× faster |
| integer greater | 1,024 elements, int64 | 671.5 | 665.0 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,970.6 | 68,186.0 | 1.01× faster |
| integer less | 1,024 elements, int64 | 673.9 | 664.5 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,069.1 | 24,718.2 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.3 | 46.6 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,414.5 | 18,059.0 | 1.02× faster |
| log | 1,024 elements | 6,092.8 | 5,955.8 | 1.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,590.2 | 2,517.1 | 1.03× faster |
| integer operator.equal | 1,024 elements, int64 | 677.6 | 658.2 | 1.03× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 888.5 | 862.0 | 1.03× faster |
| integer less equal | 1,024 elements, int64 | 686.0 | 665.2 | 1.03× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,412.5 | 1,367.5 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 8,853.8 | 8,499.4 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,129.8 | 60,342.2 | 1.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,246.6 | 2,144.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,696.8 | 67,454.6 | 1.05× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,119.0 | 1,067.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 212.9 | 202.9 | 1.05× faster |
| floor divide | 1,024 elements | 9,039.8 | 8,607.4 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,274.0 | 4,992.0 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,341.5 | 5,026.0 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,284.0 | 4,957.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,925.5 | 13,016.5 | 1.07× faster |
| integer operator.not equal | 1,024 elements, int64 | 704.1 | 657.8 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 945.5 | 883.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,363.0 | 5,008.0 | 1.07× faster |
| Array method: tolist | 3 elements | 126.4 | 118.0 | 1.07× faster |
| pow | 1,024 elements | 16,760.7 | 15,620.3 | 1.07× faster |
| power | 1,024 elements | 16,768.2 | 15,608.6 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,547.0 | 3,291.0 | 1.08× faster |
| integer operator.absolute | 1,024 elements, int64 | 672.7 | 621.5 | 1.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,559.5 | 3,287.3 | 1.08× faster |
| pow | 3 elements | 412.5 | 380.0 | 1.09× faster |
| power | 3 elements | 412.5 | 380.0 | 1.09× faster |
| Output reuse: less equal | 512 × 3, float64 | 837.5 | 769.2 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 898.5 | 824.5 | 1.09× faster |
| in-place mod | 1,024 elements | 9,059.0 | 8,308.5 | 1.09× faster |
| integer mod | 1,024 elements, int64 | 8,467.2 | 7,692.5 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 973.5 | 883.5 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,457.5 | 7,675.2 | 1.10× faster |
| linalg.norm | 1,024 elements | 1,153.2 | 1,044.3 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 128.1 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,499.8 | 7,687.8 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 289.0 | 260.4 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,336.6 | 16,467.7 | 1.11× faster |
| ptp | 1,024 elements | 2,415.2 | 2,166.9 | 1.11× faster |
| log1p | 1,024 elements | 8,381.7 | 7,514.0 | 1.12× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.0 | 506.5 | 1.12× faster |
| normalize | 1,024 elements | 2,738.1 | 2,454.5 | 1.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,000.2 | 2,675.6 | 1.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,494.5 | 3,104.0 | 1.13× faster |
| integer operator.less | 1,024 elements, int64 | 743.4 | 658.0 | 1.13× faster |
| Output reuse: signbit | 512 × 3, float64 | 594.1 | 524.9 | 1.13× faster |
| mod | 3 elements | 393.5 | 346.9 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 137.9 | 121.5 | 1.13× faster |
| integer operator.greater | 1,024 elements, int64 | 747.8 | 658.2 | 1.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 749.4 | 659.6 | 1.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 747.1 | 657.5 | 1.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,714.0 | 1,506.5 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.3 | 155.5 | 1.14× faster |
| remainder | 3 elements | 392.4 | 343.8 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 120.4 | 1.14× faster |
| Array method: transpose | 1,024 elements | 237.8 | 207.7 | 1.14× faster |
| Array method: transpose | 3 elements | 237.7 | 207.3 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.5 | 119.8 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.4 | 121.3 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 517.6 | 449.3 | 1.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,681.0 | 3,182.5 | 1.16× faster |
| exp | 1,024 elements | 5,993.1 | 5,165.7 | 1.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,140.5 | 3,545.5 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,595.5 | 3,078.5 | 1.17× faster |
| integer operator.multiply | 1,024 elements, int64 | 877.2 | 750.5 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 407.1 | 346.9 | 1.17× faster |
| Output reuse: invert | 512 × 3, int64 | 641.7 | 546.8 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,115.5 | 5,210.0 | 1.17× faster |
| divmod | 1,024 elements | 10,194.5 | 8,678.6 | 1.17× faster |
| Output reuse: log | 8 × 3, float64 | 531.8 | 450.5 | 1.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,300.4 | 17,163.4 | 1.18× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 852.0 | 1.19× faster |
| Arguments: astype dtype | 8 × 3, float64 | 377.2 | 317.7 | 1.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,725.5 | 2,293.5 | 1.19× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,837.4 | 10,781.0 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,695.0 | 3,100.0 | 1.19× faster |
| operator.divmod | 1,024 elements | 10,077.8 | 8,453.6 | 1.19× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,183.0 | 2,668.5 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,417.0 | 3,698.0 | 1.19× faster |
| integer divmod | 1,024 elements, int64 | 10,065.0 | 8,416.3 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,145.5 | 3,451.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,068.5 | 889.5 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,106.5 | 5,080.5 | 1.20× faster |
| Output reuse: trunc | 8 × 3, float64 | 393.7 | 327.0 | 1.20× faster |
| Array method: tobytes | 3 elements | 106.9 | 88.7 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 557.9 | 459.6 | 1.21× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,214.4 | 1,823.1 | 1.21× faster |
| trunc | 3 elements | 381.4 | 313.7 | 1.22× faster |
| interp | 1,024 elements | 7,431.8 | 6,102.3 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 970.5 | 796.5 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,443.5 | 6,925.5 | 1.22× faster |
| floor divide | 3 elements | 391.8 | 321.3 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,412.5 | 1,157.3 | 1.22× faster |
| square | 3 elements | 370.7 | 303.1 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,581.0 | 2,927.0 | 1.22× faster |
| log2 | 1,024 elements | 7,410.3 | 6,049.9 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,828.5 | 3,119.0 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,743.0 | 2,234.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,920.0 | 3,176.5 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 507.1 | 407.8 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,065.5 | 856.8 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,338.5 | 6,703.0 | 1.24× faster |
| Output reuse: exp | 8 × 3, float64 | 526.4 | 422.4 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,058.0 | 845.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,301.0 | 5,003.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,369.0 | 5,052.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,342.0 | 5,021.5 | 1.26× faster |
| Output reuse: square | 8 × 3, float64 | 391.3 | 309.4 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,415.5 | 5,066.0 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,801.7 | 51,134.3 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,791.2 | 8,513.5 | 1.27× faster |
| Output reuse: arcsin | 8 × 3, float64 | 573.1 | 451.9 | 1.27× faster |
| Output reuse: exp | 512 × 3, float64 | 8,718.1 | 6,855.2 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 620.8 | 488.0 | 1.27× faster |
| Array method: astype | 1,024 elements | 825.9 | 648.3 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,570.0 | 9,858.7 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,237.8 | 967.8 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,618.1 | 9,844.9 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,425.5 | 6,561.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,143.3 | 45,203.3 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,733.5 | 2,902.5 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,552.8 | 9,737.9 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,265.0 | 6,404.5 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 772.2 | 593.2 | 1.30× faster |
| random.randint | 1,024 elements | 11,383.8 | 8,730.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,247.0 | 954.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,853.0 | 2,945.5 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 553.3 | 421.1 | 1.31× faster |
| subtract | 1,024 elements | 695.5 | 525.8 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.0 | 119.9 | 1.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,064.6 | 13,558.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,979.5 | 2,970.0 | 1.34× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,382.1 | 1,029.8 | 1.34× faster |
| sin out | 512 elements | 4,049.1 | 2,998.7 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.0 | 116.9 | 1.35× faster |
| square | 1,024 elements | 630.6 | 463.8 | 1.36× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,052.1 | 771.7 | 1.36× faster |
| signbit | 1,024 elements | 539.4 | 395.2 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,465.1 | 1,072.4 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,933.5 | 6,532.5 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,331.5 | 3,166.5 | 1.37× faster |
| multiply | 1,024 elements | 822.2 | 598.3 | 1.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,406.9 | 1,022.1 | 1.38× faster |
| clip | 1,024 elements | 2,379.3 | 1,724.6 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,775.5 | 6,340.0 | 1.38× faster |
| Array method: reshape | 1,024 elements | 214.8 | 154.6 | 1.39× faster |
| squeeze | 1 × 3 | 283.5 | 203.9 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.6 | 272.8 | 1.39× faster |
| hypot | 1,024 elements | 9,106.4 | 6,530.8 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,505.0 | 3,221.0 | 1.40× faster |
| expm1 | 1,024 elements | 7,461.0 | 5,325.3 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,935.5 | 14,938.5 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,121.5 | 14,334.5 | 1.40× faster |
| random.seed | seed value | 1,372.3 | 976.2 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,386.5 | 3,109.0 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 239.8 | 169.8 | 1.41× faster |
| Array method: ravel | 1,024 elements | 137.9 | 97.4 | 1.42× faster |
| Array method: ravel | 3 elements | 137.9 | 97.0 | 1.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,098.5 | 2,882.5 | 1.42× faster |
| integer floor divide | 1,024 elements, int64 | 8,275.6 | 5,812.7 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,606.0 | 2,524.0 | 1.43× faster |
| amax | 1,024 elements | 1,476.9 | 1,033.1 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,503.7 | 1,049.9 | 1.43× faster |
| interp.periodic | 1,024 elements | 38,048.5 | 26,528.9 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,673.0 | 2,557.0 | 1.44× faster |
| Arguments: take clip | 8 × 3, float64 | 977.7 | 680.5 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,489.5 | 1,036.0 | 1.44× faster |
| amin | 1,024 elements | 1,487.7 | 1,033.6 | 1.44× faster |
| nonzero | 1,024 elements | 2,919.4 | 2,027.8 | 1.44× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,290.3 | 3,668.7 | 1.44× faster |
| operator.floordiv | 1,024 elements | 8,386.7 | 5,811.7 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,190.5 | 822.9 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,269.0 | 2,948.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.4 | 91.4 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.0 | 977.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,787.5 | 2,611.5 | 1.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,817.7 | 3,319.5 | 1.45× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,684.0 | 2,537.2 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,743.5 | 1,200.2 | 1.45× faster |
| float64 | scalar 3 | 132.2 | 91.0 | 1.45× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,259.5 | 866.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,522.0 | 3,110.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,653.5 | 2,511.0 | 1.45× faster |
| take | 1,024 elements | 2,271.2 | 1,560.5 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 860.1 | 590.7 | 1.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,075.0 | 737.9 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 544.8 | 373.9 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,200.0 | 823.5 | 1.46× faster |
| frombuffer.writable | 3 elements | 247.4 | 169.7 | 1.46× faster |
| log10 | 1,024 elements | 9,371.1 | 6,410.2 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,071.5 | 2,094.0 | 1.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,528.7 | 17,389.9 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,431.5 | 973.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,033.0 | 2,060.5 | 1.47× faster |
| Output reuse: power | 8 × 3, float64 | 1,072.9 | 728.8 | 1.47× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,593.9 | 7,868.7 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,905.5 | 1,967.5 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,533.5 | 3,067.0 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,272.5 | 6,944.8 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,355.5 | 11,710.5 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,568.5 | 3,082.5 | 1.48× faster |
| integer multiply | 1,024 elements, int64 | 790.3 | 532.6 | 1.48× faster |
| frombuffer | 3 elements | 248.5 | 167.4 | 1.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,861.7 | 17,381.7 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,301.0 | 14,304.5 | 1.49× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,074.6 | 17,496.5 | 1.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 989.4 | 662.8 | 1.49× faster |
| Array method: reshape | 3 elements | 207.0 | 138.6 | 1.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,798.0 | 2,540.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,329.5 | 888.5 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,784.5 | 2,528.5 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,947.5 | 1,966.0 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,650.5 | 11,093.5 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,841.0 | 3,225.0 | 1.50× faster |
| frombuffer | 1,024 elements | 250.1 | 166.5 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,873.5 | 2,568.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,850.5 | 14,483.0 | 1.51× faster |
| atleast 1d | 1,024 elements | 246.6 | 163.3 | 1.51× faster |
| fromiter | 1,024 elements | 19,974.7 | 13,226.1 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,525.0 | 14,248.0 | 1.51× faster |
| integer negative | 1,024 elements, int64 | 516.1 | 341.2 | 1.51× faster |
| atleast 1d | 3 elements | 248.4 | 164.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,798.0 | 3,167.5 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,358.7 | 1,553.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,065.8 | 700.6 | 1.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 836.5 | 549.1 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,117.5 | 12,494.5 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,433.0 | 934.5 | 1.53× faster |
| arctan2 | 1,024 elements | 16,719.7 | 10,886.1 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,709.5 | 14,120.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,361.5 | 14,481.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,655.5 | 13,999.5 | 1.55× faster |
| Output reuse: sin | 512 × 3, float64 | 10,349.6 | 6,680.1 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,308.1 | 3,425.8 | 1.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,129.0 | 12,343.5 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,514.5 | 976.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,511.0 | 5,483.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,301.0 | 5,345.5 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,433.0 | 922.5 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.0 | 936.0 | 1.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,670.9 | 8,798.1 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 675.7 | 434.3 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,460.0 | 935.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 403.4 | 258.3 | 1.56× faster |
| in-place right shift | 1,024 elements | 1,271.0 | 813.5 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 771.0 | 493.3 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,387.5 | 12,401.5 | 1.56× faster |
| integer divide | 1,024 elements, int64 | 2,429.9 | 1,553.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,883.0 | 12,061.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,824.0 | 11,345.5 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,394.0 | 886.5 | 1.57× faster |
| integer add | 1,024 elements, int64 | 687.4 | 436.2 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.2 | 244.7 | 1.58× faster |
| bitwise and | 1,024 elements | 680.9 | 430.0 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,304.9 | 2,087.0 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 478.2 | 301.6 | 1.59× faster |
| concatenate | 3 elements | 604.4 | 380.8 | 1.59× faster |
| flatnonzero | 1,024 elements | 3,366.1 | 2,119.1 | 1.59× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,607.5 | 1,009.0 | 1.59× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,276.0 | 800.5 | 1.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,545.0 | 969.0 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 833.3 | 521.8 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,373.0 | 12,129.0 | 1.60× faster |
| Arguments: transpose axes | 512 × 3, float64 | 475.7 | 297.8 | 1.60× faster |
| nvarray | 3 elements | 169.8 | 106.2 | 1.60× faster |
| where(condition): 1d | 8 elements | 372.7 | 232.7 | 1.60× faster |
| iterable | 3 elements | 134.3 | 83.8 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.5 | 923.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,974.0 | 11,835.0 | 1.60× faster |
| iterable | 1,024 elements | 134.1 | 83.5 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 792.5 | 492.6 | 1.61× faster |
| Output reuse: add | 512 × 3, float64 | 971.8 | 603.0 | 1.61× faster |
| flip | 1,024 elements | 418.7 | 259.7 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,347.0 | 11,342.5 | 1.62× faster |
| Arguments: fromiter count | 8 Python integers | 711.4 | 439.6 | 1.62× faster |
| flip | 3 elements | 417.1 | 257.7 | 1.62× faster |
| in-place power | 1,024 elements | 792.0 | 488.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,411.5 | 869.0 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,505.0 | 1,538.6 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,381.5 | 848.5 | 1.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,192.0 | 731.5 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 2,413.9 | 1,481.1 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,956.5 | 4,881.0 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 995.7 | 610.7 | 1.63× faster |
| add | 1,024 elements | 849.1 | 520.2 | 1.63× faster |
| bitwise xor | 1,024 elements | 687.0 | 420.4 | 1.63× faster |
| zeros | 3 elements | 169.7 | 103.8 | 1.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.5 | 730.5 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 733.3 | 448.4 | 1.64× faster |
| absolute | 1,024 elements | 627.8 | 383.7 | 1.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,765.7 | 6,576.2 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,380.0 | 2,059.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,784.5 | 4,734.0 | 1.64× faster |
| var | 1,024 elements | 10,085.6 | 6,129.7 | 1.65× faster |
| Output reuse: multiply | 512 × 3, float64 | 987.1 | 599.8 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.0 | 912.0 | 1.65× faster |
| abs | 1,024 elements | 632.1 | 382.3 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 730.5 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,509.0 | 3,321.0 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,509.0 | 907.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,361.5 | 5,021.5 | 1.67× faster |
| empty | 3 elements | 167.6 | 100.5 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.5 | 733.5 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,860.5 | 15,497.0 | 1.67× faster |
| array equal | 1,024 elements | 1,662.1 | 996.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,343.0 | 804.0 | 1.67× faster |
| in-place floor divide | 1,024 elements | 1,979.5 | 1,182.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 603.5 | 1.68× faster |
| concatenate | 1,024 elements | 1,094.5 | 652.8 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,480.8 | 878.9 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,236.9 | 1,325.1 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,461.0 | 865.0 | 1.69× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,024.0 | 604.5 | 1.69× faster |
| zeros | 1,024 elements | 320.2 | 189.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,531.0 | 903.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,641.5 | 5,098.0 | 1.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,324.0 | 1,960.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.5 | 714.0 | 1.70× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 428.0 | 252.0 | 1.70× faster |
| copysign | 3 elements | 396.2 | 232.7 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,124.7 | 659.9 | 1.70× faster |
| Arguments: bincount weights | 8 elements | 531.1 | 311.4 | 1.71× faster |
| ndim | 3 elements | 182.5 | 107.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,849.0 | 2,841.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,576.0 | 2,093.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.5 | 736.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.5 | 722.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 432.0 | 252.0 | 1.71× faster |
| diagonal | 32 × 32 | 613.1 | 357.2 | 1.72× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,613.5 | 940.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,951.5 | 2,877.0 | 1.72× faster |
| fromiter | 3 elements | 537.0 | 311.7 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,590.5 | 14,270.5 | 1.72× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 419.0 | 243.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,253.0 | 3,623.5 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,258.5 | 729.0 | 1.73× faster |
| ndim | 1,024 elements | 184.8 | 107.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,977.0 | 2,881.5 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,190.0 | 13,986.0 | 1.73× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,628.5 | 941.5 | 1.73× faster |
| integer operator.add | 1,024 elements, int64 | 730.5 | 422.2 | 1.73× faster |
| nvarray | 1,024 elements | 295.1 | 170.5 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 728.5 | 1.73× faster |
| indices | 32 × 32 | 3,198.5 | 1,847.6 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,823.0 | 1,052.1 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,811.5 | 2,199.5 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,978.0 | 14,402.5 | 1.73× faster |
| diagonal | 1 × 3 | 621.4 | 358.1 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,160.0 | 1,819.5 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,100.1 | 633.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 427.0 | 245.5 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 437.5 | 251.5 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,961.0 | 2,846.5 | 1.74× faster |
| array | 3 elements | 319.5 | 183.3 | 1.74× faster |
| fabs | 3 elements | 363.1 | 207.9 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,617.5 | 2,068.0 | 1.75× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.7 | 446.6 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 718.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,433.5 | 2,531.0 | 1.75× faster |
| array equiv | 1,024 elements | 1,980.2 | 1,130.1 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,260.0 | 719.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 730.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,580.5 | 3,750.0 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,577.5 | 12,858.0 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,646.5 | 14,033.5 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,882.0 | 2,202.5 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.0 | 738.5 | 1.76× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,214.0 | 1,254.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,823.0 | 4,996.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,516.0 | 3,122.5 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.0 | 706.0 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 940.5 | 530.6 | 1.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,086.5 | 15,280.0 | 1.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.5 | 744.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,914.5 | 2,205.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.0 | 633.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,499.0 | 2,533.5 | 1.78× faster |
| multiply | 3 elements | 373.7 | 210.2 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 441.0 | 248.0 | 1.78× faster |
| subtract | 3 elements | 371.8 | 208.9 | 1.78× faster |
| add | 3 elements | 374.9 | 210.6 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 437.3 | 245.6 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.5 | 721.5 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 740.0 | 1.78× faster |
| empty like | 3 elements | 282.5 | 158.4 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,271.5 | 712.5 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,809.0 | 1,571.5 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,607.5 | 12,633.0 | 1.79× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.7 | 246.4 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,155.5 | 644.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,739.5 | 2,082.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,893.5 | 10,516.5 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,013.5 | 10,025.5 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,960.0 | 4,985.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,603.5 | 2,559.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,618.0 | 899.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 740.5 | 1.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,137.8 | 3,967.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,855.0 | 10,457.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,256.5 | 1,805.5 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,904.0 | 2,162.5 | 1.81× faster |
| empty | 1,024 elements | 217.8 | 120.5 | 1.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,073.0 | 14,405.0 | 1.81× faster |
| arange | 3 elements | 354.5 | 195.8 | 1.81× faster |
| Output reuse: arccos | 8 × 3, float64 | 547.4 | 301.9 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,094.0 | 2,257.0 | 1.81× faster |
| Array method: all | 1,024 elements | 1,268.4 | 698.9 | 1.81× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,979.0 | 9,344.0 | 1.82× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 751.9 | 413.5 | 1.82× faster |
| var | 3 elements | 8,509.2 | 4,675.6 | 1.82× faster |
| fmax | 3 elements | 430.1 | 236.2 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,943.5 | 2,165.5 | 1.82× faster |
| size | 3 elements | 222.3 | 121.8 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,639.0 | 2,540.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,631.0 | 893.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,376.0 | 2,395.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,327.0 | 726.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,758.0 | 3,150.0 | 1.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,216.8 | 1,759.5 | 1.83× faster |
| size | 1,024 elements | 221.8 | 121.3 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 755.0 | 412.7 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.5 | 586.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,595.0 | 11,236.0 | 1.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,454.5 | 14,973.5 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 440.7 | 240.3 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,739.5 | 2,581.5 | 1.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,097.5 | 2,776.0 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.5 | 713.5 | 1.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 1,470.0 | 1.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,208.0 | 657.5 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,280.0 | 696.0 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,023.0 | 556.0 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 406.8 | 221.0 | 1.84× faster |
| Output reuse: tan | 512 × 3, float64 | 11,555.6 | 6,274.6 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,742.5 | 2,573.0 | 1.84× faster |
| operator.xor | 1,024 elements | 762.5 | 413.2 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,405.5 | 2,386.5 | 1.85× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,898.5 | 3,193.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,047.0 | 566.5 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.0 | 708.5 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.5 | 695.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,501.0 | 809.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,118.0 | 2,220.5 | 1.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.7 | 208.5 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,617.5 | 11,651.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,584.5 | 10,001.5 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,462.5 | 9,395.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,838.0 | 2,064.5 | 1.86× faster |
| atleast 2d | 3 elements | 475.0 | 255.5 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,029.5 | 2,705.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,892.0 | 2,092.5 | 1.86× faster |
| expm1 | 3 elements | 378.7 | 203.4 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,368.5 | 734.5 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,045.5 | 560.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,802.5 | 1,502.0 | 1.87× faster |
| bincount | 3 elements | 356.4 | 190.8 | 1.87× faster |
| integer operator.subtract | 1,024 elements, int64 | 789.3 | 422.5 | 1.87× faster |
| column stack | 1,024 elements | 2,651.3 | 1,416.2 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,199.5 | 1,174.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 701.5 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,217.5 | 12,388.5 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,110.0 | 2,192.5 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,526.0 | 814.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.5 | 2,222.5 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.5 | 576.5 | 1.88× faster |
| searchsorted | 1,024 elements | 13,602.4 | 7,240.3 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,205.5 | 1,705.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,220.0 | 2,240.0 | 1.88× faster |
| fmin | 3 elements | 443.1 | 235.2 | 1.88× faster |
| bitwise or | 1,024 elements | 681.9 | 361.9 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,091.5 | 1,639.5 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,614.3 | 2,445.4 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.5 | 567.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,626.0 | 3,502.0 | 1.89× faster |
| atleast 2d | 1,024 elements | 484.3 | 255.8 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,378.5 | 11,289.5 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,510.0 | 2,899.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 575.5 | 1.90× faster |
| logical xor | 3 elements | 370.4 | 194.6 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,369.5 | 718.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,081.0 | 1,615.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,100.5 | 11,059.0 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,169.0 | 2,184.0 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 754.0 | 394.6 | 1.91× faster |
| Array method: copy | 3 elements | 242.0 | 126.6 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,528.5 | 3,411.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,554.0 | 12,300.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,074.0 | 1,604.5 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 386.5 | 201.7 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,855.0 | 1,488.5 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,522.5 | 2,357.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,567.5 | 2,380.0 | 1.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,326.0 | 690.5 | 1.92× faster |
| arcsin | 3 elements | 375.7 | 195.6 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 396.8 | 206.1 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 571.5 | 1.93× faster |
| integer operator.negative | 1,024 elements, int64 | 604.9 | 314.1 | 1.93× faster |
| Array method: flatten | 3 elements | 246.8 | 128.0 | 1.93× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,236.5 | 14,120.9 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,691.5 | 2,948.5 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 410.8 | 212.7 | 1.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.5 | 577.0 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,687.5 | 2,943.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,139.5 | 2,138.5 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,565.5 | 11,650.5 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,657.5 | 855.0 | 1.94× faster |
| log1p | 3 elements | 384.4 | 198.2 | 1.94× faster |
| exp | 3 elements | 377.4 | 194.5 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,558.5 | 1,833.5 | 1.94× faster |
| log2 | 3 elements | 384.1 | 197.8 | 1.94× faster |
| rint | 3 elements | 361.4 | 185.6 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,973.5 | 2,550.0 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,123.5 | 576.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,422.0 | 10,974.0 | 1.95× faster |
| arctan | 3 elements | 379.5 | 194.3 | 1.95× faster |
| copy | 3 elements | 428.8 | 219.3 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,330.0 | 1,703.0 | 1.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.0 | 561.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,371.0 | 1,723.5 | 1.96× faster |
| log | 3 elements | 377.6 | 193.0 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,924.0 | 1,492.5 | 1.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,604.0 | 11,025.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,278.0 | 3,712.0 | 1.96× faster |
| log10 | 3 elements | 383.0 | 195.3 | 1.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 1,527.0 | 1.96× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,149.0 | 584.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,584.0 | 2,838.5 | 1.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.0 | 557.5 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,149.5 | 584.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,452.1 | 737.6 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 292.6 | 148.6 | 1.97× faster |
| bitwise not | 1,024 elements | 590.9 | 299.8 | 1.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.5 | 547.5 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,247.5 | 11,278.0 | 1.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 558.5 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,474.5 | 1,760.0 | 1.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.5 | 554.0 | 1.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.7 | 191.1 | 1.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 676.5 | 1.98× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,682.0 | 850.0 | 1.98× faster |
| empty like | 1,024 elements | 312.9 | 158.0 | 1.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.0 | 664.0 | 1.98× faster |
| sinh | 3 elements | 402.9 | 203.3 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 400.3 | 201.9 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,642.5 | 10,910.0 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,152.0 | 580.0 | 1.99× faster |
| integer divmod | 3 elements, int64 | 951.3 | 478.7 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 397.3 | 199.9 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,189.5 | 3,615.5 | 1.99× faster |
| logical or | 3 elements | 382.6 | 192.4 | 1.99× faster |
| Output reuse: concatenate | 8 × 3, float64 | 766.8 | 385.5 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 396.2 | 199.1 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 716.5 | 360.0 | 1.99× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,849.0 | 929.0 | 1.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,807.5 | 1,410.0 | 1.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,775.5 | 1,393.0 | 1.99× faster |
| 3D vector addition | pre-existing rows | 400.1 | 200.7 | 1.99× faster |
| bitwise invert | 1,024 elements | 599.6 | 300.6 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,968.0 | 2,490.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,155.5 | 579.0 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 656.0 | 328.3 | 2.00× faster |
| true divide | 3 elements | 358.3 | 179.2 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,368.0 | 684.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.0 | 537.5 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,407.8 | 2,701.6 | 2.00× faster |
| divide | 3 elements | 358.0 | 178.5 | 2.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,809.5 | 1,899.0 | 2.01× faster |
| degrees | 3 elements | 327.2 | 163.1 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,855.5 | 2,918.5 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,788.5 | 2,883.5 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,986.0 | 2,482.5 | 2.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,374.0 | 684.0 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.6 | 198.8 | 2.01× faster |
| where(condition): 2d | 8 × 2 | 673.1 | 334.7 | 2.01× faster |
| 2D vector addition | pre-existing rows | 399.3 | 198.5 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,532.0 | 2,252.0 | 2.01× faster |
| operator.divmod | 3 elements | 1,018.7 | 506.2 | 2.01× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,057.0 | 524.4 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,885.5 | 935.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,702.0 | 10,759.0 | 2.02× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,977.0 | 980.0 | 2.02× faster |
| Output reuse: sin | 8 × 3, float64 | 552.6 | 273.9 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,748.5 | 866.5 | 2.02× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 550.5 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,362.5 | 672.0 | 2.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 543.0 | 2.03× faster |
| fmin.different | 3 elements | 402.5 | 198.2 | 2.03× faster |
| deg2rad | 3 elements | 327.4 | 160.9 | 2.03× faster |
| array split | 1,024 elements | 5,576.9 | 2,739.0 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,221.0 | 599.5 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,500.6 | 2,698.4 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,177.5 | 577.5 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,028.2 | 1,973.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,497.0 | 2,199.5 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 723.4 | 353.7 | 2.05× faster |
| rad2deg | 3 elements | 333.1 | 162.8 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,594.0 | 2,237.0 | 2.05× faster |
| Output reuse: cos | 8 × 3, float64 | 561.0 | 272.7 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,427.5 | 2,147.0 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 864.0 | 418.5 | 2.06× faster |
| Output reuse: add | 8 × 3, float64 | 663.8 | 321.4 | 2.07× faster |
| cumprod | 1,024 elements | 5,239.9 | 2,535.5 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 736.4 | 356.1 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,904.0 | 920.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,131.5 | 1,513.0 | 2.07× faster |
| Arguments: interp period | 512 elements | 16,386.4 | 7,902.6 | 2.07× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,648.2 | 5,614.1 | 2.07× faster |
| negative | 1,024 elements | 618.4 | 297.9 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,523.0 | 2,172.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 861.0 | 413.5 | 2.08× faster |
| arange | 1,024 elements | 697.4 | 334.7 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 2,129.5 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,549.0 | 2,175.5 | 2.09× faster |
| arcsinh | 3 elements | 405.1 | 193.6 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,599.0 | 2,196.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,195.5 | 1,525.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,210.5 | 1,531.5 | 2.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,694.0 | 1,758.0 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,032.0 | 967.0 | 2.10× faster |
| split | 1,024 elements | 6,053.7 | 2,880.7 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,046.0 | 2,399.5 | 2.10× faster |
| Output reuse: take | 512 × 3, float64 | 3,449.7 | 1,640.3 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.5 | 530.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,281.0 | 5,829.5 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 666.6 | 316.3 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,692.0 | 1,751.5 | 2.11× faster |
| isneginf | 1,024 elements | 1,738.6 | 824.0 | 2.11× faster |
| prod | 1,024 elements | 2,410.3 | 1,142.3 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,675.0 | 1,741.0 | 2.11× faster |
| integer operator.invert | 1,024 elements, int64 | 612.0 | 289.5 | 2.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 748.3 | 353.3 | 2.12× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,378.1 | 1,122.6 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 867.5 | 409.5 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.0 | 514.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 717.5 | 338.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.0 | 527.5 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.0 | 519.5 | 2.13× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,104.5 | 1,459.1 | 2.13× faster |
| sin out | 8 elements | 459.1 | 215.6 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,179.5 | 1,491.5 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,356.5 | 636.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.0 | 573.0 | 2.13× faster |
| Output reuse: tan | 8 × 3, float64 | 565.1 | 264.7 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 721.5 | 337.5 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,675.5 | 1,247.5 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 517.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,789.5 | 3,162.5 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 385.4 | 179.5 | 2.15× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.0 | 176.9 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.4 | 316.5 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,792.0 | 3,159.0 | 2.15× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,362.5 | 632.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,202.0 | 557.0 | 2.16× faster |
| integer mod | 3 elements, int64 | 385.3 | 178.5 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.5 | 531.0 | 2.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 755.8 | 349.8 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,876.0 | 2,256.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,787.0 | 2,213.0 | 2.16× faster |
| signbit | 3 elements | 370.8 | 171.4 | 2.16× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,025.6 | 936.2 | 2.16× faster |
| integer remainder | 3 elements, int64 | 386.0 | 178.4 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,744.5 | 2,191.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,925.0 | 8,270.5 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,779.5 | 2,203.5 | 2.17× faster |
| radians | 3 elements | 348.7 | 160.6 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 784.0 | 361.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,680.0 | 772.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,870.5 | 2,238.0 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 503.0 | 2.18× faster |
| integer equal | 3 elements, int64 | 366.8 | 167.7 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.5 | 500.0 | 2.19× faster |
| tan | 3 elements | 358.6 | 163.6 | 2.19× faster |
| integer greater | 3 elements, int64 | 367.8 | 167.6 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 647.5 | 295.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,395.5 | 7,920.5 | 2.20× faster |
| squared distance | 1,024 elements | 1,545.8 | 703.4 | 2.20× faster |
| Output reuse: isinf | 8 × 3, float64 | 402.0 | 182.8 | 2.20× faster |
| integer less | 3 elements, int64 | 367.5 | 167.0 | 2.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.0 | 2,082.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.5 | 550.5 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,363.0 | 1,976.5 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 396.7 | 179.7 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 399.2 | 180.7 | 2.21× faster |
| isfinite | 3 elements | 378.7 | 171.4 | 2.21× faster |
| right shift | 3 elements | 370.8 | 167.8 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,184.5 | 1,441.0 | 2.21× faster |
| bitwise and | 3 elements | 364.4 | 164.8 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,514.5 | 7,917.0 | 2.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.5 | 498.5 | 2.21× faster |
| isinf | 3 elements | 380.7 | 171.9 | 2.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,549.7 | 5,663.4 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 387.6 | 174.8 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.0 | 554.0 | 2.22× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,944.5 | 11,241.5 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.0 | 556.0 | 2.22× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 816.8 | 367.8 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 788.0 | 354.5 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 687.7 | 309.3 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,202.5 | 540.5 | 2.22× faster |
| integer less equal | 3 elements, int64 | 367.0 | 164.9 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.0 | 555.5 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 557.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 844.0 | 379.0 | 2.23× faster |
| bitwise or | 3 elements | 367.5 | 165.0 | 2.23× faster |
| integer not equal | 3 elements, int64 | 366.7 | 164.6 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,958.5 | 2,225.5 | 2.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 683.7 | 306.8 | 2.23× faster |
| isnan | 3 elements | 379.3 | 170.2 | 2.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,189.1 | 1,430.8 | 2.23× faster |
| integer pow | 3 elements, int64 | 365.9 | 164.1 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 368.8 | 165.4 | 2.23× faster |
| integer power | 3 elements, int64 | 365.7 | 163.9 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,188.5 | 532.5 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,847.5 | 11,122.5 | 2.23× faster |
| unique: return counts | 512 elements | 12,305.0 | 5,505.2 | 2.24× faster |
| bitwise xor | 3 elements | 367.9 | 164.4 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 649.5 | 290.0 | 2.24× faster |
| arccos | 3 elements | 337.3 | 150.6 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,782.0 | 1,242.0 | 2.24× faster |
| sqrt out | 8 elements | 375.9 | 167.7 | 2.24× faster |
| not equal | 3 elements | 377.6 | 168.4 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,758.5 | 784.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,346.5 | 1,491.5 | 2.24× faster |
| ceil | 3 elements | 339.3 | 151.2 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 802.5 | 357.5 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,388.0 | 618.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,964.0 | 3,100.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,695.0 | 1,644.5 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 771.5 | 343.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.0 | 564.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 818.0 | 363.5 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,733.5 | 1,658.5 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 663.0 | 294.5 | 2.25× faster |
| sinh | 1,024 elements | 13,902.7 | 6,175.2 | 2.25× faster |
| greater equal | 3 elements | 378.2 | 167.6 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.0 | 545.5 | 2.26× faster |
| array split | 3 elements | 4,852.9 | 2,149.5 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,602.0 | 8,237.5 | 2.26× faster |
| less equal | 3 elements | 378.2 | 167.4 | 2.26× faster |
| Array method: copy | 1,024 elements | 435.7 | 192.6 | 2.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,863.0 | 7,885.0 | 2.27× faster |
| greater | 3 elements | 379.9 | 167.6 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,833.0 | 1,249.0 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,115.6 | 1,812.6 | 2.27× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,301.5 | 11,134.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,387.5 | 1,930.0 | 2.27× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,430.0 | 629.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 796.5 | 350.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,436.5 | 631.0 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,277.5 | 561.0 | 2.28× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,918.4 | 1,719.7 | 2.28× faster |
| sin | 3 elements | 360.6 | 158.1 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,992.5 | 2,185.0 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 396.1 | 173.3 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,737.0 | 2,067.0 | 2.29× faster |
| Array method: flatten | 1,024 elements | 432.1 | 188.4 | 2.29× faster |
| Array method: astype | 3 elements | 334.4 | 145.8 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,998.0 | 2,177.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,945.5 | 1,718.0 | 2.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,189.0 | 7,474.5 | 2.30× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 659.0 | 286.5 | 2.30× faster |
| Output reuse: positive | 8 × 3, float64 | 394.5 | 171.4 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.5 | 587.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,984.5 | 11,285.5 | 2.30× faster |
| cos | 3 elements | 380.6 | 165.3 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,013.5 | 2,177.0 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.5 | 575.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 872.0 | 378.5 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.5 | 557.5 | 2.31× faster |
| Output reuse: round | 8 × 3, float64 | 954.1 | 413.4 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,723.0 | 10,705.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,425.0 | 616.5 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 544.0 | 2.31× faster |
| maximum | 3 elements | 381.5 | 164.9 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.5 | 536.5 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,754.5 | 1,189.5 | 2.32× faster |
| copy | 1,024 elements | 671.9 | 290.1 | 2.32× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 666.0 | 287.5 | 2.32× faster |
| minimum | 3 elements | 382.4 | 165.0 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,786.5 | 1,202.0 | 2.32× faster |
| linspace: dtype=int64 | 512 samples | 7,135.7 | 3,076.9 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 565.0 | 2.32× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 795.0 | 342.0 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.0 | 557.5 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.0 | 607.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,208.5 | 518.5 | 2.33× faster |
| divmod | 3 elements | 957.7 | 410.7 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,033.5 | 2,157.5 | 2.33× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,011.9 | 1,288.7 | 2.34× faster |
| Output reuse: vecdot | 8 × 3, float64 | 888.4 | 380.1 | 2.34× faster |
| floor | 3 elements | 359.2 | 153.6 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.5 | 320.5 | 2.34× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,341.0 | 572.5 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 590.0 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,344.0 | 1,853.0 | 2.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,660.5 | 1,559.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,970.0 | 7,652.0 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,318.0 | 561.0 | 2.35× faster |
| logical and | 3 elements | 374.2 | 159.2 | 2.35× faster |
| left shift | 3 elements | 388.6 | 165.3 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,413.0 | 10,810.0 | 2.35× faster |
| hypot | 3 elements | 395.0 | 167.9 | 2.35× faster |
| result type | 3 elements | 183.4 | 77.9 | 2.35× faster |
| invert | 1,024 elements | 707.1 | 299.9 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 718.0 | 304.5 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,842.0 | 1,205.0 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.5 | 564.0 | 2.36× faster |
| result type | 1,024 elements | 183.6 | 77.6 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,841.0 | 1,200.5 | 2.37× faster |
| integer multiply | 3 elements, int64 | 364.0 | 153.8 | 2.37× faster |
| arctan2 | 3 elements | 453.0 | 191.1 | 2.37× faster |
| integer add | 3 elements, int64 | 364.1 | 153.5 | 2.37× faster |
| equal | 3 elements | 396.5 | 167.1 | 2.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,686.5 | 7,451.5 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 668.5 | 281.0 | 2.38× faster |
| nonzero | 3 elements | 505.4 | 212.3 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,056.5 | 3,379.5 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 386.0 | 161.9 | 2.38× faster |
| Output reuse: fabs | 8 × 3, float64 | 407.7 | 170.9 | 2.39× faster |
| split | 3 elements | 5,352.1 | 2,238.7 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,368.0 | 572.0 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,120.9 | 886.1 | 2.39× faster |
| integer subtract | 3 elements, int64 | 362.6 | 151.3 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,671.5 | 1,530.5 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,340.0 | 558.5 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,413.0 | 588.5 | 2.40× faster |
| transpose | 1 × 3 | 360.2 | 149.9 | 2.40× faster |
| isscalar | 1,024 elements | 682.8 | 284.1 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 779.0 | 324.0 | 2.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,208.0 | 917.5 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,354.5 | 562.5 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 727.5 | 302.0 | 2.41× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,679.0 | 8,993.5 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,782.5 | 1,569.0 | 2.41× faster |
| transpose | 16 × 64 | 364.5 | 151.0 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.0 | 546.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 859.5 | 355.0 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,378.0 | 569.0 | 2.42× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,073.5 | 8,687.4 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,995.5 | 3,294.5 | 2.43× faster |
| less | 3 elements | 411.4 | 169.4 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,346.0 | 553.5 | 2.43× faster |
| copysign | 1,024 elements | 1,279.0 | 525.8 | 2.43× faster |
| integer pow | 1,024 elements, int64 | 2,406.6 | 988.9 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,930.5 | 1,204.0 | 2.43× faster |
| Output reuse: negative | 8 × 3, float64 | 421.6 | 173.2 | 2.43× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,943.0 | 9,009.0 | 2.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,429.9 | 997.4 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,369.5 | 562.0 | 2.44× faster |
| unravel index | 3 elements | 758.6 | 311.3 | 2.44× faster |
| integer power | 1,024 elements, int64 | 2,410.1 | 988.8 | 2.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,815.2 | 743.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,376.0 | 9,567.5 | 2.44× faster |
| isscalar | 3 elements | 684.3 | 279.4 | 2.45× faster |
| random.rand | 3 elements | 491.8 | 200.8 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.5 | 534.0 | 2.45× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.0 | 567.0 | 2.45× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.0 | 547.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,127.0 | 1,274.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,102.5 | 1,260.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,276.5 | 518.0 | 2.46× faster |
| 3D vector component-wise division | pre-existing rows | 404.7 | 164.1 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,266.5 | 513.5 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 386.2 | 156.5 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,391.0 | 2,183.0 | 2.47× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.5 | 581.5 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,347.5 | 544.5 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,427.5 | 2,188.0 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 376.0 | 151.5 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,372.5 | 553.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,067.5 | 1,235.0 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.0 | 530.5 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,718.5 | 9,141.5 | 2.49× faster |
| integer operator.power | 1,024 elements, int64 | 2,468.1 | 992.9 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,974.5 | 9,234.5 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.0 | 1,837.0 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 426.4 | 171.3 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,343.5 | 1,343.0 | 2.49× faster |
| in-place mod | 3 elements | 924.0 | 371.0 | 2.49× faster |
| sign | 3 elements | 342.5 | 137.3 | 2.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,060.0 | 1,225.5 | 2.50× faster |
| where | 1,024 elements | 1,712.6 | 685.5 | 2.50× faster |
| interp.unordered | 3 elements | 785.5 | 314.3 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,569.0 | 1,827.0 | 2.50× faster |
| operator.floordiv | 3 elements | 431.5 | 172.5 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 718.5 | 287.0 | 2.50× faster |
| linspace: dtype=float64 | 512 samples | 5,741.4 | 2,292.3 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,745.5 | 1,894.0 | 2.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,409.5 | 562.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 915.5 | 365.0 | 2.51× faster |
| integer positive | 3 elements, int64 | 329.1 | 131.2 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,625.0 | 7,409.5 | 2.51× faster |
| positive | 3 elements | 335.3 | 133.3 | 2.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,464.5 | 582.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 842.4 | 334.7 | 2.52× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,174.0 | 11,580.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,043.5 | 5,172.5 | 2.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,792.0 | 2,692.0 | 2.52× faster |
| logical not | 3 elements | 336.4 | 133.3 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,354.5 | 536.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,331.0 | 527.0 | 2.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,829.5 | 7,451.0 | 2.53× faster |
| reshape | 1,024 elements | 629.3 | 248.7 | 2.53× faster |
| bitwise not | 3 elements | 334.0 | 131.8 | 2.53× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 929.0 | 366.5 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,336.0 | 1,710.5 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,618.0 | 1,819.5 | 2.54× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,335.7 | 525.4 | 2.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,812.0 | 2,676.0 | 2.55× faster |
| bitwise invert | 3 elements | 334.1 | 131.2 | 2.55× faster |
| shape | 3 elements | 214.8 | 84.3 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,426.5 | 559.5 | 2.55× faster |
| shape | 1,024 elements | 214.6 | 84.0 | 2.55× faster |
| operator.xor | 3 elements | 399.7 | 156.2 | 2.56× faster |
| interp | 3 elements | 781.5 | 305.1 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,391.5 | 542.5 | 2.56× faster |
| diff | 1,024 elements | 2,288.8 | 889.7 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,322.0 | 1,291.0 | 2.57× faster |
| invert | 3 elements | 337.7 | 131.2 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,807.5 | 701.5 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 591.7 | 229.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,248.0 | 1,259.5 | 2.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,259.0 | 10,561.0 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,360.5 | 1,688.0 | 2.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 716.1 | 276.9 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,325.0 | 1,284.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 332.3 | 128.3 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,393.5 | 537.0 | 2.59× faster |
| integer operator.bitwise and | 3 elements, int64 | 403.0 | 155.3 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,367.0 | 526.0 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,371.5 | 1,296.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,678.5 | 9,489.0 | 2.60× faster |
| integer maximum | 3 elements, int64 | 372.7 | 143.3 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,386.0 | 1,301.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,681.0 | 2,182.5 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,476.0 | 567.0 | 2.60× faster |
| integer minimum | 3 elements, int64 | 372.8 | 143.1 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,436.0 | 550.5 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,091.5 | 418.0 | 2.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,323.1 | 10,078.8 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,402.0 | 536.0 | 2.62× faster |
| vstack | 1,024 elements | 2,401.5 | 917.7 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,567.0 | 2,121.0 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.5 | 532.5 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 475.4 | 180.8 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,607.0 | 2,128.5 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,686.0 | 1,398.5 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,641.5 | 2,139.5 | 2.64× faster |
| integer abs | 3 elements, int64 | 337.6 | 128.0 | 2.64× faster |
| repeat | 1,024 elements | 2,873.0 | 1,088.5 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 11,117.6 | 4,208.1 | 2.64× faster |
| arcsinh | 1,024 elements | 17,040.1 | 6,445.9 | 2.64× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 706.0 | 267.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,327.0 | 501.5 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,677.0 | 1,387.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,280.0 | 1,233.5 | 2.66× faster |
| integer operator.bitwise or | 3 elements, int64 | 414.7 | 155.7 | 2.66× faster |
| round.decimals | 3 elements | 2,244.2 | 841.9 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,723.0 | 1,394.5 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,429.0 | 535.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 756.5 | 283.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,330.0 | 497.5 | 2.67× faster |
| column stack | 3 elements | 1,583.0 | 592.1 | 2.67× faster |
| matmul | 1,024 elements | 896.3 | 335.2 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,315.0 | 491.5 | 2.68× faster |
| frombuffer.offset | 3 elements | 482.2 | 180.1 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.8 | 149.2 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.5 | 1,403.5 | 2.68× faster |
| integer operator.greater equal | 3 elements, int64 | 432.7 | 161.2 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,745.5 | 2,139.5 | 2.69× faster |
| operator.right shift | 3 elements | 421.5 | 156.7 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.5 | 1,241.5 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,745.5 | 1,388.0 | 2.70× faster |
| integer operator.multiply | 3 elements, int64 | 394.9 | 146.3 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 432.0 | 160.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,690.0 | 2,105.5 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 392.2 | 145.1 | 2.70× faster |
| integer operator.add | 3 elements, int64 | 395.5 | 146.3 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,772.5 | 1,394.5 | 2.71× faster |
| integer operator.greater | 3 elements, int64 | 428.6 | 158.4 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,908.4 | 1,814.0 | 2.71× faster |
| integer operator.less | 3 elements, int64 | 433.3 | 160.0 | 2.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,529.5 | 933.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,371.5 | 505.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,851.5 | 1,418.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,431.5 | 1,262.5 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 433.3 | 159.4 | 2.72× faster |
| around.decimals | 3 elements | 2,288.2 | 841.3 | 2.72× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,628.5 | 7,206.0 | 2.72× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,435.0 | 525.9 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,327.5 | 486.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,760.0 | 1,375.5 | 2.73× faster |
| integer negative | 3 elements, int64 | 354.0 | 129.5 | 2.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,447.0 | 527.8 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 436.2 | 158.9 | 2.75× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,443.5 | 5,624.5 | 2.75× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,916.5 | 7,248.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.0 | 522.0 | 2.75× faster |
| sqrt | 3 elements | 327.6 | 119.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,408.5 | 511.0 | 2.76× faster |
| count nonzero | 3 elements | 275.3 | 99.7 | 2.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,269.5 | 459.0 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,346.5 | 1,571.5 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,414.0 | 1,593.5 | 2.77× faster |
| sort | 3 elements, non-monotonic | 789.0 | 284.8 | 2.77× faster |
| operator.left shift | 3 elements | 432.6 | 156.1 | 2.77× faster |
| operator.matmul | 1,024 elements | 838.3 | 302.1 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,465.0 | 1,607.0 | 2.78× faster |
| negative | 3 elements | 344.3 | 123.6 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 349.0 | 125.1 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,173.5 | 2,212.0 | 2.79× faster |
| Arguments: index range | 512 × 3, float64 | 26,733.5 | 9,567.4 | 2.79× faster |
| sin | 1,024 elements | 6,884.9 | 2,458.2 | 2.80× faster |
| fliplr | 1,024 elements | 349.6 | 124.5 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,921.5 | 5,310.5 | 2.81× faster |
| fliplr | 3 elements | 348.4 | 123.9 | 2.81× faster |
| integer true divide | 3 elements, int64 | 839.8 | 298.5 | 2.81× faster |
| in-place bitwise and | 1,024 elements | 1,176.5 | 418.0 | 2.81× faster |
| integer divide | 3 elements, int64 | 841.0 | 298.4 | 2.82× faster |
| diag | 3 elements | 989.6 | 350.8 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,414.5 | 2,272.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,362.0 | 1,541.5 | 2.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,707.5 | 2,722.0 | 2.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,537.9 | 542.1 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,981.0 | 1,403.0 | 2.84× faster |
| reshape | 3 elements | 658.6 | 232.1 | 2.84× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,512.0 | 531.4 | 2.85× faster |
| vstack | 3 elements | 1,765.7 | 619.6 | 2.85× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,517.9 | 532.6 | 2.85× faster |
| in-place floor divide | 3 elements | 961.0 | 337.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,330.5 | 466.5 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 343.7 | 120.4 | 2.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,225.2 | 778.7 | 2.86× faster |
| dot | 1,024 elements | 670.0 | 234.4 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 343.3 | 119.9 | 2.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,180.0 | 7,392.0 | 2.87× faster |
| 2D vector unary plus | pre-existing rows | 358.0 | 124.9 | 2.87× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,595.0 | 5,429.5 | 2.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,860.5 | 5,172.0 | 2.87× faster |
| 3D vector unary plus | pre-existing rows | 355.0 | 123.4 | 2.88× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,483.3 | 9,203.9 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,695.5 | 1,284.0 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,204.5 | 418.5 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,768.5 | 2,698.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,521.5 | 1,567.5 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,330.0 | 461.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,048.6 | 363.0 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,917.5 | 2,721.5 | 2.91× faster |
| inner | 1,024 elements | 847.9 | 291.1 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,382.0 | 1,504.0 | 2.91× faster |
| linspace: dtype=bool | 512 samples | 6,464.2 | 2,216.4 | 2.92× faster |
| integer operator.invert | 3 elements, int64 | 354.0 | 121.3 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,814.6 | 621.3 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,374.5 | 470.0 | 2.92× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,959.3 | 4,427.0 | 2.93× faster |
| Array protocol: iter | 1,024 int64 elements | 29,010.2 | 9,909.8 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,389.5 | 474.5 | 2.93× faster |
| stack | 1,024 elements | 2,591.3 | 884.1 | 2.93× faster |
| flatnonzero | 3 elements | 886.3 | 302.3 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,937.5 | 4,405.5 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,498.5 | 1,191.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,395.0 | 474.5 | 2.94× faster |
| broadcast arrays | 3 elements | 1,062.7 | 361.3 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,424.0 | 1,504.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,824.5 | 1,640.0 | 2.94× faster |
| abs | 3 elements | 361.9 | 122.8 | 2.95× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,459.5 | 3,207.5 | 2.95× faster |
| absolute | 3 elements | 362.6 | 122.9 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,867.5 | 1,303.0 | 2.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,016.9 | 1,016.2 | 2.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,761.0 | 1,266.5 | 2.97× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 596.5 | 200.8 | 2.97× faster |
| broadcast arrays | 1,024 elements | 1,074.3 | 360.9 | 2.98× faster |
| integer positive | 1,024 elements, int64 | 577.2 | 193.9 | 2.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,873.0 | 1,301.0 | 2.98× faster |
| array equiv | 3 elements | 1,537.6 | 516.4 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,928.0 | 1,651.5 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,206.3 | 738.1 | 2.99× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,198.6 | 734.8 | 2.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,870.0 | 1,293.0 | 2.99× faster |
| Output reuse: stack | 8 × 3, float64 | 2,257.1 | 752.0 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,942.3 | 645.2 | 3.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,827.0 | 1,271.0 | 3.01× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,892.0 | 1,292.0 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,355.5 | 449.5 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,422.5 | 471.0 | 3.02× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,474.0 | 1,481.0 | 3.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,808.0 | 7,194.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,612.0 | 1,521.0 | 3.03× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,137.0 | 374.5 | 3.04× faster |
| integer operator.negative | 3 elements, int64 | 378.3 | 124.6 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,398.5 | 460.5 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,448.7 | 806.1 | 3.04× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,521.2 | 1,815.3 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,415.0 | 465.0 | 3.04× faster |
| integer operator.absolute | 3 elements, int64 | 370.5 | 121.5 | 3.05× faster |
| bool | scalar 1,024 | 255.4 | 83.7 | 3.05× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,808.1 | 591.6 | 3.06× faster |
| bool | scalar 3 | 255.4 | 83.4 | 3.06× faster |
| isposinf | 1,024 elements | 2,215.6 | 723.0 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,366.5 | 445.0 | 3.07× faster |
| squared length | 1,024 elements | 714.4 | 232.6 | 3.07× faster |
| linspace: retstep=True | 512 samples | 5,244.3 | 1,702.1 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,353.5 | 439.0 | 3.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,170.5 | 1,350.5 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,793.5 | 1,224.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,357.0 | 437.5 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,112.5 | 1,325.0 | 3.10× faster |
| arccos | 1,024 elements | 6,406.7 | 2,053.9 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,908.5 | 611.2 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,023.0 | 1,288.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,231.5 | 1,353.5 | 3.13× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,411.0 | 451.0 | 3.13× faster |
| integer operator.true divide | 3 elements, int64 | 886.9 | 283.0 | 3.13× faster |
| in-place bitwise or | 1,024 elements | 1,120.0 | 357.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,391.5 | 443.5 | 3.14× faster |
| 3D vector negation | pre-existing rows | 366.3 | 116.3 | 3.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,094.5 | 1,300.0 | 3.15× faster |
| all | 1,024 elements | 2,023.1 | 641.0 | 3.16× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,117.8 | 2,252.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,434.5 | 3,929.5 | 3.16× faster |
| eye | 2 × 2 | 1,042.5 | 329.2 | 3.17× faster |
| 2D vector negation | pre-existing rows | 366.1 | 115.5 | 3.17× faster |
| Array method: prod | 3 elements | 684.2 | 215.7 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,478.5 | 1,411.5 | 3.17× faster |
| diff | 3 elements | 1,660.6 | 522.7 | 3.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,951.6 | 927.6 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,382.0 | 1,376.0 | 3.18× faster |
| array equal | 3 elements | 1,281.6 | 402.2 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,109.0 | 347.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,729.5 | 3,675.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,369.5 | 3,872.5 | 3.19× faster |
| diag | 32 elements | 1,427.0 | 446.6 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,563.5 | 3,616.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,420.0 | 442.0 | 3.21× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.8 | 115.9 | 3.22× faster |
| Arguments: searchsorted right | 512 elements | 981.2 | 304.5 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.5 | 1,425.5 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,517.5 | 3,562.5 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,638.5 | 3,898.0 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,983.1 | 919.2 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,540.0 | 1,398.0 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.0 | 1,403.5 | 3.26× faster |
| cumsum | 1,024 elements | 3,815.7 | 1,170.1 | 3.26× faster |
| Array method: min | 3 elements | 544.7 | 167.0 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 685.4 | 209.8 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.5 | 1,404.5 | 3.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 688.8 | 210.4 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,609.5 | 1,407.0 | 3.28× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,327.5 | 405.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,610.5 | 3,846.0 | 3.28× faster |
| tan | 1,024 elements | 8,172.1 | 2,486.6 | 3.29× faster |
| radians | 1,024 elements | 1,768.1 | 536.8 | 3.29× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,334.5 | 405.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,315.0 | 398.5 | 3.30× faster |
| in-place power | 3 elements | 467.0 | 141.5 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,389.0 | 1,329.5 | 3.30× faster |
| Array method: max | 3 elements | 543.4 | 164.5 | 3.30× faster |
| moveaxis | 1 × 3 | 2,091.5 | 633.0 | 3.30× faster |
| deg2rad | 1,024 elements | 1,770.9 | 535.9 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,372.5 | 415.0 | 3.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,530.2 | 1,066.3 | 3.31× faster |
| Array method: any | 3 elements | 1,102.7 | 333.0 | 3.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,935.3 | 584.0 | 3.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 687.9 | 207.4 | 3.32× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,179.5 | 355.5 | 3.32× faster |
| Array protocol: contains | 1,024 int64 elements | 1,818.7 | 548.1 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,855.5 | 3,572.5 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,773.0 | 3,544.5 | 3.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,609.5 | 1,385.5 | 3.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,968.9 | 591.3 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,364.0 | 1,310.5 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,922.0 | 3,274.0 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,958.5 | 3,284.0 | 3.34× faster |
| distance | 1,024 elements | 2,516.9 | 753.9 | 3.34× faster |
| full | 1,024 elements | 996.5 | 298.3 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,501.5 | 1,345.0 | 3.35× faster |
| trace | 32 × 32 | 1,035.8 | 308.8 | 3.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,176.0 | 1,841.0 | 3.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,409.8 | 717.4 | 3.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 883.7 | 263.0 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,158.0 | 344.5 | 3.36× faster |
| Array method: sum | 1,024 elements | 766.2 | 227.9 | 3.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,127.0 | 1,820.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,464.5 | 1,326.0 | 3.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 694.0 | 206.1 | 3.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,540.5 | 1,346.5 | 3.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,637.2 | 1,078.2 | 3.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 665.7 | 197.3 | 3.37× faster |
| moveaxis | 16 × 64 | 2,137.6 | 633.1 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,759.0 | 3,482.0 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,244.5 | 3,918.5 | 3.38× faster |
| full like | 1,024 elements | 1,160.7 | 341.8 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,098.5 | 3,266.5 | 3.40× faster |
| nanmin | 1,024 elements, finite/NaN | 2,781.6 | 817.8 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,110.0 | 3,261.5 | 3.41× faster |
| Output reuse: equal | 8 × 3, float64 | 657.3 | 192.6 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,065.5 | 3,533.5 | 3.41× faster |
| Arguments: index range | 8 × 3, float64 | 2,177.6 | 636.9 | 3.42× faster |
| Output reuse: positive | 512 × 3, float64 | 1,032.1 | 301.5 | 3.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,196.5 | 1,224.0 | 3.43× faster |
| nanmax | 1,024 elements, finite/NaN | 2,786.7 | 812.3 | 3.43× faster |
| eye | 32 × 32 | 1,459.9 | 425.4 | 3.43× faster |
| integer operator.positive | 1,024 elements, int64 | 649.6 | 189.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,396.0 | 3,315.0 | 3.44× faster |
| rollaxis | 1 × 3 | 609.8 | 177.3 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 897.0 | 260.8 | 3.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,127.3 | 908.4 | 3.44× faster |
| take | 3 elements | 854.2 | 247.7 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,204.0 | 3,529.0 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,428.0 | 412.5 | 3.46× faster |
| outer | 1,024 elements | 12,158.2 | 3,511.6 | 3.46× faster |
| ravel multi index | 3 elements | 919.5 | 265.4 | 3.46× faster |
| rollaxis | 16 × 64 | 612.3 | 176.7 | 3.47× faster |
| in-place bitwise xor | 1,024 elements | 1,161.5 | 335.0 | 3.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,492.5 | 1,294.0 | 3.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,096.5 | 603.5 | 3.47× faster |
| where(condition): 2d | 512 × 2 | 5,504.2 | 1,577.6 | 3.49× faster |
| Output reuse: less | 8 × 3, float64 | 670.1 | 192.0 | 3.49× faster |
| Output reuse: greater | 8 × 3, float64 | 671.3 | 192.2 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,437.0 | 1,270.0 | 3.49× faster |
| Output reuse: copysign | 8 × 3, float64 | 665.1 | 190.1 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,757.5 | 1,073.5 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,011.0 | 1,430.5 | 3.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,681.0 | 1,620.5 | 3.51× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.7 | 191.2 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,444.0 | 3,830.0 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,548.0 | 1,295.5 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,947.0 | 1,409.0 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,169.0 | 332.5 | 3.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,151.7 | 1,746.8 | 3.52× faster |
| Output reuse: greater equal | 8 × 3, float64 | 671.3 | 190.5 | 3.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,902.7 | 539.8 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,358.5 | 3,220.0 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,558.5 | 3,550.0 | 3.54× faster |
| ix  | 1,024 elements | 1,903.8 | 537.8 | 3.54× faster |
| stack | 3 elements | 1,825.1 | 515.1 | 3.54× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,649.4 | 1,029.8 | 3.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,702.0 | 1,608.5 | 3.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,448.0 | 1,254.5 | 3.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,119.0 | 597.5 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,641.0 | 3,841.0 | 3.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,162.0 | 608.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,333.0 | 3,747.5 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,860.5 | 1,084.5 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,028.0 | 5,904.0 | 3.56× faster |
| cross | 1,024 × 3 | 22,869.5 | 6,406.4 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,884.0 | 1,084.5 | 3.58× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,287.6 | 917.8 | 3.58× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,421.8 | 675.8 | 3.58× faster |
| hstack | 1,024 elements | 1,995.0 | 556.6 | 3.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,847.5 | 1,071.0 | 3.59× faster |
| trace | 1 × 3 | 1,052.1 | 292.8 | 3.59× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,547.0 | 429.0 | 3.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,636.0 | 1,007.8 | 3.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,093.0 | 580.0 | 3.61× faster |
| linspace: endpoint=False | 512 samples | 4,562.6 | 1,260.1 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,782.5 | 3,519.0 | 3.63× faster |
| degrees | 1,024 elements | 1,761.0 | 484.4 | 3.64× faster |
| rad2deg | 1,024 elements | 1,766.5 | 485.7 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.5 | 1,214.5 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,407.5 | 1,207.5 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,780.5 | 2,950.5 | 3.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,184.5 | 597.0 | 3.66× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,650.8 | 450.7 | 3.66× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,270.0 | 619.5 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 833.9 | 227.4 | 3.67× faster |
| ix  | 3 elements | 1,905.0 | 519.3 | 3.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,234.5 | 608.5 | 3.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,335.0 | 634.0 | 3.68× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,572.0 | 5,849.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,921.5 | 2,944.5 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,949.0 | 3,491.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,272.0 | 612.0 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,632.7 | 439.1 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,841.0 | 3,452.5 | 3.72× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,114.5 | 568.0 | 3.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 592.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 852.3 | 228.4 | 3.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,027.5 | 1,345.5 | 3.74× faster |
| Output reuse: sum | 512 × 3, float64 | 8,979.9 | 2,402.5 | 3.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,308.5 | 617.5 | 3.74× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 841.0 | 224.9 | 3.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,508.0 | 1,472.5 | 3.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,667.5 | 1,511.5 | 3.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,862.5 | 1,296.0 | 3.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,373.5 | 1,431.5 | 3.75× faster |
| fabs | 1,024 elements | 1,758.8 | 468.4 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 855.3 | 227.7 | 3.76× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,285.0 | 607.5 | 3.76× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,602.7 | 2,551.2 | 3.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,287.0 | 607.5 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 853.3 | 226.1 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,665.0 | 1,497.5 | 3.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,746.0 | 1,517.0 | 3.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,386.0 | 1,421.5 | 3.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,246.0 | 592.5 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,201.5 | 580.5 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 851.7 | 224.4 | 3.80× faster |
| argwhere | 1,024 elements | 5,195.6 | 1,366.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 851.4 | 223.2 | 3.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,180.5 | 570.5 | 3.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,115.0 | 553.0 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,725.5 | 1,495.0 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,551.5 | 665.5 | 3.83× faster |
| Array protocol: iter | 3 int64 elements | 573.1 | 149.4 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,288.0 | 335.5 | 3.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,386.0 | 621.0 | 3.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,079.5 | 7,043.9 | 3.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,144.5 | 557.5 | 3.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,783.5 | 7,217.0 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,315.0 | 341.5 | 3.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,339.5 | 607.5 | 3.85× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,212.8 | 574.5 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 881.4 | 228.7 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 859.6 | 222.6 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,225.5 | 576.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,332.0 | 603.5 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 844.9 | 218.6 | 3.87× faster |
| expand dims | 1,024 elements | 1,256.4 | 325.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,654.5 | 1,720.0 | 3.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,223.5 | 573.5 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,398.5 | 618.5 | 3.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,218.5 | 572.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,269.0 | 585.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,335.0 | 602.0 | 3.88× faster |
| expand dims | 3 elements | 1,262.3 | 325.4 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,262.0 | 583.0 | 3.88× faster |
| cos | 1,024 elements | 7,668.5 | 1,975.8 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,186.5 | 1,335.0 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 870.4 | 224.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,354.5 | 605.0 | 3.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,461.0 | 1,402.5 | 3.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,168.5 | 556.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,166.5 | 554.5 | 3.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,454.0 | 628.0 | 3.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,348.0 | 600.0 | 3.91× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,492.5 | 636.5 | 3.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,314.0 | 589.5 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,124.5 | 541.0 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,196.0 | 559.0 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,376.5 | 604.5 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 956.3 | 242.8 | 3.94× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,199.5 | 558.0 | 3.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 901.2 | 228.6 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,209.5 | 1,320.5 | 3.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,448.5 | 620.5 | 3.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,350.5 | 595.5 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 891.4 | 225.7 | 3.95× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,222.0 | 562.5 | 3.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,469.0 | 625.0 | 3.95× faster |
| intp | scalar 3 | 321.3 | 81.2 | 3.96× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,356.5 | 595.0 | 3.96× faster |
| int64 | scalar 1,024 | 323.7 | 81.7 | 3.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,039.0 | 1,271.5 | 3.96× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,419.5 | 610.5 | 3.96× faster |
| identity | 2 × 2 | 1,411.1 | 355.8 | 3.97× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,364.5 | 1,352.5 | 3.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,278.0 | 574.0 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 904.5 | 227.7 | 3.97× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,283.0 | 574.5 | 3.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,283.5 | 573.5 | 3.98× faster |
| intp | scalar 1,024 | 324.2 | 81.4 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,338.0 | 587.0 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.1 | 220.2 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,480.5 | 621.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,357.5 | 590.5 | 3.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,112.5 | 528.5 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,460.5 | 615.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,229.0 | 557.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 898.5 | 224.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,484.5 | 620.5 | 4.00× faster |
| meshgrid | two 32-element vectors | 11,278.5 | 2,814.3 | 4.01× faster |
| int64 | scalar 3 | 323.5 | 80.7 | 4.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,233.0 | 557.0 | 4.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,297.0 | 7,047.0 | 4.02× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,384.5 | 591.5 | 4.03× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,474.5 | 613.0 | 4.04× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,197.5 | 542.0 | 4.05× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,269.0 | 559.5 | 4.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,403.0 | 590.5 | 4.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,372.5 | 582.5 | 4.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,387.0 | 585.5 | 4.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,491.0 | 608.5 | 4.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,184.0 | 533.5 | 4.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,188.5 | 534.0 | 4.10× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,224.0 | 1,272.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,360.0 | 1,305.0 | 4.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,953.4 | 719.0 | 4.11× faster |
| broadcast shapes | 1,024 elements | 1,125.2 | 273.9 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,166.9 | 283.9 | 4.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,437.5 | 592.5 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,283.0 | 554.5 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,157.0 | 280.9 | 4.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,399.5 | 582.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,220.0 | 1,266.0 | 4.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,391.0 | 579.5 | 4.13× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.5 | 581.5 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,509.0 | 607.5 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,090.5 | 505.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,121.5 | 1,237.5 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,066.0 | 499.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,260.5 | 545.0 | 4.15× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,159.8 | 279.6 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,093.0 | 504.5 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,294.5 | 553.0 | 4.15× faster |
| broadcast shapes | 3 elements | 1,137.2 | 274.0 | 4.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,290.0 | 551.5 | 4.15× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,192.6 | 3,176.7 | 4.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,407.5 | 579.0 | 4.16× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,407.5 | 577.5 | 4.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,428.5 | 582.5 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,112.0 | 506.0 | 4.17× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,673.5 | 1,358.5 | 4.18× faster |
| full like | 3 elements | 887.5 | 212.3 | 4.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,289.0 | 547.0 | 4.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,309.6 | 790.7 | 4.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,237.5 | 1,250.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,317.5 | 553.0 | 4.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,284.5 | 543.0 | 4.21× faster |
| identity | 32 × 32 | 1,925.2 | 456.3 | 4.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,266.0 | 537.0 | 4.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,389.8 | 803.2 | 4.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,287.5 | 541.5 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,301.0 | 544.0 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,586.5 | 1,083.5 | 4.23× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,195.0 | 518.5 | 4.23× faster |
| Output reuse: std | 512 × 3, float64 | 29,577.0 | 6,977.1 | 4.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,557.5 | 1,074.5 | 4.24× faster |
| broadcast to | 3 elements | 2,137.0 | 503.4 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,203.0 | 518.5 | 4.25× faster |
| Output reuse: var | 512 × 3, float64 | 28,632.3 | 6,733.5 | 4.25× faster |
| ones | 1,024 elements | 1,110.3 | 261.1 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,896.0 | 679.5 | 4.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,238.5 | 9,673.5 | 4.26× faster |
| Array method: any | 1,024 elements | 1,403.6 | 328.9 | 4.27× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,270.5 | 530.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,290.5 | 534.5 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,478.5 | 577.5 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,340.5 | 544.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,532.0 | 588.5 | 4.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,237.5 | 287.5 | 4.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,857.5 | 663.3 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,322.0 | 1,467.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,310.0 | 536.0 | 4.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,953.0 | 1,381.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,269.5 | 1,221.5 | 4.31× faster |
| positive | 1,024 elements | 841.8 | 195.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,228.0 | 1,210.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,991.0 | 1,155.5 | 4.32× faster |
| Arguments: var correction | 512 × 3, float64 | 28,332.0 | 6,555.3 | 4.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,893.4 | 669.2 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,679.5 | 1,080.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,442.5 | 563.5 | 4.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,350.0 | 541.0 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,470.0 | 568.0 | 4.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,792.5 | 9,379.0 | 4.35× faster |
| full | 3 elements | 726.0 | 166.9 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,378.5 | 546.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,326.0 | 1,222.5 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,224.5 | 510.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,419.5 | 555.0 | 4.36× faster |
| Arguments: std correction | 512 × 3, float64 | 29,506.6 | 6,762.8 | 4.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,802.1 | 412.5 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,498.0 | 571.5 | 4.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,091.0 | 249.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,143.0 | 1,175.5 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,464.0 | 562.0 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,509.2 | 1,712.7 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,247.0 | 284.0 | 4.39× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,122.0 | 255.5 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,329.0 | 529.5 | 4.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,333.5 | 530.5 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,243.5 | 510.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,327.0 | 528.5 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,528.0 | 574.0 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,229.5 | 506.0 | 4.41× faster |
| repeat | 3 elements | 860.9 | 195.0 | 4.41× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,834.2 | 415.2 | 4.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,022.6 | 6,567.6 | 4.42× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,856.7 | 6,753.1 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,306.0 | 521.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,338.0 | 527.5 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,367.5 | 534.0 | 4.43× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,850.7 | 416.8 | 4.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,023.9 | 6,760.3 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,246.5 | 505.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,123.0 | 1,151.5 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,239.5 | 502.5 | 4.46× faster |
| determinant | 32 × 32 | 9,591.8 | 2,151.8 | 4.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,514.5 | 1,012.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,780.5 | 1,072.0 | 4.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,890.5 | 648.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,378.0 | 533.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,296.5 | 514.5 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,352.5 | 527.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,320.0 | 1,191.5 | 4.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,000.5 | 6,488.9 | 4.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,384.5 | 533.5 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,121.5 | 250.5 | 4.48× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,250.5 | 502.5 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,189.0 | 1,158.3 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,341.5 | 522.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,433.5 | 543.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,282.5 | 509.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,370.0 | 528.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,215.0 | 493.0 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,117.0 | 248.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,249.0 | 1,167.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,124.5 | 250.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,372.5 | 527.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,455.5 | 545.0 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,383.9 | 750.2 | 4.51× faster |
| linalg.det | 32 × 32 | 9,552.5 | 2,117.4 | 4.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 890.5 | 197.0 | 4.52× faster |
| broadcast to | 1,024 elements | 2,115.9 | 467.9 | 4.52× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,244.3 | 1,159.0 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,176.5 | 259.5 | 4.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,541.5 | 1,221.0 | 4.54× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,431.0 | 535.5 | 4.54× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,415.0 | 531.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,341.5 | 515.0 | 4.55× faster |
| where | 3 elements | 839.6 | 184.6 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,228.5 | 270.0 | 4.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,898.0 | 1,075.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,509.5 | 550.5 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 241.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,714.5 | 1,031.5 | 4.57× faster |
| vecdot | 3 elements | 704.6 | 154.1 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,313.5 | 505.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,376.0 | 518.5 | 4.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,977.5 | 1,084.0 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,102.5 | 240.0 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,144.0 | 249.0 | 4.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,587.5 | 1,215.0 | 4.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,362.0 | 730.8 | 4.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,465.5 | 535.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,498.5 | 542.0 | 4.61× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,184.0 | 473.0 | 4.62× faster |
| ravel multi index | 1,024 elements | 5,844.3 | 1,264.4 | 4.62× faster |
| ones like | 1,024 elements | 1,374.4 | 297.3 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,508.0 | 542.0 | 4.63× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 908.0 | 196.0 | 4.63× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,966.3 | 2,150.6 | 4.63× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 934.4 | 201.2 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,299.5 | 494.5 | 4.65× faster |
| matmul | 3 elements | 785.5 | 168.2 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 692.4 | 148.2 | 4.67× faster |
| outer | 3 elements | 1,642.5 | 351.4 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,479.5 | 1,385.5 | 4.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,809.5 | 6,152.0 | 4.68× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,836.0 | 6,155.5 | 4.68× faster |
| Array protocol: repr | 1,024 int64 elements | 29,923.5 | 6,350.4 | 4.71× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,311.2 | 277.9 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,219.0 | 469.0 | 4.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,894.8 | 822.4 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as left operand | 703.6 | 148.3 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 934.0 | 196.5 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,155.5 | 242.0 | 4.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,216.3 | 1,929.3 | 4.78× faster |
| Output reuse: mean | 512 × 3, float64 | 11,460.8 | 2,388.7 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,519.0 | 525.0 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 713.2 | 148.6 | 4.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,741.9 | 570.4 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 696.6 | 144.2 | 4.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,622.3 | 1,988.7 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 726.1 | 150.0 | 4.84× faster |
| 2D vector addition | existing row, tuple as right operand | 700.6 | 144.5 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 722.8 | 148.4 | 4.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,620.4 | 537.1 | 4.88× faster |
| unique: return index | 512 elements | 14,579.9 | 2,987.7 | 4.88× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 962.0 | 197.0 | 4.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,693.8 | 550.3 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 692.8 | 141.5 | 4.90× faster |
| 3D vector addition | existing row, tuple as left operand | 734.4 | 149.8 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 888.0 | 181.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 738.1 | 149.8 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 713.7 | 144.1 | 4.95× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,659.8 | 537.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,739.0 | 955.0 | 4.96× faster |
| std | 1,024 elements | 10,616.6 | 2,123.7 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 741.5 | 146.7 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 760.7 | 150.3 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 740.7 | 145.8 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,651.5 | 914.0 | 5.09× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 727.3 | 142.1 | 5.12× faster |
| Array method: mean | 1,024 elements | 2,286.6 | 446.2 | 5.12× faster |
| Array method: sum | 3 elements | 537.6 | 104.9 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 748.6 | 145.8 | 5.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,726.2 | 1,695.6 | 5.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,906.5 | 4,838.5 | 5.15× faster |
| searchsorted | 3 elements | 868.0 | 168.5 | 5.15× faster |
| interp.unordered | 1,024 elements | 61,358.2 | 11,852.0 | 5.18× faster |
| zeros like: dtype=bool | 8 elements | 1,050.5 | 202.5 | 5.19× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,832.2 | 544.4 | 5.20× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,247.5 | 4,580.5 | 5.29× faster |
| meshgrid | two 3-element vectors | 10,106.3 | 1,890.3 | 5.35× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,414.8 | 1,008.3 | 5.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,412.3 | 448.9 | 5.37× faster |
| around | 3 elements | 951.5 | 176.2 | 5.40× faster |
| Arguments: interp period | 8 elements | 9,117.6 | 1,681.6 | 5.42× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,868.1 | 526.5 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 1,034.1 | 189.1 | 5.47× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 991.0 | 181.0 | 5.48× faster |
| Array method: all | 3 elements | 990.9 | 180.6 | 5.49× faster |
| nansum | 1,024 elements, finite/NaN | 7,356.5 | 1,335.7 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 1,131.9 | 205.4 | 5.51× faster |
| integer operator.matmul | 3 elements, int64 | 791.7 | 143.3 | 5.52× faster |
| in-place bitwise or | 3 elements | 886.5 | 160.0 | 5.54× faster |
| zeros like: dtype=float | 8 elements | 1,055.3 | 190.2 | 5.55× faster |
| array | 1,024 elements | 30,040.0 | 5,384.0 | 5.58× faster |
| in-place left shift | 3 elements | 910.5 | 163.0 | 5.59× faster |
| argsort | 3 elements, non-monotonic | 1,135.7 | 203.2 | 5.59× faster |
| in-place bitwise xor | 3 elements | 905.5 | 160.0 | 5.66× faster |
| in-place right shift | 3 elements | 907.0 | 160.0 | 5.67× faster |
| interp.periodic | 3 elements | 8,866.6 | 1,552.6 | 5.71× faster |
| in-place bitwise and | 3 elements | 908.0 | 158.0 | 5.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,203.9 | 383.2 | 5.75× faster |
| operator.matmul | 3 elements | 767.1 | 133.2 | 5.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,186.5 | 8,585.5 | 5.85× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,468.0 | 8,601.0 | 5.87× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,195.7 | 883.0 | 5.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,516.0 | 427.0 | 5.89× faster |
| zeros like: dtype=int | 512 elements | 1,311.7 | 222.5 | 5.90× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,254.9 | 3,918.4 | 5.93× faster |
| argmax | 3 elements | 908.9 | 152.8 | 5.95× faster |
| argmin | 3 elements | 916.7 | 152.7 | 6.00× faster |
| isclose | 1,024 elements | 16,962.8 | 2,810.0 | 6.04× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,703.6 | 11,349.4 | 6.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,897.3 | 11,170.4 | 6.08× faster |
| inner | 3 elements | 740.8 | 121.5 | 6.10× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,730.7 | 6,022.1 | 6.10× faster |
| zeros like: dtype=float | 512 elements | 1,342.6 | 220.1 | 6.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,553.3 | 1,402.1 | 6.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,672.5 | 601.5 | 6.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,591.3 | 423.8 | 6.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,739.0 | 611.5 | 6.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,508.0 | 409.0 | 6.13× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,810.9 | 2,079.8 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,607.5 | 584.0 | 6.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,376.0 | 384.0 | 6.19× faster |
| 2D vector cross product | pre-existing rows | 454.5 | 73.1 | 6.22× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,036.5 | 969.7 | 6.23× faster |
| Array method: mean | 3 elements | 1,924.8 | 305.3 | 6.30× faster |
| hstack | 3 elements | 1,209.6 | 191.6 | 6.31× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,674.9 | 264.6 | 6.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.5 | 362.0 | 6.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,766.1 | 277.7 | 6.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,255.0 | 354.0 | 6.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,358.5 | 369.5 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,238.0 | 347.5 | 6.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,320.5 | 360.0 | 6.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,669.1 | 257.0 | 6.49× faster |
| ptp | 3 elements | 2,027.1 | 311.4 | 6.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,186.4 | 639.7 | 6.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,197.5 | 333.5 | 6.59× faster |
| ones like | 3 elements | 1,084.1 | 164.3 | 6.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,451.1 | 9,412.0 | 6.64× faster |
| random.uniform | 3 elements | 1,688.1 | 253.3 | 6.66× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,279.7 | 640.4 | 6.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,287.5 | 1,677.0 | 6.73× faster |
| round | 3 elements | 883.6 | 131.1 | 6.74× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,799.6 | 265.8 | 6.77× faster |
| sum | 1,024 elements | 1,592.0 | 234.8 | 6.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,415.6 | 647.8 | 6.82× faster |
| zeros like | 1,024 elements | 1,255.0 | 184.0 | 6.82× faster |
| zeros like | 3 elements | 923.8 | 133.7 | 6.91× faster |
| Output reuse: all | 512 × 3, float64 | 8,556.0 | 1,237.2 | 6.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,854.6 | 267.9 | 6.92× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,284.1 | 616.8 | 6.95× faster |
| tile | 1,024 elements | 2,832.3 | 407.5 | 6.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,221.5 | 319.5 | 6.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,260.9 | 181.3 | 6.95× faster |
| linspace | 1,024 elements | 5,214.1 | 749.4 | 6.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,474.0 | 354.5 | 6.98× faster |
| cumsum | 3 elements | 1,289.5 | 183.1 | 7.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,425.5 | 201.9 | 7.06× faster |
| Output reuse: amin | 512 × 3, float64 | 18,857.8 | 2,667.3 | 7.07× faster |
| linspace: dtype=int64 | 8 samples | 5,760.4 | 813.7 | 7.08× faster |
| isneginf | 3 elements | 1,204.6 | 168.6 | 7.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,216.0 | 309.0 | 7.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,242.5 | 309.5 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,940.5 | 405.0 | 7.26× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,538.9 | 9,531.8 | 7.30× faster |
| indices | 2 × 2 | 2,283.6 | 309.9 | 7.37× faster |
| Output reuse: all | 8 × 3, float64 | 1,808.1 | 244.8 | 7.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,811.0 | 244.2 | 7.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,028.2 | 1,215.1 | 7.43× faster |
| ones | 3 elements | 794.2 | 106.0 | 7.49× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,747.0 | 3,955.5 | 7.52× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,605.5 | 213.4 | 7.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,201.0 | 289.0 | 7.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,577.6 | 596.4 | 7.68× faster |
| clip | 3 elements | 1,725.0 | 224.0 | 7.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,350.5 | 305.0 | 7.71× faster |
| Output reuse: amin | 8 × 3, float64 | 2,083.0 | 268.6 | 7.76× faster |
| dot | 3 elements | 543.8 | 69.9 | 7.78× faster |
| Output reuse: amax | 8 × 3, float64 | 2,093.3 | 268.7 | 7.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,890.4 | 2,552.8 | 7.79× faster |
| any | 3 elements | 1,690.5 | 216.7 | 7.80× faster |
| Output reuse: amax | 512 × 3, float64 | 18,894.6 | 2,417.8 | 7.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,843.0 | 235.2 | 7.84× faster |
| 2D vector dot product | pre-existing rows | 546.2 | 69.4 | 7.87× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,739.5 | 601.7 | 7.88× faster |
| mean | 1,024 elements | 2,535.8 | 319.9 | 7.93× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,788.2 | 603.4 | 7.94× faster |
| 3D vector dot product | pre-existing rows | 546.7 | 68.8 | 7.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,105.7 | 3,994.0 | 8.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,592.0 | 1,926.0 | 8.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,906.0 | 1,840.0 | 8.10× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,429.4 | 174.9 | 8.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,225.5 | 1,862.5 | 8.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,887.5 | 1,816.5 | 8.20× faster |
| Arguments: unique options | 512 elements | 31,941.0 | 3,893.7 | 8.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,229.0 | 1,855.5 | 8.21× faster |
| diagflat | 32 elements | 4,366.3 | 529.1 | 8.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,305.5 | 7,316.8 | 8.38× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,675.5 | 3,295.5 | 8.40× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,753.4 | 1,034.9 | 8.46× faster |
| unique: return index | 8 elements | 4,711.7 | 553.8 | 8.51× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,845.5 | 569.5 | 8.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,604.4 | 185.6 | 8.64× faster |
| diagflat | 3 elements | 3,779.0 | 433.4 | 8.72× faster |
| linalg.det | 3 × 3 | 2,310.9 | 264.8 | 8.73× faster |
| 3D vector squared length | pre-existing rows | 584.7 | 66.8 | 8.75× faster |
| prod | 3 elements | 1,342.9 | 153.2 | 8.77× faster |
| 2D vector squared length | pre-existing rows | 586.5 | 66.6 | 8.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,774.6 | 2,232.4 | 8.86× faster |
| squared length | 3 elements | 592.2 | 66.8 | 8.87× faster |
| determinant | 3 × 3 | 2,353.1 | 265.0 | 8.88× faster |
| linspace: dtype=float64 | 8 samples | 4,940.6 | 556.0 | 8.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,626.9 | 2,318.5 | 8.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,983.9 | 2,245.6 | 8.90× faster |
| cumprod | 3 elements | 1,213.1 | 135.7 | 8.94× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,871.9 | 6,844.8 | 9.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,802.7 | 6,800.7 | 9.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,349.5 | 1,674.0 | 9.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,719.6 | 6,917.5 | 9.21× faster |
| isposinf | 3 elements | 1,560.2 | 168.0 | 9.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,833.8 | 197.2 | 9.30× faster |
| linspace: dtype=bool | 8 samples | 5,198.7 | 558.4 | 9.31× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,071.9 | 6,861.5 | 9.34× faster |
| Output reuse: prod | 512 × 3, float64 | 8,627.5 | 898.5 | 9.60× faster |
| any | 1,024 elements | 2,078.8 | 216.3 | 9.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,683.5 | 172.4 | 9.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,766.2 | 178.4 | 9.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,930.7 | 194.5 | 9.93× faster |
| linspace: endpoint=False | 8 samples | 3,898.4 | 388.5 | 10.03× faster |
| linspace: retstep=True | 8 samples | 4,450.0 | 436.5 | 10.19× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,967.3 | 1,954.9 | 10.21× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,801.3 | 270.6 | 10.35× faster |
| allclose | 1,024 elements | 18,916.7 | 1,822.3 | 10.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,830.1 | 270.0 | 10.48× faster |
| amax | 3 elements | 1,209.4 | 114.3 | 10.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,670.8 | 343.7 | 10.68× faster |
| sum | 3 elements | 1,252.0 | 116.3 | 10.77× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,714.1 | 343.4 | 10.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,038.8 | 5,359.9 | 10.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,766.8 | 5,322.5 | 10.85× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,481.2 | 5,310.9 | 11.01× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,422.8 | 5,296.9 | 11.03× faster |
| amin | 3 elements | 1,243.7 | 112.4 | 11.06× faster |
| mean | 3 elements | 2,156.7 | 194.7 | 11.08× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,884.9 | 256.2 | 11.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,085.5 | 5,376.3 | 11.36× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,121.7 | 5,342.7 | 11.44× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,441.0 | 5,339.2 | 11.51× faster |
| nansum | 3 elements, finite/NaN | 3,444.9 | 298.6 | 11.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,933.6 | 1,368.0 | 11.65× faster |
| roll | 1,024 elements | 6,234.1 | 529.7 | 11.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,304.0 | 1,044.0 | 11.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,586.6 | 5,366.2 | 11.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,785.3 | 5,366.0 | 11.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,334.0 | 1,037.0 | 11.89× faster |
| tile | 3 elements | 2,293.7 | 191.9 | 11.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,456.0 | 5,448.5 | 12.01× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,631.0 | 5,416.9 | 12.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,985.5 | 968.0 | 12.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,418.0 | 983.0 | 12.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,083.0 | 1,026.5 | 12.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,563.5 | 353.5 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,237.5 | 1,023.0 | 12.94× faster |
| all | 3 elements | 1,665.0 | 128.5 | 12.96× faster |
| unique: axis=0, return counts | 512 × 2 | 196,964.7 | 14,991.2 | 13.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,895.1 | 219.8 | 13.17× faster |
| 2D vector distance | pre-existing rows | 1,575.0 | 118.8 | 13.26× faster |
| Output reuse: any | 512 × 3, float64 | 7,546.5 | 568.8 | 13.27× faster |
| 3D vector length (norm) | pre-existing rows | 1,053.1 | 78.9 | 13.35× faster |
| 3D vector squared distance | pre-existing rows | 1,045.3 | 78.2 | 13.37× faster |
| linalg.norm | 3 elements | 1,063.4 | 78.5 | 13.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,071.0 | 961.0 | 13.60× faster |
| 3D vector distance | pre-existing rows | 1,631.8 | 119.9 | 13.61× faster |
| 2D vector length (norm) | pre-existing rows | 1,070.0 | 78.2 | 13.68× faster |
| argwhere | 3 elements | 1,961.8 | 143.3 | 13.69× faster |
| distance | 3 elements | 1,637.3 | 119.5 | 13.70× faster |
| random.randint | 3 elements | 3,961.9 | 286.5 | 13.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,339.0 | 964.0 | 13.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,502.0 | 324.0 | 13.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,466.2 | 19,581.8 | 13.97× faster |
| unique: axis=0, return index | 512 × 2 | 209,134.3 | 14,911.7 | 14.02× faster |
| squared distance | 3 elements | 1,057.9 | 74.9 | 14.12× faster |
| 2D vector squared distance | pre-existing rows | 1,046.2 | 74.0 | 14.14× faster |
| unravel index | 1,024 elements | 15,453.4 | 1,074.8 | 14.38× faster |
| Output reuse: mean | 8 × 3, float64 | 3,927.0 | 271.7 | 14.45× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,417.7 | 165.1 | 14.64× faster |
| normalize | 3 elements | 1,781.6 | 120.5 | 14.79× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,656.0 | 15,421.4 | 15.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,812.0 | 782.5 | 15.10× faster |
| 2D vector normalization | pre-existing rows | 1,816.8 | 119.2 | 15.24× faster |
| roll | 3 elements | 5,579.2 | 362.3 | 15.40× faster |
| 3D vector normalization | pre-existing rows | 1,847.7 | 118.7 | 15.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,840.5 | 759.5 | 15.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,520.0 | 728.0 | 15.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,732.5 | 741.0 | 15.83× faster |
| Output reuse: var | 8 × 3, float64 | 9,623.2 | 589.2 | 16.33× faster |
| linspace | 3 elements | 4,111.2 | 249.5 | 16.48× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,069.3 | 186.2 | 16.48× faster |
| nanmin | 3 elements, finite/NaN | 2,375.7 | 144.1 | 16.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,645.5 | 758.0 | 16.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,580.5 | 753.5 | 16.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,464.0 | 739.5 | 16.85× faster |
| nanmax | 3 elements, finite/NaN | 2,386.7 | 140.1 | 17.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,814.1 | 860.2 | 17.22× faster |
| Output reuse: std | 8 × 3, float64 | 10,193.9 | 591.7 | 17.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,755.5 | 731.0 | 17.45× faster |
| unique: return counts | 8 elements | 8,794.6 | 492.2 | 17.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,785.9 | 266.1 | 17.99× faster |
| Arguments: unique equal nan | 8 elements | 8,632.8 | 456.9 | 18.89× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,079.9 | 513.5 | 19.63× faster |
| Arguments: var correction | 8 × 3, float64 | 9,857.2 | 478.3 | 20.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,011.5 | 519.5 | 21.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,583.0 | 487.0 | 21.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,590.5 | 530.0 | 21.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,917.2 | 452.8 | 21.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,771.0 | 489.0 | 22.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,457.9 | 832.3 | 22.18× faster |
| Array protocol: contains | 3 int64 elements | 1,499.4 | 67.3 | 22.28× faster |
| Arguments: std correction | 8 × 3, float64 | 10,386.6 | 453.1 | 22.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,389.6 | 449.1 | 23.13× faster |
| Arguments: unique options | 8 elements | 18,063.9 | 778.8 | 23.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,315.5 | 478.5 | 23.65× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,701.5 | 497.5 | 25.53× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,175.0 | 507.5 | 25.96× faster |
| unique | 3 elements | 6,945.0 | 266.9 | 26.02× faster |
| isclose | 3 elements | 13,180.6 | 506.1 | 26.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,621.5 | 515.0 | 28.39× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,715.0 | 510.5 | 28.82× faster |
| std | 3 elements | 9,066.0 | 280.9 | 32.27× faster |
| allclose | 3 elements | 15,083.1 | 350.1 | 43.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,762.4 | 872.2 | 49.03× faster |
| unique: axis=0, return index | 8 × 2 | 32,583.8 | 642.6 | 50.71× faster |
| unique: axis=0, return counts | 8 × 2 | 38,580.4 | 688.3 | 56.05× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,784.0 | 890.8 | 58.13× faster |
| 3D vector cross product | pre-existing rows | 14,952.9 | 126.6 | 118.11× faster |
| cross | 3 elements | 15,072.4 | 127.2 | 118.49× faster |
| Array protocol: repr | 3 int64 elements | 19,687.0 | 103.8 | 189.66× faster |
| coplanar | 4 points | 19,867.7 | 71.2 | 279.04× faster |
| coplanar | 1,024 points | 1,156,061.2 | 1,697.6 | 681.00× faster |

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
