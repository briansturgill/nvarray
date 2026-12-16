# nvarray full benchmark (x86_64, linux)

**2026-12-16 03:30 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.84× faster** · Average nvarray vs NumPy: **4.79× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,393.3 | 2,543.1 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.7 | 87.3 | 1.06× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,531.5 | 18,451.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.4 | 86.7 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.1 | 86.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 83.0 | 86.1 | 1.04× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 511.2 | 516.2 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 46.9 | 46.9 | same speed |
| divmod | 1,024 elements | 10,183.9 | 10,163.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.2 | 47.0 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,134.5 | 27,565.0 | 1.02× faster |
| pow | 1,024 elements | 16,901.2 | 16,450.6 | 1.03× faster |
| power | 1,024 elements | 16,894.7 | 16,437.9 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,639.6 | 22,024.5 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,059.6 | 24,362.9 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 214.2 | 207.0 | 1.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,405.4 | 8,101.8 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,447.3 | 8,117.4 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,448.1 | 8,116.7 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,954.9 | 60,331.9 | 1.04× faster |
| Output reuse: arcsin | 8 × 3, float64 | 531.1 | 508.1 | 1.05× faster |
| trunc | 1,024 elements | 632.8 | 597.1 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,433.5 | 20,037.5 | 1.07× faster |
| unique | 1,024 elements | 10,402.4 | 9,717.4 | 1.07× faster |
| Output reuse: trunc | 512 × 3, float64 | 760.3 | 709.3 | 1.07× faster |
| in-place mod | 1,024 elements | 9,013.0 | 8,402.5 | 1.07× faster |
| pow | 3 elements | 409.8 | 381.9 | 1.07× faster |
| power | 3 elements | 413.1 | 382.1 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,431.8 | 65,079.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,615.2 | 16,259.3 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,698.5 | 2,484.6 | 1.09× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,858.6 | 3,540.6 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,770.8 | 12,503.4 | 1.10× faster |
| Array method: reshape | 1,024 elements | 208.1 | 188.4 | 1.10× faster |
| Array method: transpose | 3 elements | 236.2 | 213.8 | 1.10× faster |
| integer maximum | 1,024 elements, int64 | 749.9 | 674.2 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.9 | 125.9 | 1.12× faster |
| floor divide | 1,024 elements | 8,992.1 | 8,025.3 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 855.5 | 761.0 | 1.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,701.0 | 1,510.5 | 1.13× faster |
| Array method: tolist | 3 elements | 125.4 | 111.3 | 1.13× faster |
| Output reuse: square | 512 × 3, float64 | 772.5 | 684.5 | 1.13× faster |
| remainder | 3 elements | 388.9 | 342.9 | 1.13× faster |
| Array method: transpose | 1,024 elements | 235.4 | 207.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 283.7 | 249.3 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.7 | 120.8 | 1.14× faster |
| mod | 1,024 elements | 8,040.4 | 7,048.8 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 886.5 | 776.0 | 1.14× faster |
| mod | 3 elements | 388.8 | 340.3 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.4 | 122.3 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 139.5 | 120.9 | 1.15× faster |
| integer minimum | 1,024 elements, int64 | 777.5 | 673.8 | 1.15× faster |
| multiply | 1,024 elements | 769.9 | 656.5 | 1.17× faster |
| remainder | 1,024 elements | 8,258.7 | 7,037.5 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,584.2 | 1,348.2 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.7 | 119.7 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.2 | 149.9 | 1.18× faster |
| round.decimals | 1,024 elements | 3,472.5 | 2,930.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,575.5 | 4,681.0 | 1.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.5 | 3,184.0 | 1.19× faster |
| around.decimals | 1,024 elements | 3,492.7 | 2,931.1 | 1.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.9 | 334.6 | 1.19× faster |
| Arguments: bincount weights | 512 elements | 1,016.3 | 849.4 | 1.20× faster |
| trunc | 3 elements | 373.6 | 311.9 | 1.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,160.0 | 1,795.0 | 1.20× faster |
| logical xor | 1,024 elements | 1,588.5 | 1,312.2 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.8 | 88.2 | 1.21× faster |
| square | 3 elements | 373.8 | 308.3 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,362.2 | 1,123.3 | 1.21× faster |
| Array method: astype | 1,024 elements | 785.0 | 646.8 | 1.21× faster |
| integer subtract | 1,024 elements, int64 | 677.6 | 556.7 | 1.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,903.0 | 3,190.5 | 1.22× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,287.2 | 1,042.6 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,076.0 | 2,488.8 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,792.6 | 53,089.3 | 1.24× faster |
| fmin.different | 1,024 elements | 719.1 | 579.6 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.3 | 628.5 | 1.24× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 898.5 | 722.5 | 1.24× faster |
| fmin | 1,024 elements | 779.2 | 623.6 | 1.25× faster |
| isnan | 1,024 elements | 587.4 | 469.8 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,051.7 | 839.4 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,909.5 | 3,119.5 | 1.25× faster |
| subtract | 1,024 elements | 699.5 | 557.9 | 1.25× faster |
| floor divide | 3 elements | 398.5 | 317.7 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 906.0 | 717.0 | 1.26× faster |
| in-place power | 1,024 elements | 818.5 | 645.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,526.0 | 9,866.9 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 385.1 | 303.0 | 1.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 696.0 | 547.3 | 1.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,211.9 | 952.4 | 1.27× faster |
| logical not | 1,024 elements | 1,070.2 | 837.2 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,565.0 | 9,803.2 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,203.2 | 46,141.6 | 1.28× faster |
| fmax | 1,024 elements | 803.4 | 624.6 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,536.6 | 9,744.9 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 756.2 | 584.9 | 1.29× faster |
| divide | 1,024 elements | 937.2 | 723.2 | 1.30× faster |
| true divide | 1,024 elements | 938.5 | 723.4 | 1.30× faster |
| square | 1,024 elements | 633.2 | 487.6 | 1.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,151.5 | 3,194.5 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 765.6 | 585.1 | 1.31× faster |
| Output reuse: trunc | 8 × 3, float64 | 394.3 | 298.1 | 1.32× faster |
| Array method: all | 1,024 elements | 1,225.4 | 926.4 | 1.32× faster |
| Array method: reshape | 3 elements | 207.4 | 156.5 | 1.33× faster |
| sqrt | 1,024 elements | 1,149.0 | 861.7 | 1.33× faster |
| sign | 1,024 elements | 1,191.9 | 889.8 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.0 | 116.1 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.9 | 116.0 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,451.8 | 1,068.7 | 1.36× faster |
| integer multiply | 1,024 elements, int64 | 761.2 | 558.6 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,588.5 | 1,163.0 | 1.37× faster |
| Output reuse: arccos | 8 × 3, float64 | 526.9 | 380.9 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 989.0 | 713.0 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 523.5 | 377.1 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 958.5 | 690.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,620.5 | 2,585.0 | 1.40× faster |
| add | 1,024 elements | 766.0 | 544.9 | 1.41× faster |
| repeat | 1,024 elements | 2,831.1 | 2,012.9 | 1.41× faster |
| ceil | 1,024 elements | 597.2 | 424.4 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,486.6 | 1,054.7 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,084.0 | 768.0 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.6 | 98.2 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 720.4 | 506.6 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,231.0 | 863.5 | 1.43× faster |
| hypot | 1,024 elements | 9,107.2 | 6,383.6 | 1.43× faster |
| Array method: ravel | 3 elements | 139.7 | 97.8 | 1.43× faster |
| floor | 1,024 elements | 599.3 | 419.1 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,676.0 | 2,553.5 | 1.44× faster |
| Output reuse: tan | 8 × 3, float64 | 546.4 | 377.2 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,363.0 | 933.0 | 1.46× faster |
| float64 | scalar 3 | 132.5 | 90.6 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 240.7 | 164.2 | 1.47× faster |
| isfinite | 1,024 elements | 632.8 | 431.6 | 1.47× faster |
| float64 | scalar 1,024 | 132.6 | 90.3 | 1.47× faster |
| frombuffer.writable | 3 elements | 239.8 | 163.2 | 1.47× faster |
| integer operator.multiply | 1,024 elements, int64 | 809.5 | 549.9 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,751.0 | 3,208.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,019.4 | 687.9 | 1.48× faster |
| sqrt out | 512 elements | 784.4 | 528.1 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,757.5 | 3,201.5 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,027.1 | 689.1 | 1.49× faster |
| atleast 1d | 3 elements | 243.4 | 163.2 | 1.49× faster |
| atleast 1d | 1,024 elements | 242.9 | 162.8 | 1.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 848.7 | 568.6 | 1.49× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 789.8 | 528.3 | 1.49× faster |
| Output reuse: sin | 8 × 3, float64 | 551.9 | 368.4 | 1.50× faster |
| not equal | 1,024 elements | 527.5 | 351.6 | 1.50× faster |
| normalize | 1,024 elements | 2,573.5 | 1,712.8 | 1.50× faster |
| integer true divide | 1,024 elements, int64 | 2,339.9 | 1,556.3 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,104.2 | 734.2 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,375.0 | 2,239.5 | 1.51× faster |
| squeeze | 1 × 3 | 306.1 | 202.1 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,756.5 | 3,139.5 | 1.52× faster |
| zeros | 3 elements | 169.0 | 111.5 | 1.52× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,799.5 | 1,187.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,291.3 | 3,484.6 | 1.52× faster |
| Output reuse: invert | 512 × 3, int64 | 656.4 | 431.8 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,474.5 | 2,283.5 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,369.5 | 1,556.4 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.7 | 303.1 | 1.54× faster |
| zeros | 1,024 elements | 287.7 | 186.9 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.2 | 300.0 | 1.55× faster |
| frombuffer | 1,024 elements | 252.1 | 162.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.9 | 250.4 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,506.5 | 2,251.0 | 1.56× faster |
| Output reuse: isnan | 512 × 3, float64 | 626.7 | 400.6 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,229.5 | 1,424.5 | 1.57× faster |
| frombuffer | 3 elements | 253.2 | 161.7 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 763.6 | 486.6 | 1.57× faster |
| integer negative | 1,024 elements, int64 | 540.1 | 344.1 | 1.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,424.8 | 1,544.5 | 1.57× faster |
| Output reuse: log | 8 × 3, float64 | 502.8 | 320.2 | 1.57× faster |
| operator.xor | 1,024 elements | 659.1 | 419.3 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,204.4 | 2,036.0 | 1.57× faster |
| iterable | 1,024 elements | 132.1 | 83.8 | 1.58× faster |
| where(condition): 1d | 8 elements | 369.5 | 234.3 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 1,381.7 | 875.8 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 511.9 | 324.4 | 1.58× faster |
| arange | 1,024 elements | 679.1 | 428.5 | 1.58× faster |
| iterable | 3 elements | 131.3 | 82.6 | 1.59× faster |
| bitwise xor | 1,024 elements | 678.8 | 424.2 | 1.60× faster |
| bitwise or | 1,024 elements | 678.1 | 423.3 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 402.8 | 251.3 | 1.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 817.7 | 509.7 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,212.0 | 754.5 | 1.61× faster |
| flip | 3 elements | 416.3 | 258.9 | 1.61× faster |
| bitwise and | 1,024 elements | 679.7 | 422.4 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,067.3 | 660.2 | 1.62× faster |
| log | 1,024 elements | 6,050.0 | 3,721.2 | 1.63× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 682.8 | 416.2 | 1.64× faster |
| empty | 1,024 elements | 197.5 | 120.2 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 929.5 | 565.5 | 1.64× faster |
| add | 3 elements | 368.8 | 224.1 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 684.5 | 415.4 | 1.65× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,630.0 | 987.0 | 1.65× faster |
| indices | 32 × 32 | 3,300.6 | 1,994.4 | 1.65× faster |
| in-place floor divide | 1,024 elements | 1,934.5 | 1,168.5 | 1.66× faster |
| logical or | 1,024 elements | 1,590.5 | 959.9 | 1.66× faster |
| nvarray | 3 elements | 169.0 | 101.8 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,845.6 | 5,323.3 | 1.66× faster |
| integer add | 1,024 elements, int64 | 666.2 | 399.9 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 837.0 | 1.67× faster |
| flip | 1,024 elements | 432.7 | 258.9 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,130.5 | 10,244.0 | 1.67× faster |
| less | 1,024 elements | 543.3 | 324.5 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,557.0 | 929.5 | 1.68× faster |
| var | 1,024 elements | 10,155.6 | 6,058.8 | 1.68× faster |
| empty | 3 elements | 167.0 | 99.6 | 1.68× faster |
| ndim | 1,024 elements | 179.0 | 106.6 | 1.68× faster |
| ndim | 3 elements | 179.0 | 106.5 | 1.68× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,009.9 | 600.6 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,494.5 | 886.5 | 1.69× faster |
| copysign | 1,024 elements | 1,251.0 | 740.8 | 1.69× faster |
| greater equal | 1,024 elements | 561.7 | 332.0 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,203.5 | 711.0 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,641.2 | 2,150.2 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,389.5 | 2,587.5 | 1.70× faster |
| array | 3 elements | 318.8 | 187.7 | 1.70× faster |
| Output reuse: add | 512 × 3, float64 | 1,003.4 | 590.3 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,173.7 | 1,277.2 | 1.70× faster |
| Array method: min | 1,024 elements | 753.1 | 442.1 | 1.70× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,119.7 | 656.6 | 1.71× faster |
| less equal | 1,024 elements | 560.0 | 328.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,539.0 | 900.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,828.5 | 2,823.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,176.5 | 687.5 | 1.71× faster |
| Output reuse: signbit | 512 × 3, float64 | 607.1 | 354.6 | 1.71× faster |
| abs | 1,024 elements | 576.4 | 335.7 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,496.5 | 1,448.6 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,275.0 | 1,899.5 | 1.72× faster |
| Arguments: take clip | 512 × 3, float64 | 2,451.4 | 1,421.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,134.0 | 1,816.5 | 1.73× faster |
| subtract | 3 elements | 368.0 | 212.9 | 1.73× faster |
| equal | 1,024 elements | 565.5 | 327.0 | 1.73× faster |
| concatenate | 1,024 elements | 1,120.4 | 647.8 | 1.73× faster |
| diagonal | 32 × 32 | 620.5 | 358.4 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,629.0 | 3,245.0 | 1.73× faster |
| multiply | 3 elements | 369.1 | 212.6 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 2,704.2 | 1,557.3 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,223.8 | 704.4 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,579.0 | 908.5 | 1.74× faster |
| exp | 1,024 elements | 5,997.9 | 3,450.5 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 435.4 | 250.1 | 1.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 996.5 | 571.5 | 1.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,654.0 | 3,241.0 | 1.74× faster |
| random.rand | 1,024 elements | 6,216.6 | 3,560.5 | 1.75× faster |
| copysign | 3 elements | 401.3 | 229.6 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 837.5 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.5 | 777.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,972.5 | 2,261.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,900.5 | 2,777.5 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,647.3 | 4,900.7 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,524.5 | 2,563.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,854.0 | 1,049.8 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,102.0 | 2,319.0 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 909.0 | 513.4 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 773.9 | 436.8 | 1.77× faster |
| var | 3 elements | 8,288.9 | 4,675.7 | 1.77× faster |
| greater | 1,024 elements | 577.2 | 325.5 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 789.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,630.5 | 2,610.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 2,557.5 | 1.78× faster |
| signbit | 1,024 elements | 535.6 | 301.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,622.0 | 2,601.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,597.0 | 2,586.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,695.5 | 4,891.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,071.5 | 2,850.5 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,649.5 | 927.0 | 1.78× faster |
| diagonal | 1 × 3 | 643.0 | 360.6 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.9 | 247.7 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,888.5 | 9,465.5 | 1.78× faster |
| size | 1,024 elements | 217.9 | 122.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,374.5 | 2,442.5 | 1.79× faster |
| integer operator.negative | 1,024 elements, int64 | 573.0 | 319.7 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.0 | 825.0 | 1.79× faster |
| Output reuse: isinf | 512 × 3, float64 | 667.4 | 372.0 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.2 | 244.2 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,079.0 | 2,273.0 | 1.79× faster |
| empty like | 3 elements | 282.0 | 157.1 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,999.5 | 2,781.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,189.0 | 1,771.0 | 1.80× faster |
| column stack | 1,024 elements | 2,560.0 | 1,421.1 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,397.0 | 774.5 | 1.80× faster |
| size | 3 elements | 219.9 | 121.9 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,711.0 | 4,820.5 | 1.81× faster |
| isinf | 1,024 elements | 613.6 | 339.2 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,772.5 | 2,635.5 | 1.81× faster |
| bincount | 3 elements | 356.0 | 196.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,700.5 | 11,943.5 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 540.4 | 297.4 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.1 | 207.4 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 397.5 | 218.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,393.5 | 765.5 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,269.5 | 696.5 | 1.82× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 936.5 | 513.5 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 975.0 | 534.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 769.0 | 1.82× faster |
| fabs | 3 elements | 361.2 | 197.7 | 1.83× faster |
| fromiter | 3 elements | 535.4 | 293.0 | 1.83× faster |
| Output reuse: isfinite | 512 × 3, float64 | 691.5 | 378.4 | 1.83× faster |
| Output reuse: log1p | 8 × 3, float64 | 566.8 | 309.9 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.5 | 770.5 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,206.5 | 11,591.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,084.0 | 591.7 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,947.0 | 11,961.5 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,162.5 | 632.0 | 1.84× faster |
| fmin | 3 elements | 433.6 | 235.4 | 1.84× faster |
| rint | 1,024 elements | 615.4 | 333.0 | 1.85× faster |
| atleast 2d | 3 elements | 467.2 | 252.8 | 1.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,073.4 | 580.8 | 1.85× faster |
| atleast 2d | 1,024 elements | 467.3 | 252.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,213.5 | 10,913.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,299.5 | 11,491.5 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,184.5 | 1,178.5 | 1.85× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,470.5 | 792.5 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,265.0 | 681.5 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,294.0 | 697.0 | 1.86× faster |
| arcsinh | 3 elements | 403.4 | 217.0 | 1.86× faster |
| Array method: max | 1,024 elements | 745.0 | 399.3 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,342.5 | 719.0 | 1.87× faster |
| Output reuse: rint | 512 × 3, float64 | 757.4 | 405.6 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,829.0 | 1,514.5 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,331.5 | 9,270.0 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 517.4 | 276.5 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,270.0 | 1,213.0 | 1.87× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.8 | 292.6 | 1.87× faster |
| where(condition): 2d | 8 × 2 | 642.4 | 343.0 | 1.87× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.5 | 523.3 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,051.0 | 560.0 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,251.4 | 13,432.2 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,395.0 | 11,362.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,763.5 | 1,998.5 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,010.0 | 11,152.5 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,687.7 | 2,486.3 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,316.0 | 2,289.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 399.0 | 211.2 | 1.89× faster |
| sinh | 3 elements | 400.6 | 212.0 | 1.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,268.8 | 13,360.2 | 1.89× faster |
| negative | 1,024 elements | 573.0 | 302.9 | 1.89× faster |
| Output reuse: radians | 8 × 3, float64 | 399.2 | 210.6 | 1.90× faster |
| interp.periodic | 1,024 elements | 38,103.3 | 20,097.5 | 1.90× faster |
| 2D vector addition | pre-existing rows | 398.2 | 210.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,484.0 | 782.5 | 1.90× faster |
| Array method: copy | 3 elements | 242.4 | 127.8 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.0 | 785.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,531.5 | 11,335.5 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,128.5 | 1,646.0 | 1.90× faster |
| integer operator.add | 1,024 elements, int64 | 717.5 | 377.4 | 1.90× faster |
| integer add | 3 elements, int64 | 363.8 | 191.3 | 1.90× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,333.0 | 699.5 | 1.91× faster |
| rint | 3 elements | 359.0 | 188.3 | 1.91× faster |
| integer less | 1,024 elements, int64 | 653.6 | 342.5 | 1.91× faster |
| integer greater | 1,024 elements, int64 | 653.8 | 342.6 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,857.9 | 13,525.8 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,510.5 | 2,356.5 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,839.6 | 14,021.7 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,120.0 | 585.0 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,827.0 | 1,997.0 | 1.92× faster |
| integer greater equal | 1,024 elements, int64 | 657.1 | 342.4 | 1.92× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 705.0 | 367.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,097.0 | 1,612.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,819.0 | 1,467.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,543.0 | 2,362.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,965.0 | 2,580.5 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 491.1 | 255.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,679.5 | 872.0 | 1.93× faster |
| Array method: flatten | 3 elements | 247.7 | 128.6 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,753.5 | 11,292.5 | 1.93× faster |
| fmax | 3 elements | 455.0 | 236.1 | 1.93× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 413.5 | 214.5 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,730.5 | 11,269.0 | 1.93× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,131.0 | 585.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,103.0 | 10,913.5 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,990.0 | 2,061.5 | 1.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,058.0 | 546.5 | 1.94× faster |
| integer less equal | 1,024 elements, int64 | 660.2 | 340.9 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,557.5 | 2,353.0 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 704.1 | 363.3 | 1.94× faster |
| logical xor | 3 elements | 369.1 | 190.0 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.1 | 205.2 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 397.0 | 203.7 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,447.5 | 742.6 | 1.95× faster |
| log1p | 3 elements | 385.4 | 197.6 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 395.5 | 202.6 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,716.5 | 10,582.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,005.5 | 2,046.0 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.8 | 203.7 | 1.96× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,027.5 | 524.5 | 1.96× faster |
| fmin.different | 3 elements | 391.0 | 199.3 | 1.96× faster |
| Output reuse: greater equal | 512 × 3, float64 | 818.0 | 416.8 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,104.5 | 1,581.0 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,305.5 | 664.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,093.5 | 2,590.5 | 1.97× faster |
| true divide | 3 elements | 356.5 | 181.3 | 1.97× faster |
| divide | 3 elements | 356.9 | 181.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,145.0 | 1,598.0 | 1.97× faster |
| nvarray | 1,024 elements | 335.6 | 170.4 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,525.5 | 2,803.5 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,261.0 | 639.5 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,067.0 | 1,554.0 | 1.97× faster |
| log10 | 3 elements | 382.3 | 193.4 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,359.5 | 1,699.5 | 1.98× faster |
| expm1 | 3 elements | 375.6 | 190.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,542.0 | 4,319.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,984.5 | 2,516.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,012.5 | 10,590.5 | 1.98× faster |
| Output reuse: divide | 8 × 3, float64 | 633.4 | 319.1 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,060.0 | 2,545.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,538.0 | 773.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,811.5 | 911.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,132.5 | 2,581.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 288.6 | 145.0 | 1.99× faster |
| right shift | 3 elements | 362.4 | 182.0 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 523.4 | 262.8 | 1.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 552.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,805.5 | 1,407.5 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,907.0 | 1,457.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,522.0 | 762.5 | 2.00× faster |
| logical or | 3 elements | 377.7 | 189.2 | 2.00× faster |
| cumprod | 1,024 elements | 5,151.3 | 2,577.0 | 2.00× faster |
| log2 | 3 elements | 377.2 | 188.6 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,763.0 | 3,380.5 | 2.00× faster |
| arctan2 | 3 elements | 402.0 | 200.9 | 2.00× faster |
| integer operator.greater | 1,024 elements, int64 | 676.3 | 337.7 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 834.8 | 416.3 | 2.01× faster |
| absolute | 1,024 elements | 595.1 | 296.4 | 2.01× faster |
| sin out | 8 elements | 434.2 | 216.1 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,760.0 | 3,363.5 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,183.0 | 588.5 | 2.01× faster |
| integer operator.less | 1,024 elements, int64 | 680.1 | 338.3 | 2.01× faster |
| Output reuse: multiply | 8 × 3, float64 | 644.4 | 320.5 | 2.01× faster |
| radians | 3 elements | 327.0 | 162.5 | 2.01× faster |
| integer operator.greater equal | 1,024 elements, int64 | 681.2 | 338.5 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,455.0 | 2,710.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,784.0 | 4,361.5 | 2.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,927.5 | 1,453.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,692.5 | 2,823.0 | 2.02× faster |
| degrees | 3 elements | 328.2 | 162.7 | 2.02× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 409.5 | 203.0 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,977.5 | 1,476.0 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,535.5 | 2,742.5 | 2.02× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,454.1 | 2,698.1 | 2.02× faster |
| integer operator.less equal | 1,024 elements, int64 | 685.5 | 338.7 | 2.02× faster |
| deg2rad | 3 elements | 328.9 | 162.4 | 2.03× faster |
| integer subtract | 3 elements, int64 | 362.4 | 178.9 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 707.5 | 349.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,227.5 | 2,578.5 | 2.03× faster |
| Output reuse: add | 8 × 3, float64 | 640.8 | 315.8 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,372.0 | 1,661.0 | 2.03× faster |
| empty like | 1,024 elements | 314.5 | 154.9 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 705.0 | 347.0 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,285.5 | 1,124.8 | 2.03× faster |
| integer divmod | 3 elements, int64 | 905.0 | 445.2 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,154.5 | 567.0 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,160.5 | 569.5 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.2 | 363.1 | 2.04× faster |
| rad2deg | 3 elements | 329.5 | 161.6 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 573.9 | 281.1 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,489.0 | 10,992.0 | 2.05× faster |
| arcsin | 3 elements | 373.8 | 182.6 | 2.05× faster |
| arctan | 3 elements | 375.0 | 183.1 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,416.1 | 691.4 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,152.5 | 562.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,382.0 | 2,623.0 | 2.05× faster |
| Arguments: interp period | 512 elements | 16,425.1 | 8,004.0 | 2.05× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,548.6 | 2,702.9 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,875.0 | 3,346.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,079.0 | 1,497.0 | 2.06× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 748.3 | 363.8 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,646.0 | 8,577.0 | 2.06× faster |
| signbit | 3 elements | 363.2 | 176.4 | 2.06× faster |
| Array method: copy | 1,024 elements | 411.6 | 199.7 | 2.06× faster |
| integer multiply | 3 elements, int64 | 363.9 | 176.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,351.5 | 2,594.5 | 2.06× faster |
| log | 3 elements | 377.9 | 183.1 | 2.06× faster |
| left shift | 3 elements | 367.2 | 177.9 | 2.06× faster |
| exp | 3 elements | 374.5 | 181.4 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,002.0 | 969.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,592.5 | 1,739.0 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,165.5 | 564.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 384.6 | 186.1 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,182.5 | 572.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,193.0 | 1,543.0 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 443.0 | 214.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 384.6 | 185.6 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,158.0 | 558.5 | 2.07× faster |
| integer mod | 3 elements, int64 | 384.9 | 185.5 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,837.0 | 1,849.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,406.0 | 8,862.0 | 2.08× faster |
| Output reuse: log10 | 8 × 3, float64 | 620.6 | 298.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,208.0 | 581.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,634.5 | 8,950.0 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,075.5 | 516.5 | 2.08× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,235.0 | 593.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.5 | 1,988.0 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.0 | 563.5 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,202.0 | 1,530.0 | 2.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,180.0 | 563.5 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,255.0 | 1,554.0 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,325.0 | 632.5 | 2.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.9 | 358.4 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,234.0 | 1,543.5 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,895.0 | 8,529.5 | 2.10× faster |
| operator.divmod | 3 elements | 991.0 | 472.3 | 2.10× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,886.9 | 4,235.2 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,870.0 | 890.5 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 805.1 | 383.1 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,358.5 | 646.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,160.0 | 551.5 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,668.5 | 792.5 | 2.11× faster |
| diff | 1,024 elements | 2,051.3 | 974.3 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,208.0 | 573.5 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,163.0 | 1,501.0 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,785.0 | 1,321.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,215.5 | 576.5 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,569.0 | 1,691.5 | 2.11× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 408.5 | 193.5 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 517.5 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,187.0 | 1,508.5 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.8 | 308.0 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 519.5 | 2.12× faster |
| random.uniform | 1,024 elements | 7,786.1 | 3,680.3 | 2.12× faster |
| Array method: astype | 3 elements | 308.9 | 146.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,722.5 | 814.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,000.0 | 2,356.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.0 | 561.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,943.0 | 1,854.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,431.5 | 2,084.0 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,168.5 | 549.5 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 569.0 | 2.13× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 791.4 | 370.8 | 2.13× faster |
| bitwise not | 1,024 elements | 556.6 | 260.7 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,195.0 | 559.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,253.5 | 1,520.5 | 2.14× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,682.7 | 5,459.2 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,779.5 | 1,766.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,437.0 | 2,072.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.0 | 563.0 | 2.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,076.7 | 1,435.9 | 2.14× faster |
| bitwise invert | 1,024 elements | 557.4 | 260.1 | 2.14× faster |
| Arguments: astype dtype | 8 × 3, float64 | 346.9 | 161.8 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,399.1 | 650.4 | 2.15× faster |
| take | 1,024 elements | 2,291.6 | 1,064.9 | 2.15× faster |
| integer not equal | 1,024 elements, int64 | 604.3 | 280.8 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,611.5 | 2,604.0 | 2.15× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,062.0 | 8,375.5 | 2.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,291.0 | 598.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,324.5 | 2,003.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,890.0 | 8,278.5 | 2.16× faster |
| copy | 3 elements | 432.9 | 200.0 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,212.5 | 560.0 | 2.17× faster |
| bitwise xor | 3 elements | 363.7 | 167.8 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,948.5 | 1,360.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,226.5 | 565.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,800.0 | 8,667.5 | 2.17× faster |
| bitwise or | 3 elements | 363.7 | 167.6 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,605.0 | 2,122.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,205.0 | 8,385.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,088.5 | 1,420.5 | 2.17× faster |
| isfinite | 3 elements | 377.4 | 173.5 | 2.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 810.4 | 372.2 | 2.18× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,694.5 | 778.0 | 2.18× faster |
| integer operator.equal | 1,024 elements, int64 | 604.6 | 277.2 | 2.18× faster |
| Output reuse: less | 512 × 3, float64 | 818.4 | 375.2 | 2.18× faster |
| invert | 1,024 elements | 566.7 | 259.8 | 2.18× faster |
| Array method: flatten | 1,024 elements | 427.0 | 195.7 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,186.0 | 1,916.5 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,310.0 | 599.5 | 2.19× faster |
| arcsinh | 1,024 elements | 16,979.0 | 7,766.4 | 2.19× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 422.0 | 193.0 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.5 | 576.0 | 2.19× faster |
| integer pow | 3 elements, int64 | 363.1 | 166.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,147.0 | 2.19× faster |
| integer power | 3 elements, int64 | 363.4 | 165.9 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 820.5 | 374.5 | 2.19× faster |
| bitwise and | 3 elements | 362.9 | 165.6 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,025.0 | 1,378.8 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,076.0 | 3,680.0 | 2.19× faster |
| arange | 3 elements | 373.9 | 170.3 | 2.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 818.3 | 372.6 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,139.5 | 2,337.5 | 2.20× faster |
| searchsorted | 1,024 elements | 13,583.0 | 6,170.3 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,292.5 | 587.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,662.0 | 1,663.0 | 2.20× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 548.1 | 248.9 | 2.20× faster |
| hypot | 3 elements | 381.1 | 173.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,622.5 | 2,095.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,708.0 | 1,226.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,071.5 | 22,651.5 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 821.7 | 371.2 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,124.5 | 959.4 | 2.21× faster |
| integer operator.add | 3 elements, int64 | 393.4 | 177.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,962.5 | 8,547.5 | 2.22× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,436.9 | 1,098.0 | 2.22× faster |
| unique: return counts | 512 elements | 11,952.5 | 5,385.3 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,221.0 | 550.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,773.5 | 7,998.0 | 2.22× faster |
| argmax | 1,024 elements | 1,141.5 | 513.2 | 2.22× faster |
| floor | 3 elements | 338.2 | 152.0 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 573.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 543.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,111.0 | 8,119.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,394.0 | 22,586.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,821.5 | 7,980.0 | 2.23× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,514.6 | 5,602.7 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,307.5 | 1,479.5 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.5 | 474.0 | 2.24× faster |
| ceil | 3 elements | 338.4 | 151.2 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,202.0 | 536.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,582.0 | 7,842.5 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,229.0 | 547.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,566.5 | 8,270.0 | 2.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,105.1 | 2,272.5 | 2.25× faster |
| integer operator.invert | 1,024 elements, int64 | 565.0 | 251.5 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 543.0 | 2.25× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,863.9 | 1,719.3 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,783.0 | 11,025.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 865.5 | 384.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,366.0 | 2,382.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,822.0 | 1,695.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,223.0 | 541.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,894.5 | 7,474.0 | 2.26× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 654.5 | 289.5 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,248.0 | 552.0 | 2.26× faster |
| Output reuse: rint | 8 × 3, float64 | 379.6 | 167.9 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 875.5 | 387.0 | 2.26× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.4 | 166.8 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,905.0 | 2,166.5 | 2.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,625.0 | 717.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,827.0 | 2,130.5 | 2.27× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.1 | 170.4 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 810.5 | 357.5 | 2.27× faster |
| isnan | 3 elements | 399.5 | 176.2 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,236.0 | 545.0 | 2.27× faster |
| Output reuse: sign | 8 × 3, float64 | 412.4 | 181.6 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 648.0 | 285.0 | 2.27× faster |
| minimum | 1,024 elements | 679.2 | 298.7 | 2.27× faster |
| integer not equal | 3 elements, int64 | 364.2 | 159.9 | 2.28× faster |
| integer operator.not equal | 1,024 elements, int64 | 631.6 | 277.1 | 2.28× faster |
| integer equal | 3 elements, int64 | 364.7 | 160.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,820.0 | 2,114.5 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 386.2 | 169.3 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,877.5 | 7,397.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,185.0 | 519.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,514.0 | 1,976.5 | 2.28× faster |
| integer abs | 1,024 elements, int64 | 600.0 | 262.7 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,740.0 | 1,199.5 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.5 | 623.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 853.0 | 373.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,504.5 | 1,968.5 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,244.0 | 543.5 | 2.29× faster |
| concatenate | 3 elements | 611.5 | 266.8 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 662.5 | 289.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,060.0 | 1,770.0 | 2.29× faster |
| maximum | 1,024 elements | 682.8 | 297.6 | 2.29× faster |
| integer greater | 3 elements, int64 | 366.9 | 159.9 | 2.29× faster |
| transpose | 16 × 64 | 362.1 | 157.8 | 2.29× faster |
| tan | 3 elements | 340.7 | 148.4 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 600.4 | 261.5 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,245.0 | 1,410.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 835.5 | 363.0 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,029.5 | 1,750.5 | 2.30× faster |
| Output reuse: floor | 8 × 3, float64 | 392.3 | 170.4 | 2.30× faster |
| integer less | 3 elements, int64 | 368.1 | 159.8 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 865.0 | 375.5 | 2.30× faster |
| integer operator.subtract | 3 elements, int64 | 390.2 | 169.3 | 2.30× faster |
| minimum | 3 elements | 381.0 | 165.3 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,784.0 | 7,715.5 | 2.30× faster |
| isinf | 3 elements | 405.5 | 175.9 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,997.5 | 1,733.5 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 167.1 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 366.6 | 158.9 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,387.5 | 1,900.5 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 176.0 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,666.0 | 1,153.0 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,710.5 | 1,172.0 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.0 | 550.0 | 2.31× faster |
| integer less equal | 3 elements, int64 | 368.6 | 159.2 | 2.32× faster |
| all | 1,024 elements | 2,028.4 | 875.9 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,341.5 | 5,327.0 | 2.32× faster |
| sin | 3 elements | 341.3 | 147.3 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,684.5 | 2,021.5 | 2.32× faster |
| cos | 3 elements | 342.3 | 147.6 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,689.5 | 1,158.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,438.0 | 10,947.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,974.5 | 10,741.5 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,236.5 | 531.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,739.5 | 746.5 | 2.33× faster |
| integer power | 1,024 elements, int64 | 2,354.2 | 1,009.7 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,475.9 | 11,354.2 | 2.33× faster |
| maximum | 3 elements | 380.7 | 163.1 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 393.1 | 168.4 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.5 | 592.0 | 2.34× faster |
| operator.floordiv | 3 elements | 414.9 | 177.4 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,759.5 | 3,317.5 | 2.34× faster |
| greater equal | 3 elements | 378.1 | 161.6 | 2.34× faster |
| divmod | 3 elements | 910.0 | 388.9 | 2.34× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.7 | 161.8 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 825.5 | 352.5 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,242.0 | 530.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,719.0 | 2,013.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 666.0 | 284.0 | 2.35× faster |
| equal | 3 elements | 378.3 | 161.2 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,382.0 | 10,385.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,968.0 | 10,632.5 | 2.35× faster |
| operator.right shift | 3 elements | 394.4 | 167.8 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,246.0 | 530.0 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,826.0 | 1,201.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 870.5 | 369.5 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,297.5 | 550.5 | 2.36× faster |
| Array protocol: pickle | 3 int64 elements | 4,240.4 | 1,798.2 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 699.5 | 296.5 | 2.36× faster |
| not equal | 3 elements | 377.0 | 159.8 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,233.0 | 522.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 831.5 | 352.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 827.0 | 350.0 | 2.36× faster |
| arccos | 3 elements | 336.5 | 142.4 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,612.0 | 10,408.0 | 2.36× faster |
| copy | 1,024 elements | 644.6 | 271.6 | 2.37× faster |
| Output reuse: abs | 8 × 3, float64 | 391.9 | 164.8 | 2.38× faster |
| logical and | 3 elements | 373.2 | 156.8 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,949.5 | 10,059.5 | 2.38× faster |
| reshape | 1,024 elements | 654.8 | 275.0 | 2.38× faster |
| Output reuse: invert | 8 × 3, int64 | 385.0 | 161.5 | 2.38× faster |
| greater | 3 elements | 383.3 | 160.7 | 2.39× faster |
| less | 3 elements | 380.5 | 159.4 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,675.0 | 1,539.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 895.5 | 375.0 | 2.39× faster |
| sqrt out | 8 elements | 375.3 | 157.1 | 2.39× faster |
| less equal | 3 elements | 377.5 | 158.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,829.0 | 1,184.0 | 2.39× faster |
| operator.left shift | 3 elements | 400.0 | 167.3 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 756.0 | 316.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,697.0 | 3,215.0 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 699.5 | 292.0 | 2.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.8 | 163.9 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 678.5 | 283.0 | 2.40× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.3 | 165.2 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,798.5 | 1,583.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,396.5 | 581.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 585.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,688.5 | 3,193.0 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,381.1 | 988.8 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 904.7 | 375.5 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,790.0 | 7,379.0 | 2.41× faster |
| dot | 1,024 elements | 608.0 | 252.0 | 2.41× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,333.5 | 552.5 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,216.0 | 503.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,891.0 | 9,891.5 | 2.42× faster |
| integer pow | 1,024 elements, int64 | 2,370.8 | 980.7 | 2.42× faster |
| shape | 3 elements | 202.9 | 83.9 | 2.42× faster |
| Output reuse: negative | 8 × 3, float64 | 395.5 | 163.3 | 2.42× faster |
| Output reuse: positive | 8 × 3, float64 | 392.1 | 161.5 | 2.43× faster |
| shape | 1,024 elements | 203.3 | 83.7 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,141.5 | 9,524.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,135.5 | 9,102.0 | 2.43× faster |
| integer operator.power | 3 elements, int64 | 387.9 | 159.3 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 733.0 | 301.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,381.0 | 9,181.5 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.5 | 453.5 | 2.44× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,035.5 | 835.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 616.7 | 252.8 | 2.44× faster |
| operator.xor | 3 elements | 396.6 | 162.3 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,170.5 | 3,341.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,558.5 | 9,620.0 | 2.45× faster |
| arctan | 1,024 elements | 6,199.7 | 2,531.6 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,303.5 | 1,756.5 | 2.45× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,148.7 | 468.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 734.5 | 299.0 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,392.6 | 973.8 | 2.46× faster |
| squared distance | 1,024 elements | 1,669.2 | 679.3 | 2.46× faster |
| log1p | 1,024 elements | 8,361.2 | 3,402.3 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,012.5 | 412.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,052.0 | 2,055.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,877.5 | 1,983.5 | 2.46× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.4 | 161.6 | 2.46× faster |
| nonzero | 3 elements | 521.7 | 212.1 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,300.5 | 528.5 | 2.46× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.1 | 160.7 | 2.46× faster |
| arcsin | 1,024 elements | 6,172.9 | 2,503.1 | 2.47× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,406.0 | 570.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,946.0 | 1,194.0 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,836.0 | 743.6 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,930.5 | 1,996.0 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,388.0 | 561.0 | 2.47× faster |
| where | 1,024 elements | 1,698.6 | 686.4 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.1 | 160.7 | 2.48× faster |
| logical and | 1,024 elements | 1,589.5 | 640.9 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,066.5 | 430.0 | 2.48× faster |
| in-place right shift | 1,024 elements | 1,257.5 | 507.0 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,191.5 | 479.5 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,262.5 | 508.0 | 2.49× faster |
| integer operator.bitwise or | 3 elements, int64 | 395.1 | 158.9 | 2.49× faster |
| Output reuse: isfinite | 8 × 3, float64 | 402.8 | 161.9 | 2.49× faster |
| bitwise invert | 3 elements | 333.3 | 133.9 | 2.49× faster |
| Output reuse: hypot | 8 × 3, float64 | 815.4 | 327.5 | 2.49× faster |
| isscalar | 1,024 elements | 678.3 | 272.0 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,999.5 | 2,003.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 376.2 | 150.6 | 2.50× faster |
| invert | 3 elements | 333.0 | 133.3 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,336.5 | 535.0 | 2.50× faster |
| isscalar | 3 elements | 675.8 | 270.4 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,263.5 | 505.5 | 2.50× faster |
| vstack | 1,024 elements | 2,323.0 | 929.3 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.0 | 550.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,906.0 | 1,562.0 | 2.50× faster |
| integer positive | 3 elements, int64 | 332.1 | 132.8 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,815.0 | 1,524.5 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,875.5 | 6,743.5 | 2.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,883.5 | 6,734.5 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.5 | 423.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,233.5 | 492.0 | 2.51× faster |
| bitwise not | 3 elements | 333.3 | 132.9 | 2.51× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,326.0 | 528.3 | 2.51× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,322.0 | 526.5 | 2.51× faster |
| Output reuse: vecdot | 8 × 3, float64 | 929.4 | 370.0 | 2.51× faster |
| positive | 3 elements | 334.1 | 132.8 | 2.52× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,126.4 | 845.1 | 2.52× faster |
| result type | 3 elements | 183.4 | 72.8 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.5 | 416.0 | 2.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 539.0 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,303.5 | 516.5 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,336.5 | 529.5 | 2.52× faster |
| logical not | 3 elements | 339.4 | 134.1 | 2.53× faster |
| sign | 3 elements | 341.1 | 134.7 | 2.53× faster |
| transpose | 1 × 3 | 369.5 | 145.9 | 2.53× faster |
| result type | 1,024 elements | 183.4 | 72.4 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,947.5 | 1,163.5 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,348.5 | 1,716.5 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,786.5 | 1,494.5 | 2.53× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,030.0 | 406.5 | 2.53× faster |
| around.decimals | 3 elements | 2,278.1 | 898.8 | 2.53× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,964.9 | 775.1 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,301.0 | 512.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,381.5 | 1,724.0 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,320.0 | 518.5 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,237.5 | 2,057.0 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,384.0 | 543.5 | 2.55× faster |
| unravel index | 3 elements | 803.0 | 315.2 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,249.0 | 2,057.5 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 671.0 | 263.0 | 2.55× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,307.0 | 1,296.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,942.0 | 1,543.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,051.5 | 1,194.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,221.5 | 2,043.0 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.5 | 536.0 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,100.5 | 8,250.0 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,051.5 | 411.0 | 2.56× faster |
| right shift | 1,024 elements | 721.6 | 281.9 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,046.5 | 1,189.5 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.0 | 526.5 | 2.56× faster |
| log2 | 1,024 elements | 7,374.8 | 2,878.0 | 2.56× faster |
| matmul | 1,024 elements | 878.2 | 342.6 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,035.5 | 403.5 | 2.57× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,481.1 | 577.1 | 2.57× faster |
| integer operator.not equal | 3 elements, int64 | 393.4 | 152.9 | 2.57× faster |
| integer operator.less equal | 3 elements, int64 | 396.9 | 154.2 | 2.57× faster |
| integer maximum | 3 elements, int64 | 372.4 | 144.6 | 2.58× faster |
| integer minimum | 3 elements, int64 | 371.6 | 144.2 | 2.58× faster |
| integer abs | 3 elements, int64 | 330.2 | 128.1 | 2.58× faster |
| integer operator.equal | 3 elements, int64 | 394.5 | 153.0 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.5 | 407.0 | 2.58× faster |
| interp.unordered | 3 elements | 797.9 | 309.0 | 2.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,187.5 | 9,754.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,168.5 | 452.5 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,371.5 | 1,692.0 | 2.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,658.0 | 6,447.5 | 2.58× faster |
| integer operator.greater equal | 3 elements, int64 | 394.8 | 152.8 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,304.0 | 2,052.0 | 2.58× faster |
| Output reuse: round | 8 × 3, float64 | 939.6 | 363.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,539.0 | 2,139.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,480.0 | 2,114.5 | 2.59× faster |
| integer operator.greater | 3 elements, int64 | 396.6 | 153.0 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,151.0 | 444.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,888.0 | 1,499.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,403.5 | 2,081.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,529.0 | 2,128.5 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,299.5 | 500.0 | 2.60× faster |
| integer operator.less | 3 elements, int64 | 397.5 | 152.9 | 2.60× faster |
| round.decimals | 3 elements | 2,326.8 | 894.1 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,056.0 | 1,173.5 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,757.0 | 1,442.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,241.5 | 476.5 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,181.5 | 453.0 | 2.61× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,726.0 | 7,179.5 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,997.0 | 8,430.5 | 2.61× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,356.0 | 519.5 | 2.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,898.5 | 9,537.5 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,016.0 | 8,810.5 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.5 | 415.0 | 2.61× faster |
| in-place mod | 3 elements | 914.0 | 349.5 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,112.5 | 8,453.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 409.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,623.5 | 2,148.5 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.5 | 408.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,199.5 | 8,848.0 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,014.5 | 6,487.5 | 2.62× faster |
| integer negative | 3 elements, int64 | 351.8 | 134.1 | 2.62× faster |
| integer absolute | 3 elements, int64 | 336.3 | 128.0 | 2.63× faster |
| Output reuse: sign | 512 × 3, float64 | 1,623.0 | 617.6 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.0 | 485.5 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,260.0 | 479.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,227.0 | 1,225.0 | 2.63× faster |
| interp | 3 elements | 801.0 | 303.8 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,309.0 | 496.0 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.0 | 401.5 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,031.0 | 390.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,259.5 | 476.5 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,622.0 | 2,125.0 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 694.5 | 262.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,218.0 | 1,215.5 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,914.0 | 2,611.5 | 2.65× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,223.8 | 3,482.7 | 2.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,803.2 | 4,066.3 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,729.5 | 1,403.5 | 2.66× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,244.6 | 4,598.4 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,495.0 | 1,686.5 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,006.3 | 377.5 | 2.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,824.6 | 4,810.2 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.5 | 398.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,315.5 | 492.0 | 2.67× faster |
| squared length | 1,024 elements | 663.7 | 248.1 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 408.5 | 2.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,058.0 | 2,625.0 | 2.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,412.0 | 525.0 | 2.69× faster |
| array equal | 1,024 elements | 1,553.0 | 577.1 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,638.5 | 4,676.5 | 2.70× faster |
| reshape | 3 elements | 685.0 | 253.1 | 2.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,959.5 | 724.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,774.0 | 2,870.5 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.5 | 435.5 | 2.71× faster |
| linspace: dtype=bool | 512 samples | 5,934.5 | 2,187.9 | 2.71× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,932.5 | 6,977.0 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,545.5 | 6,824.0 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.5 | 443.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,244.0 | 1,188.0 | 2.73× faster |
| argwhere | 1,024 elements | 5,113.2 | 1,871.1 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,260.5 | 461.0 | 2.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,413.7 | 516.8 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,225.5 | 1,543.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,361.0 | 1,227.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,293.5 | 472.0 | 2.74× faster |
| count nonzero | 3 elements | 268.6 | 97.8 | 2.75× faster |
| array equiv | 1,024 elements | 1,893.5 | 689.3 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,737.0 | 4,636.5 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 441.0 | 2.75× faster |
| sqrt | 3 elements | 327.0 | 118.8 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,507.0 | 1,637.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.0 | 428.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,265.0 | 2,274.5 | 2.75× faster |
| arccos | 1,024 elements | 6,321.1 | 2,288.0 | 2.76× faster |
| linspace: dtype=float64 | 512 samples | 5,417.4 | 1,960.3 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,296.5 | 2,277.0 | 2.77× faster |
| where(condition): 2d | 512 × 2 | 5,450.6 | 1,970.8 | 2.77× faster |
| integer true divide | 3 elements, int64 | 823.1 | 297.4 | 2.77× faster |
| argmin | 1,024 elements | 1,144.6 | 412.3 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,359.0 | 489.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,122.5 | 2,203.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,712.0 | 2,771.5 | 2.78× faster |
| isposinf | 1,024 elements | 2,235.0 | 802.7 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.5 | 377.0 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,973.5 | 1,067.0 | 2.79× faster |
| Arguments: unique equal nan | 512 elements | 10,620.9 | 3,806.5 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,290.0 | 1,536.0 | 2.79× faster |
| frombuffer.offset | 3 elements | 487.4 | 174.4 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,287.5 | 1,533.5 | 2.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 741.0 | 265.0 | 2.80× faster |
| column stack | 3 elements | 1,598.3 | 571.5 | 2.80× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,498.2 | 3,395.0 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 353.4 | 126.3 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.5 | 386.5 | 2.80× faster |
| linspace: dtype=int64 | 512 samples | 6,813.4 | 2,432.6 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,311.5 | 1,537.5 | 2.80× faster |
| frombuffer.offset | 1,024 elements | 488.6 | 174.2 | 2.80× faster |
| negative | 3 elements | 343.6 | 122.5 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,117.0 | 6,814.0 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 352.1 | 125.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,437.0 | 2,293.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,448.5 | 2,294.5 | 2.81× faster |
| ones | 1,024 elements | 1,070.3 | 380.8 | 2.81× faster |
| fliplr | 1,024 elements | 347.3 | 123.5 | 2.81× faster |
| integer divide | 3 elements, int64 | 834.4 | 296.6 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,190.0 | 423.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,476.0 | 1,590.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,248.5 | 1,153.5 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 342.3 | 121.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 804.2 | 285.1 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 125.4 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 354.3 | 125.5 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,504.0 | 1,592.5 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 342.5 | 121.0 | 2.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,161.5 | 3,235.7 | 2.83× faster |
| diag | 3 elements | 1,012.1 | 357.0 | 2.84× faster |
| ix  | 1,024 elements | 1,854.3 | 653.5 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,349.5 | 1,532.5 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,160.0 | 1,465.5 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.0 | 441.5 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.5 | 418.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,216.5 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 388.0 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,523.5 | 1,588.5 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,510.5 | 1,583.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.0 | 414.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,337.5 | 469.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,303.0 | 456.0 | 2.86× faster |
| operator.right shift | 1,024 elements | 790.8 | 276.7 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.0 | 370.5 | 2.86× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,615.0 | 5,456.5 | 2.86× faster |
| abs | 3 elements | 343.0 | 119.7 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 428.0 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,289.5 | 449.5 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,254.5 | 437.0 | 2.87× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,853.4 | 645.2 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,998.5 | 1,043.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,385.0 | 1,523.0 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.0 | 418.5 | 2.88× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,180.8 | 756.9 | 2.88× faster |
| absolute | 3 elements | 342.9 | 119.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,657.0 | 1,267.0 | 2.89× faster |
| random.randint | 1,024 elements | 11,773.9 | 4,078.9 | 2.89× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,503.3 | 520.2 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.5 | 444.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,513.0 | 1,213.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 1,515.5 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,208.0 | 416.1 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.5 | 1,519.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,652.5 | 1,257.5 | 2.90× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,581.5 | 1,233.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,229.0 | 1,452.5 | 2.91× faster |
| left shift | 1,024 elements | 669.8 | 229.9 | 2.91× faster |
| vstack | 3 elements | 1,782.7 | 611.6 | 2.91× faster |
| integer positive | 1,024 elements, int64 | 574.3 | 196.6 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,742.0 | 1,279.5 | 2.92× faster |
| vecdot | 1,024 elements | 813.1 | 277.7 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,385.5 | 1,497.5 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 441.5 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,543.5 | 1,890.5 | 2.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,761.5 | 6,055.0 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.5 | 437.5 | 2.93× faster |
| fliplr | 3 elements | 355.0 | 120.9 | 2.94× faster |
| ptp | 1,024 elements | 2,413.1 | 821.7 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,169.1 | 738.3 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,221.0 | 1,436.5 | 2.94× faster |
| integer operator.negative | 3 elements, int64 | 372.6 | 126.6 | 2.94× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,634.0 | 1,234.5 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,781.0 | 6,032.5 | 2.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 992.2 | 336.1 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.5 | 436.0 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 356.0 | 120.5 | 2.95× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,284.5 | 434.5 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,565.0 | 1,543.5 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,676.5 | 1,242.5 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,859.9 | 5,020.9 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,621.0 | 1,222.5 | 2.96× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,822.0 | 5,002.5 | 2.96× faster |
| integer operator.true divide | 3 elements, int64 | 839.5 | 283.3 | 2.96× faster |
| expm1 | 1,024 elements | 7,420.7 | 2,504.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,334.0 | 1,795.5 | 2.97× faster |
| Arguments: take clip | 8 × 3, float64 | 981.1 | 330.2 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,257.5 | 423.0 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,308.5 | 440.0 | 2.97× faster |
| linspace: retstep=True | 512 samples | 5,045.3 | 1,696.2 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,284.5 | 431.5 | 2.98× faster |
| inner | 1,024 elements | 873.8 | 293.3 | 2.98× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,615.0 | 5,239.0 | 2.98× faster |
| broadcast arrays | 1,024 elements | 1,055.4 | 353.8 | 2.98× faster |
| integer operator.positive | 1,024 elements, int64 | 593.7 | 199.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 438.5 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,733.5 | 1,249.5 | 2.99× faster |
| broadcast arrays | 3 elements | 1,060.5 | 353.9 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,712.0 | 1,237.0 | 3.00× faster |
| flatnonzero | 3 elements | 897.3 | 298.9 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,674.0 | 1,223.5 | 3.00× faster |
| in-place floor divide | 3 elements | 922.5 | 307.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 600.3 | 199.6 | 3.01× faster |
| random.rand | 3 elements | 527.3 | 175.3 | 3.01× faster |
| diag | 32 elements | 1,350.5 | 448.0 | 3.01× faster |
| ix  | 3 elements | 1,864.7 | 617.8 | 3.02× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,343.5 | 1,770.0 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,154.6 | 713.6 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,733.0 | 1,235.0 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,854.8 | 613.1 | 3.03× faster |
| isneginf | 1,024 elements | 1,781.7 | 588.5 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,866.5 | 1,277.0 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,352.5 | 1,435.0 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,342.0 | 1,760.5 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 431.0 | 3.04× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,646.9 | 4,485.0 | 3.04× faster |
| operator.divmod | 1,024 elements | 10,067.2 | 3,303.3 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.5 | 421.5 | 3.05× faster |
| bool | scalar 1,024 | 255.4 | 83.7 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,274.0 | 417.0 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,509.0 | 7,040.0 | 3.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,632.0 | 8,707.7 | 3.06× faster |
| Arguments: index range | 512 × 3, float64 | 26,823.7 | 8,769.6 | 3.06× faster |
| integer divmod | 1,024 elements, int64 | 10,031.7 | 3,277.2 | 3.06× faster |
| bool | scalar 3 | 255.7 | 83.3 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,810.0 | 1,240.0 | 3.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,502.7 | 813.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,624.5 | 1,501.0 | 3.08× faster |
| array equiv | 3 elements | 1,517.5 | 492.3 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,425.0 | 1,430.5 | 3.09× faster |
| eye | 2 × 2 | 1,030.7 | 333.2 | 3.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,766.0 | 1,216.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,958.0 | 1,600.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,327.5 | 428.5 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,664.5 | 6,985.5 | 3.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,851.8 | 596.3 | 3.11× faster |
| operator.left shift | 1,024 elements | 695.5 | 223.9 | 3.11× faster |
| integer floor divide | 1,024 elements, int64 | 8,306.5 | 2,673.9 | 3.11× faster |
| operator.floordiv | 1,024 elements | 8,298.9 | 2,667.7 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,879.0 | 1,567.0 | 3.11× faster |
| moveaxis | 1 × 3 | 2,070.2 | 664.6 | 3.11× faster |
| operator.matmul | 1,024 elements | 927.9 | 297.6 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,909.5 | 1,252.0 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,464.0 | 6,873.5 | 3.12× faster |
| array equal | 3 elements | 1,226.0 | 392.5 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,896.0 | 7,007.0 | 3.12× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,889.0 | 4,759.0 | 3.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,522.0 | 1,125.5 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,812.0 | 1,537.5 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,005.0 | 321.0 | 3.13× faster |
| diff | 3 elements | 1,647.0 | 525.3 | 3.14× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,351.5 | 431.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,692.5 | 1,494.5 | 3.14× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,347.0 | 429.0 | 3.14× faster |
| Arguments: searchsorted right | 512 elements | 942.5 | 300.1 | 3.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,743.0 | 873.3 | 3.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.5 | 1,418.0 | 3.14× faster |
| stack | 1,024 elements | 2,581.4 | 821.5 | 3.14× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 779.5 | 248.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,695.5 | 1,175.0 | 3.15× faster |
| moveaxis | 16 × 64 | 2,073.3 | 659.1 | 3.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,704.5 | 1,176.5 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,296.5 | 411.5 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,901.5 | 1,237.0 | 3.15× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,033.5 | 644.5 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 1,399.5 | 3.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,911.0 | 1,239.0 | 3.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,762.7 | 874.8 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,152.0 | 5,735.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,174.5 | 5,741.5 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,000.5 | 316.0 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 669.0 | 211.1 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,819.0 | 1,205.0 | 3.17× faster |
| Array method: prod | 3 elements | 652.1 | 205.5 | 3.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,464.6 | 459.5 | 3.19× faster |
| 3D vector negation | pre-existing rows | 363.6 | 113.7 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,285.5 | 401.5 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 667.0 | 208.2 | 3.20× faster |
| distance | 1,024 elements | 2,341.8 | 730.3 | 3.21× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,416.5 | 441.5 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 405.0 | 3.21× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,781.2 | 553.9 | 3.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 674.1 | 209.6 | 3.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,472.6 | 457.3 | 3.22× faster |
| 2D vector negation | pre-existing rows | 362.4 | 112.5 | 3.22× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,913.1 | 2,143.2 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,909.5 | 1,212.0 | 3.23× faster |
| trace | 32 × 32 | 1,038.6 | 321.5 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,175.5 | 1,911.0 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,121.5 | 347.0 | 3.23× faster |
| full like | 1,024 elements | 1,114.8 | 344.5 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,973.0 | 1,536.5 | 3.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,329.0 | 410.5 | 3.24× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 659.7 | 203.7 | 3.24× faster |
| full | 1,024 elements | 979.8 | 302.4 | 3.24× faster |
| log10 | 1,024 elements | 9,338.3 | 2,880.3 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,831.5 | 1,181.0 | 3.24× faster |
| Output reuse: minimum | 8 × 3, float64 | 660.8 | 203.5 | 3.25× faster |
| nanmax | 1,024 elements, finite/NaN | 2,906.4 | 893.0 | 3.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,492.0 | 458.3 | 3.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,342.8 | 718.8 | 3.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,867.9 | 572.2 | 3.26× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,144.5 | 1,882.0 | 3.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,983.8 | 913.4 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,962.5 | 1,212.0 | 3.27× faster |
| Output reuse: fmax | 8 × 3, float64 | 661.5 | 202.2 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,113.0 | 1,256.0 | 3.27× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,282.5 | 5,884.0 | 3.28× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,224.5 | 373.5 | 3.28× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.5 | 113.6 | 3.28× faster |
| Output reuse: maximum | 8 × 3, float64 | 659.2 | 200.3 | 3.29× faster |
| in-place left shift | 1,024 elements | 1,141.5 | 346.5 | 3.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 877.6 | 265.1 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,553.5 | 1,374.5 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,296.0 | 3,409.5 | 3.31× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,561.6 | 3,489.0 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,705.7 | 514.2 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,111.4 | 937.5 | 3.32× faster |
| Array method: sum | 1,024 elements | 804.0 | 242.0 | 3.32× faster |
| cumsum | 1,024 elements | 3,877.0 | 1,166.9 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,544.1 | 1,063.3 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,138.0 | 1,240.5 | 3.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,639.2 | 4,082.1 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,842.0 | 1,149.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,015.5 | 3,587.0 | 3.35× faster |
| ones like | 1,024 elements | 1,397.2 | 416.6 | 3.35× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.5 | 417.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,042.5 | 3,583.0 | 3.36× faster |
| Output reuse: stack | 8 × 3, float64 | 2,245.8 | 667.5 | 3.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,847.6 | 548.9 | 3.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,457.0 | 1,322.5 | 3.37× faster |
| Array protocol: iter | 1,024 int64 elements | 28,966.6 | 8,585.8 | 3.37× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,179.5 | 349.5 | 3.37× faster |
| in-place power | 3 elements | 496.5 | 147.0 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,592.0 | 1,062.4 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 638.0 | 188.3 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,246.5 | 3,314.0 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,184.5 | 349.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,733.0 | 1,097.5 | 3.40× faster |
| eye | 32 × 32 | 1,444.6 | 424.4 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,560.0 | 1,336.0 | 3.41× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,066.5 | 6,170.0 | 3.41× faster |
| in-place bitwise or | 1,024 elements | 1,130.0 | 330.0 | 3.42× faster |
| in-place bitwise xor | 1,024 elements | 1,138.0 | 332.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 2,096.7 | 611.5 | 3.43× faster |
| trace | 1 × 3 | 1,032.2 | 301.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,230.5 | 3,272.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,581.0 | 1,334.0 | 3.43× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,576.0 | 5,700.0 | 3.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,123.4 | 908.0 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 901.4 | 261.9 | 3.44× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,390.9 | 403.9 | 3.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,918.0 | 1,428.0 | 3.44× faster |
| cross | 1,024 × 3 | 22,249.0 | 6,422.0 | 3.46× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,401.4 | 404.5 | 3.46× faster |
| Array method: any | 3 elements | 1,137.5 | 327.9 | 3.47× faster |
| rollaxis | 16 × 64 | 616.8 | 177.8 | 3.47× faster |
| take | 3 elements | 860.6 | 247.3 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,143.0 | 1,765.0 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.0 | 290.1 | 3.48× faster |
| rollaxis | 1 × 3 | 620.5 | 178.2 | 3.48× faster |
| nanmin | 1,024 elements, finite/NaN | 2,845.9 | 815.8 | 3.49× faster |
| Output reuse: equal | 8 × 3, float64 | 643.8 | 184.4 | 3.49× faster |
| Array method: max | 3 elements | 565.1 | 161.8 | 3.49× faster |
| Output reuse: not equal | 8 × 3, float64 | 643.4 | 184.2 | 3.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,881.0 | 538.3 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,338.5 | 3,525.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,389.0 | 3,251.5 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 645.6 | 184.2 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,576.8 | 1,019.1 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,280.5 | 3,212.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,420.0 | 3,533.5 | 3.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,067.5 | 5,412.5 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,264.0 | 3,192.0 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,830.5 | 5,616.0 | 3.53× faster |
| Output reuse: cos | 512 × 3, float64 | 10,656.9 | 3,016.1 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,540.0 | 1,284.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,675.5 | 1,321.5 | 3.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,155.9 | 608.9 | 3.54× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,398.0 | 394.5 | 3.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,543.5 | 7,767.0 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,511.0 | 6,064.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,222.0 | 1,752.5 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,603.0 | 3,268.0 | 3.55× faster |
| intp | scalar 3 | 289.5 | 81.5 | 3.55× faster |
| in-place bitwise and | 1,024 elements | 1,167.0 | 328.5 | 3.55× faster |
| Array method: min | 3 elements | 573.6 | 161.4 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,571.5 | 5,507.0 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 647.6 | 182.1 | 3.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 643.1 | 180.5 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,164.7 | 887.4 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,496.5 | 3,222.5 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,588.1 | 445.1 | 3.57× faster |
| sin | 1,024 elements | 6,781.3 | 1,900.3 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,455.5 | 1,248.5 | 3.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,894.8 | 530.4 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,189.0 | 1,731.0 | 3.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,366.0 | 1,780.0 | 3.58× faster |
| int64 | scalar 3 | 289.5 | 80.9 | 3.58× faster |
| Output reuse: greater | 8 × 3, float64 | 655.4 | 183.1 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,832.0 | 3,023.5 | 3.58× faster |
| hstack | 1,024 elements | 1,878.8 | 523.3 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,591.0 | 3,228.0 | 3.59× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,411.0 | 392.4 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,155.0 | 599.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,185.5 | 3,108.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,487.0 | 690.5 | 3.60× faster |
| sin out | 512 elements | 4,035.6 | 1,120.3 | 3.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,937.0 | 6,075.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,516.0 | 1,250.0 | 3.61× faster |
| Arguments: fromiter count | 512 Python integers | 10,204.8 | 2,824.4 | 3.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,535.5 | 1,254.5 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,652.0 | 2,946.0 | 3.62× faster |
| linspace: endpoint=False | 512 samples | 4,578.4 | 1,264.2 | 3.62× faster |
| ravel multi index | 3 elements | 950.8 | 262.1 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,592.5 | 1,540.0 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,595.0 | 1,539.5 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,511.0 | 1,240.5 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,532.0 | 1,520.0 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.0 | 1,243.5 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.5 | 1,243.5 | 3.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,914.0 | 1,345.0 | 3.65× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,172.0 | 320.7 | 3.65× faster |
| outer | 1,024 elements | 11,345.9 | 3,103.3 | 3.66× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,543.7 | 421.5 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,517.0 | 1,233.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,055.5 | 3,557.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,591.5 | 2,884.0 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,036.0 | 1,097.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,435.0 | 2,836.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,870.0 | 2,953.5 | 3.68× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,581.0 | 1,516.0 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,649.5 | 1,262.5 | 3.68× faster |
| amin | 1,024 elements | 1,444.7 | 391.6 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,467.5 | 1,210.0 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,295.0 | 350.5 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,581.0 | 1,239.5 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,096.5 | 3,536.5 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 812.8 | 219.4 | 3.70× faster |
| expand dims | 3 elements | 1,244.2 | 335.8 | 3.71× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,188.1 | 320.0 | 3.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 1,224.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,632.0 | 1,246.0 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,799.5 | 5,858.0 | 3.72× faster |
| cos | 1,024 elements | 7,603.1 | 2,041.1 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,407.9 | 645.7 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,841.5 | 1,027.0 | 3.74× faster |
| Output reuse: sin | 512 × 3, float64 | 10,349.7 | 2,763.2 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,161.0 | 3,509.5 | 3.75× faster |
| intp | scalar 1,024 | 305.7 | 81.5 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,695.6 | 2,579.9 | 3.76× faster |
| int64 | scalar 1,024 | 305.9 | 81.3 | 3.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,597.5 | 1,220.0 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,955.5 | 1,313.5 | 3.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,742.5 | 5,230.0 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 818.2 | 216.3 | 3.78× faster |
| stack | 3 elements | 1,836.4 | 485.0 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,891.5 | 1,027.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,608.5 | 2,796.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 844.7 | 222.6 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,217.0 | 3,483.0 | 3.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,189.5 | 576.0 | 3.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,653.7 | 958.9 | 3.81× faster |
| fromiter | 1,024 elements | 19,945.4 | 5,233.0 | 3.81× faster |
| Arguments: searchsorted right | 8 elements | 911.4 | 238.8 | 3.82× faster |
| Output reuse: sum | 512 × 3, float64 | 8,997.1 | 2,349.8 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,499.5 | 391.5 | 3.83× faster |
| 2D vector addition | indexed row, tuple as left operand | 853.5 | 222.8 | 3.83× faster |
| Output reuse: tan | 512 × 3, float64 | 11,132.4 | 2,903.6 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,663.5 | 1,475.0 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,238.5 | 322.5 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 855.1 | 222.6 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,414.5 | 3,231.0 | 3.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 848.5 | 220.8 | 3.84× faster |
| linalg.norm | 1,024 elements | 1,193.6 | 310.5 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,076.5 | 540.0 | 3.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,534.5 | 1,438.5 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,066.5 | 1,054.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 851.6 | 219.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,512.0 | 3,217.0 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 859.2 | 220.5 | 3.90× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,318.0 | 338.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,436.0 | 3,186.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 874.2 | 223.6 | 3.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,331.5 | 595.5 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 847.1 | 216.3 | 3.92× faster |
| degrees | 1,024 elements | 1,727.3 | 440.4 | 3.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,322.5 | 591.5 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,233.5 | 1,587.0 | 3.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 882.3 | 224.4 | 3.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,218.0 | 563.5 | 3.94× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,352.0 | 597.0 | 3.94× faster |
| rad2deg | 1,024 elements | 1,734.2 | 439.7 | 3.94× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,385.5 | 604.5 | 3.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,366.5 | 599.0 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,999.0 | 1,264.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,474.5 | 1,637.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 839.8 | 212.3 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 861.4 | 217.7 | 3.96× faster |
| full like | 3 elements | 845.4 | 213.6 | 3.96× faster |
| identity | 2 × 2 | 1,421.0 | 359.0 | 3.96× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,154.5 | 543.5 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 886.3 | 223.4 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,159.0 | 292.0 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,084.0 | 522.5 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,442.0 | 3,118.0 | 3.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 881.6 | 220.9 | 3.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,635.5 | 1,412.0 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,862.5 | 1,467.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,403.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,693.5 | 1,421.0 | 4.01× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,862.5 | 1,213.0 | 4.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,010.0 | 1,247.0 | 4.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,215.5 | 551.0 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,155.1 | 287.2 | 4.02× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,161.4 | 288.6 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 877.8 | 217.9 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,649.5 | 1,649.5 | 4.03× faster |
| Array protocol: iter | 3 int64 elements | 572.5 | 141.8 | 4.04× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,419.0 | 599.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,068.5 | 1,747.5 | 4.04× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,258.0 | 558.0 | 4.05× faster |
| expand dims | 1,024 elements | 1,310.2 | 323.7 | 4.05× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,364.0 | 583.0 | 4.05× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,290.0 | 564.5 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,161.0 | 532.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,306.0 | 1,798.0 | 4.06× faster |
| tan | 1,024 elements | 8,140.3 | 2,003.1 | 4.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 742.7 | 182.4 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,119.1 | 274.5 | 4.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,492.0 | 611.0 | 4.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,329.0 | 571.0 | 4.08× faster |
| broadcast shapes | 3 elements | 1,120.3 | 274.1 | 4.09× faster |
| clip | 1,024 elements | 2,290.1 | 560.2 | 4.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,284.0 | 314.0 | 4.09× faster |
| bincount | 1,024 elements | 1,285.3 | 314.3 | 4.09× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,258.5 | 551.5 | 4.10× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,317.0 | 321.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,402.5 | 585.5 | 4.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,429.5 | 592.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,265.5 | 552.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,353.0 | 573.0 | 4.11× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 782.0 | 190.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,235.0 | 543.0 | 4.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,837.7 | 689.0 | 4.12× faster |
| Output reuse: std | 512 × 3, float64 | 28,894.3 | 7,015.1 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,426.5 | 589.0 | 4.12× faster |
| identity | 32 × 32 | 1,860.5 | 451.6 | 4.12× faster |
| unique: return index | 512 elements | 14,411.9 | 3,484.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,240.5 | 541.5 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,288.0 | 552.5 | 4.14× faster |
| positive | 1,024 elements | 804.9 | 194.3 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,308.0 | 557.0 | 4.14× faster |
| broadcast to | 3 elements | 2,027.3 | 488.5 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,152.5 | 518.5 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,226.0 | 536.0 | 4.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,215.5 | 532.5 | 4.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,086.0 | 497.0 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,283.5 | 544.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,409.0 | 572.5 | 4.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,509.0 | 594.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,320.0 | 549.5 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,916.5 | 1,401.0 | 4.22× faster |
| full | 3 elements | 717.8 | 169.8 | 4.23× faster |
| where | 3 elements | 777.7 | 183.8 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,210.5 | 521.5 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,265.5 | 534.0 | 4.24× faster |
| fabs | 1,024 elements | 1,756.9 | 413.5 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,182.5 | 513.5 | 4.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 754.9 | 177.6 | 4.25× faster |
| around | 1,024 elements | 1,363.9 | 320.4 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,038.5 | 477.0 | 4.27× faster |
| amax | 1,024 elements | 1,481.3 | 346.4 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,311.5 | 538.5 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,680.4 | 623.8 | 4.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,366.0 | 550.5 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,670.5 | 6,432.5 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,243.5 | 6,316.5 | 4.31× faster |
| meshgrid | two 32-element vectors | 11,470.9 | 2,658.1 | 4.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,258.0 | 522.5 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,122.0 | 259.5 | 4.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,261.7 | 6,762.8 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,515.5 | 581.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,246.5 | 1,210.0 | 4.34× faster |
| round | 1,024 elements | 1,231.1 | 283.9 | 4.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,850.9 | 2,961.6 | 4.34× faster |
| broadcast to | 1,024 elements | 2,021.8 | 465.9 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,430.5 | 559.5 | 4.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,426.5 | 557.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,219.5 | 509.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,251.5 | 516.0 | 4.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,748.5 | 629.9 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,382.5 | 545.0 | 4.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.3 | 753.9 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,242.5 | 1,197.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,296.5 | 524.0 | 4.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,091.5 | 249.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,682.5 | 840.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,099.5 | 1,162.5 | 4.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,414.1 | 778.0 | 4.39× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,113.0 | 253.5 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,338.0 | 532.5 | 4.39× faster |
| repeat | 3 elements | 876.8 | 199.6 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,337.0 | 532.0 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,339.0 | 531.5 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,116.0 | 253.5 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,378.0 | 313.0 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,255.5 | 285.0 | 4.41× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,256.7 | 6,639.1 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,189.5 | 1,177.0 | 4.41× faster |
| Arguments: std correction | 512 × 3, float64 | 29,089.9 | 6,593.0 | 4.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,739.0 | 394.1 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,233.0 | 506.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,145.5 | 486.0 | 4.41× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,409.0 | 545.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,328.0 | 527.0 | 4.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 547.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,188.5 | 1,173.5 | 4.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,412.0 | 545.5 | 4.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 669.4 | 151.3 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,407.0 | 544.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,388.0 | 539.5 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,434.0 | 549.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,266.0 | 511.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,218.5 | 500.5 | 4.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,825.9 | 411.1 | 4.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 891.0 | 200.5 | 4.44× faster |
| Output reuse: var | 512 × 3, float64 | 27,896.1 | 6,273.3 | 4.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,368.5 | 532.0 | 4.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,452.0 | 550.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,171.5 | 487.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,209.5 | 1,168.0 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,270.5 | 509.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,098.5 | 1,142.5 | 4.46× faster |
| Array method: any | 1,024 elements | 1,462.5 | 327.7 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,545.0 | 570.0 | 4.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,113.6 | 2,711.4 | 4.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,703.0 | 1,052.5 | 4.47× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,233.5 | 499.0 | 4.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,864.0 | 863.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,299.5 | 1,183.5 | 4.48× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 671.3 | 149.7 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,295.0 | 288.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,361.5 | 526.0 | 4.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,068.5 | 905.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,111.5 | 247.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,348.5 | 299.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,125.5 | 1,137.5 | 4.51× faster |
| 2D vector addition | existing row, tuple as right operand | 671.1 | 148.9 | 4.51× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,862.7 | 412.9 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,329.5 | 1,181.0 | 4.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 676.0 | 149.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,367.5 | 523.5 | 4.52× faster |
| determinant | 32 × 32 | 9,610.5 | 2,124.3 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,564.0 | 566.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,311.5 | 510.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,295.0 | 1,387.5 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,605.0 | 1,014.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,486.0 | 547.5 | 4.54× faster |
| linalg.det | 32 × 32 | 9,608.9 | 2,114.7 | 4.54× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.5 | 528.0 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,493.0 | 548.0 | 4.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,333.0 | 731.9 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,419.0 | 531.0 | 4.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,614.0 | 791.5 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,215.5 | 485.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,447.5 | 535.5 | 4.57× faster |
| interp | 1,024 elements | 7,382.7 | 1,614.4 | 4.57× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 924.4 | 202.1 | 4.57× faster |
| 2D vector addition | existing row, tuple as left operand | 696.4 | 152.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,353.5 | 513.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,448.0 | 533.5 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,233.0 | 486.5 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,161.5 | 253.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,283.0 | 1,150.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,498.5 | 1,194.0 | 4.61× faster |
| vecdot | 3 elements | 707.5 | 153.3 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,385.5 | 516.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,309.5 | 500.0 | 4.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.0 | 145.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,021.0 | 1,086.5 | 4.62× faster |
| sinh | 1,024 elements | 13,887.3 | 2,999.0 | 4.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,897.0 | 841.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,493.0 | 538.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,257.0 | 485.0 | 4.65× faster |
| Arguments: var correction | 512 × 3, float64 | 28,181.7 | 6,053.9 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,447.5 | 525.5 | 4.66× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,218.5 | 261.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,329.0 | 1,143.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,456.0 | 1,384.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,076.0 | 1,087.0 | 4.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,380.1 | 6,067.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,236.5 | 478.0 | 4.68× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,270.5 | 271.5 | 4.68× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,355.0 | 502.5 | 4.69× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,455.6 | 2,017.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,248.5 | 479.5 | 4.69× faster |
| 3D vector addition | existing row, tuple as right operand | 704.4 | 150.2 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,130.5 | 241.0 | 4.69× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,223.3 | 6,011.0 | 4.70× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 710.5 | 151.1 | 4.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 707.7 | 150.5 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,139.0 | 242.0 | 4.71× faster |
| Output reuse: radians | 512 × 3, float64 | 2,411.3 | 511.3 | 4.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,391.0 | 506.5 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 689.6 | 146.0 | 4.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,984.0 | 1,054.9 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,099.5 | 232.5 | 4.73× faster |
| 3D vector addition | existing row, tuple as left operand | 728.7 | 153.5 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,365.5 | 498.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 681.7 | 143.1 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,189.0 | 1,088.0 | 4.77× faster |
| matmul | 3 elements | 770.0 | 161.2 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,064.0 | 1,059.5 | 4.78× faster |
| Output reuse: mean | 512 × 3, float64 | 11,276.9 | 2,359.2 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,361.1 | 701.9 | 4.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,044.4 | 1,468.4 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,074.0 | 1,055.5 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,932.0 | 1,025.5 | 4.81× faster |
| interp.unordered | 1,024 elements | 61,804.7 | 12,832.2 | 4.82× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,253.5 | 467.5 | 4.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 704.9 | 146.2 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,424.0 | 502.5 | 4.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,681.1 | 555.6 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,192.0 | 454.0 | 4.83× faster |
| count nonzero | 1,024 elements | 785.1 | 162.6 | 4.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,330.0 | 275.0 | 4.84× faster |
| outer | 3 elements | 1,693.5 | 349.3 | 4.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,845.0 | 790.6 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 742.4 | 152.4 | 4.87× faster |
| array split | 1,024 elements | 5,708.6 | 1,171.8 | 4.87× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 924.5 | 189.5 | 4.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,414.0 | 494.5 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,524.0 | 516.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,522.5 | 516.0 | 4.89× faster |
| split | 1,024 elements | 6,154.6 | 1,258.6 | 4.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,034.2 | 824.5 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,501.5 | 511.0 | 4.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,283.0 | 873.5 | 4.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,984.7 | 1,016.6 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,291.0 | 467.0 | 4.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,180.0 | 5,124.3 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 723.7 | 147.1 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,438.0 | 495.5 | 4.92× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 910.5 | 185.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 713.2 | 144.5 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,332.5 | 471.5 | 4.95× faster |
| nonzero | 1,024 elements | 2,913.9 | 588.8 | 4.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,302.7 | 263.2 | 4.95× faster |
| flatnonzero | 1,024 elements | 3,387.1 | 684.0 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,381.0 | 480.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,417.5 | 487.0 | 4.96× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,132.3 | 428.2 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,570.0 | 516.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,414.5 | 483.5 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 925.0 | 185.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,554.5 | 510.0 | 5.01× faster |
| prod | 1,024 elements | 2,347.6 | 467.6 | 5.02× faster |
| deg2rad | 1,024 elements | 1,728.6 | 343.7 | 5.03× faster |
| array split | 3 elements | 4,925.4 | 979.2 | 5.03× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,250.5 | 1,836.9 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,375.5 | 471.5 | 5.04× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,329.5 | 462.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,734.5 | 938.0 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,588.0 | 510.5 | 5.07× faster |
| split | 3 elements | 5,508.5 | 1,074.0 | 5.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,707.3 | 1,695.3 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,467.5 | 480.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,288.5 | 445.0 | 5.14× faster |
| Array method: mean | 1,024 elements | 2,347.2 | 455.9 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,847.5 | 1,134.0 | 5.16× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,001.5 | 194.0 | 5.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,911.5 | 1,144.0 | 5.17× faster |
| meshgrid | two 3-element vectors | 10,191.1 | 1,971.7 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,349.5 | 454.5 | 5.17× faster |
| zeros like: dtype=bool | 8 elements | 1,051.1 | 202.9 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,312.5 | 445.5 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,954.5 | 1,144.5 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,232.5 | 427.5 | 5.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,693.0 | 897.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,833.0 | 921.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,270.5 | 432.5 | 5.25× faster |
| radians | 1,024 elements | 1,732.7 | 328.9 | 5.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,428.1 | 1,408.6 | 5.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,702.5 | 891.5 | 5.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,159.5 | 7,803.0 | 5.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,898.5 | 1,117.5 | 5.28× faster |
| searchsorted | 3 elements | 874.0 | 165.5 | 5.28× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,955.1 | 748.7 | 5.28× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,625.4 | 493.7 | 5.32× faster |
| arctan2 | 1,024 elements | 16,625.8 | 3,125.6 | 5.32× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 990.0 | 186.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 452.5 | 5.34× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,336.0 | 437.0 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 29,201.2 | 5,455.4 | 5.35× faster |
| integer operator.matmul | 3 elements, int64 | 752.4 | 140.1 | 5.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,303.0 | 427.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,293.0 | 423.5 | 5.41× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,313.8 | 980.1 | 5.42× faster |
| array | 1,024 elements | 30,258.2 | 5,574.7 | 5.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,450.0 | 450.0 | 5.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,303.5 | 423.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,294.0 | 420.5 | 5.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,732.5 | 866.0 | 5.46× faster |
| zeros like: dtype=float | 8 elements | 1,049.2 | 191.7 | 5.47× faster |
| Array method: all | 3 elements | 954.9 | 174.4 | 5.48× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,297.0 | 419.5 | 5.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,462.0 | 449.5 | 5.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,796.5 | 875.5 | 5.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,315.0 | 421.0 | 5.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,307.0 | 4,767.0 | 5.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,182.5 | 4,740.0 | 5.52× faster |
| zeros like: dtype=int | 8 elements | 1,048.8 | 189.7 | 5.53× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,312.5 | 418.0 | 5.53× faster |
| around | 3 elements | 969.7 | 174.5 | 5.56× faster |
| zeros like: dtype=bool | 512 elements | 1,125.3 | 202.1 | 5.57× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,784.0 | 7,307.5 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,505.0 | 448.0 | 5.59× faster |
| argsort | 3 elements, non-monotonic | 1,138.9 | 203.5 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,485.0 | 444.0 | 5.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,161.3 | 564.3 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,239.5 | 399.0 | 5.61× faster |
| Arguments: interp period | 8 elements | 9,334.1 | 1,663.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,638.5 | 825.5 | 5.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,518.0 | 447.5 | 5.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,242.5 | 398.5 | 5.63× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,403.0 | 426.8 | 5.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,317.0 | 411.5 | 5.63× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,924.6 | 872.0 | 5.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,480.2 | 3,964.5 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,746.5 | 837.0 | 5.67× faster |
| zeros like: dtype=int | 512 elements | 1,267.9 | 221.8 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,809.5 | 837.5 | 5.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,046.1 | 3,664.2 | 5.74× faster |
| zeros like: dtype=float | 512 elements | 1,267.2 | 220.6 | 5.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,663.0 | 809.0 | 5.76× faster |
| Array method: sum | 3 elements | 579.4 | 100.5 | 5.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,814.0 | 834.5 | 5.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,811.5 | 834.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.0 | 411.5 | 5.78× faster |
| interp.periodic | 3 elements | 8,903.2 | 1,537.8 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,230.0 | 380.5 | 5.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 66,929.2 | 11,409.2 | 5.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,427.0 | 413.5 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,640.0 | 782.5 | 5.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,792.0 | 470.5 | 5.93× faster |
| inner | 3 elements | 731.1 | 123.0 | 5.94× faster |
| isclose | 1,024 elements | 16,790.8 | 2,810.8 | 5.97× faster |
| std | 1,024 elements | 10,541.4 | 1,763.8 | 5.98× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,576.9 | 431.0 | 5.98× faster |
| argmax | 3 elements | 914.7 | 152.7 | 5.99× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,558.5 | 426.1 | 6.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,420.2 | 3,062.0 | 6.02× faster |
| in-place right shift | 3 elements | 855.5 | 142.0 | 6.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,510.0 | 580.5 | 6.05× faster |
| argmin | 3 elements | 908.9 | 150.1 | 6.06× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,756.3 | 11,163.3 | 6.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,552.0 | 584.5 | 6.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,583.5 | 1,400.6 | 6.13× faster |
| in-place bitwise xor | 3 elements | 852.5 | 139.0 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,276.5 | 1,348.5 | 6.14× faster |
| 2D vector cross product | pre-existing rows | 444.5 | 72.2 | 6.16× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 5,842.8 | 948.2 | 6.16× faster |
| Output reuse: take | 512 × 3, float64 | 3,567.2 | 578.9 | 6.16× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,478.1 | 401.5 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,028.0 | 1,298.5 | 6.18× faster |
| sum | 1,024 elements | 1,561.3 | 252.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 7,989.0 | 1,288.5 | 6.20× faster |
| hstack | 3 elements | 1,201.2 | 192.8 | 6.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,608.0 | 576.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,165.5 | 1,303.5 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,184.0 | 1,303.5 | 6.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,090.5 | 3,194.9 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,318.0 | 1,319.0 | 6.31× faster |
| operator.matmul | 3 elements | 810.2 | 128.4 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,210.0 | 1,299.0 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,390.5 | 377.5 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,231.5 | 350.6 | 6.36× faster |
| in-place bitwise or | 3 elements | 885.5 | 139.0 | 6.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,957.8 | 620.7 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,126.5 | 1,271.5 | 6.39× faster |
| in-place left shift | 3 elements | 906.0 | 141.0 | 6.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,669.4 | 1,502.0 | 6.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,768.8 | 5,694.3 | 6.46× faster |
| ptp | 3 elements | 1,973.0 | 304.0 | 6.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,608.5 | 9,477.2 | 6.50× faster |
| tile | 1,024 elements | 2,878.0 | 440.8 | 6.53× faster |
| in-place bitwise and | 3 elements | 909.5 | 139.0 | 6.54× faster |
| round | 3 elements | 882.8 | 134.7 | 6.55× faster |
| Array method: mean | 3 elements | 1,968.5 | 300.1 | 6.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,976.0 | 758.5 | 6.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,316.0 | 353.0 | 6.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,773.0 | 421.5 | 6.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,427.5 | 368.5 | 6.59× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,651.4 | 1,920.4 | 6.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,482.3 | 9,453.2 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,330.0 | 352.0 | 6.62× faster |
| ones like | 3 elements | 1,072.3 | 161.6 | 6.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,594.4 | 540.6 | 6.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,810.0 | 420.0 | 6.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,813.1 | 269.6 | 6.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,820.9 | 267.8 | 6.80× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,568.2 | 230.5 | 6.80× faster |
| zeros like | 1,024 elements | 1,247.8 | 182.2 | 6.85× faster |
| linspace | 1,024 elements | 5,159.7 | 753.3 | 6.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,216.5 | 320.0 | 6.93× faster |
| Output reuse: prod | 512 × 3, float64 | 8,710.7 | 1,253.5 | 6.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 347.0 | 6.97× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,583.8 | 227.0 | 6.98× faster |
| nansum | 1,024 elements, finite/NaN | 7,029.9 | 1,005.8 | 6.99× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,045.4 | 578.3 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,216.0 | 313.0 | 7.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,515.0 | 354.5 | 7.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,016.7 | 1,269.7 | 7.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,241.8 | 594.7 | 7.13× faster |
| Output reuse: amin | 512 × 3, float64 | 18,797.0 | 2,630.5 | 7.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.5 | 321.5 | 7.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,403.5 | 335.0 | 7.17× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,335.3 | 4,367.3 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,495.0 | 347.5 | 7.18× faster |
| Arguments: unique options | 512 elements | 30,769.1 | 4,282.0 | 7.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,786.5 | 386.0 | 7.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,781.7 | 244.3 | 7.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,063.6 | 556.1 | 7.31× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,468.1 | 200.0 | 7.34× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,812.8 | 246.7 | 7.35× faster |
| ravel multi index | 1,024 elements | 6,149.9 | 836.4 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,320.5 | 315.5 | 7.35× faster |
| ones | 3 elements | 787.0 | 106.7 | 7.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 302.0 | 7.38× faster |
| isneginf | 3 elements | 1,273.1 | 172.3 | 7.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,425.0 | 1,540.5 | 7.42× faster |
| Output reuse: take | 8 × 3, float64 | 1,534.5 | 205.1 | 7.48× faster |
| 3D vector dot product | pre-existing rows | 519.3 | 69.4 | 7.48× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,226.7 | 163.7 | 7.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,284.5 | 304.0 | 7.51× faster |
| random.uniform | 3 elements | 1,635.2 | 217.3 | 7.53× faster |
| indices | 2 × 2 | 2,392.5 | 315.4 | 7.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,579.8 | 206.7 | 7.64× faster |
| cumsum | 3 elements | 1,381.4 | 180.4 | 7.66× faster |
| unique: return index | 8 elements | 4,549.2 | 591.0 | 7.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,343.5 | 303.5 | 7.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,359.5 | 305.0 | 7.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,458.0 | 1,993.0 | 7.76× faster |
| clip | 3 elements | 1,742.4 | 224.5 | 7.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,035.9 | 262.1 | 7.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,849.6 | 237.5 | 7.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,285.0 | 293.0 | 7.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,744.0 | 479.5 | 7.81× faster |
| Output reuse: amin | 8 × 3, float64 | 2,061.6 | 263.8 | 7.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,577.5 | 585.7 | 7.82× faster |
| dot | 3 elements | 542.0 | 69.3 | 7.82× faster |
| Output reuse: any | 8 × 3, float64 | 1,824.6 | 232.4 | 7.85× faster |
| mean | 1,024 elements | 2,534.5 | 322.3 | 7.86× faster |
| 2D vector dot product | pre-existing rows | 541.7 | 68.8 | 7.87× faster |
| diagflat | 32 elements | 4,239.0 | 531.2 | 7.98× faster |
| zeros like | 3 elements | 939.2 | 117.4 | 8.00× faster |
| Output reuse: amax | 512 × 3, float64 | 18,818.4 | 2,304.4 | 8.17× faster |
| linspace: dtype=int64 | 8 samples | 5,529.1 | 676.9 | 8.17× faster |
| any | 3 elements | 1,731.4 | 211.5 | 8.19× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,638.9 | 564.3 | 8.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,954.0 | 480.0 | 8.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,414.2 | 170.5 | 8.29× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,786.1 | 2,375.9 | 8.33× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,508.5 | 3,419.0 | 8.34× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,807.2 | 2,373.8 | 8.34× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,661.0 | 1,031.2 | 8.40× faster |
| prod | 3 elements | 1,265.3 | 150.4 | 8.41× faster |
| diagflat | 3 elements | 3,693.1 | 433.6 | 8.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,617.4 | 538.7 | 8.57× faster |
| linalg.det | 3 × 3 | 2,276.1 | 262.4 | 8.67× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,415.0 | 619.0 | 8.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,622.9 | 184.5 | 8.80× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,628.8 | 522.2 | 8.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,768.2 | 199.2 | 8.88× faster |
| squared length | 3 elements | 562.9 | 63.4 | 8.88× faster |
| cumprod | 3 elements | 1,221.8 | 137.4 | 8.89× faster |
| determinant | 3 × 3 | 2,370.8 | 262.2 | 9.04× faster |
| linspace: dtype=float64 | 8 samples | 4,742.7 | 522.0 | 9.09× faster |
| isposinf | 3 elements | 1,583.1 | 174.2 | 9.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,272.2 | 2,225.5 | 9.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,597.9 | 2,148.5 | 9.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,727.7 | 2,158.0 | 9.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,182.5 | 452.0 | 9.25× faster |
| 3D vector squared length | pre-existing rows | 591.5 | 63.9 | 9.26× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,369.0 | 2,840.5 | 9.28× faster |
| 2D vector squared length | pre-existing rows | 587.5 | 63.2 | 9.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,580.7 | 166.5 | 9.49× faster |
| linspace: dtype=bool | 8 samples | 5,213.7 | 547.0 | 9.53× faster |
| Output reuse: all | 512 × 3, float64 | 8,547.4 | 878.4 | 9.73× faster |
| linspace: endpoint=False | 8 samples | 3,869.6 | 392.8 | 9.85× faster |
| any | 1,024 elements | 2,090.0 | 212.0 | 9.86× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,789.0 | 180.5 | 9.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,911.7 | 191.4 | 9.99× faster |
| linspace: retstep=True | 8 samples | 4,298.6 | 420.6 | 10.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,841.4 | 273.1 | 10.40× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,855.0 | 271.1 | 10.53× faster |
| allclose | 1,024 elements | 19,076.4 | 1,806.2 | 10.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,757.1 | 259.5 | 10.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 5,968.8 | 556.7 | 10.72× faster |
| Output reuse: any | 512 × 3, float64 | 7,889.8 | 733.3 | 10.76× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,727.1 | 342.9 | 10.87× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,760.1 | 339.8 | 11.07× faster |
| amin | 3 elements | 1,212.8 | 109.6 | 11.07× faster |
| amax | 3 elements | 1,257.5 | 109.2 | 11.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,261.5 | 1,315.0 | 11.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,232.0 | 1,311.5 | 11.61× faster |
| sum | 3 elements | 1,287.2 | 110.8 | 11.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 25,600.0 | 2,184.0 | 11.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,085.0 | 1,029.5 | 11.74× faster |
| mean | 3 elements | 2,159.6 | 183.1 | 11.79× faster |
| nansum | 3 elements, finite/NaN | 3,467.7 | 292.8 | 11.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,375.0 | 1,028.5 | 12.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 269,974.2 | 22,291.9 | 12.11× faster |
| tile | 3 elements | 2,324.3 | 191.0 | 12.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,051.0 | 975.5 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,407.0 | 990.5 | 12.53× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,824.0 | 2,057.5 | 12.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,985.5 | 1,032.5 | 12.58× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,456.0 | 2,168.0 | 12.66× faster |
| roll | 1,024 elements | 6,226.3 | 491.6 | 12.67× faster |
| random.seed | seed value | 1,378.8 | 108.2 | 12.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,788.4 | 1,229.2 | 12.84× faster |
| argwhere | 3 elements | 1,869.1 | 145.4 | 12.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,104.5 | 1,016.0 | 12.90× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,361.5 | 4,657.0 | 12.96× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,448.9 | 4,618.3 | 13.09× faster |
| all | 3 elements | 1,630.1 | 124.3 | 13.11× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,415.3 | 4,786.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,828.5 | 964.0 | 13.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,359.7 | 4,604.9 | 13.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,122.4 | 4,677.5 | 13.49× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,386.3 | 4,670.9 | 13.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,030.3 | 4,708.4 | 13.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,058.0 | 958.0 | 13.63× faster |
| squared distance | 3 elements | 1,034.6 | 75.4 | 13.72× faster |
| Output reuse: mean | 8 × 3, float64 | 3,727.7 | 271.6 | 13.72× faster |
| 3D vector length (norm) | pre-existing rows | 1,065.3 | 77.4 | 13.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,714.4 | 4,629.0 | 13.76× faster |
| linalg.norm | 3 elements | 1,066.3 | 77.4 | 13.78× faster |
| 2D vector length (norm) | pre-existing rows | 1,063.4 | 77.1 | 13.79× faster |
| unique: axis=0, return counts | 512 × 2 | 193,806.3 | 14,042.4 | 13.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,765.5 | 345.0 | 13.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,709.5 | 4,603.5 | 13.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,877.0 | 1,072.5 | 13.87× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,990.0 | 214.1 | 13.97× faster |
| 2D vector distance | pre-existing rows | 1,553.4 | 110.9 | 14.01× faster |
| 3D vector distance | pre-existing rows | 1,570.0 | 112.0 | 14.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,303.5 | 1,090.0 | 14.04× faster |
| 3D vector squared distance | pre-existing rows | 1,029.7 | 72.8 | 14.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,791.5 | 2,033.5 | 14.16× faster |
| distance | 3 elements | 1,585.8 | 112.0 | 14.16× faster |
| 2D vector squared distance | pre-existing rows | 1,029.9 | 72.0 | 14.30× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 67,910.6 | 4,728.5 | 14.36× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,817.0 | 1,981.0 | 14.55× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,903.4 | 4,707.6 | 14.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,498.0 | 305.5 | 14.72× faster |
| unique: axis=0, return index | 512 × 2 | 204,302.8 | 13,835.6 | 14.77× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,466.7 | 165.7 | 14.89× faster |
| unravel index | 1,024 elements | 15,396.8 | 1,025.5 | 15.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,433.5 | 754.5 | 15.15× faster |
| normalize | 3 elements | 1,755.8 | 115.7 | 15.18× faster |
| roll | 3 elements | 5,642.8 | 367.2 | 15.37× faster |
| linspace | 3 elements | 4,027.5 | 260.5 | 15.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,525.5 | 742.5 | 15.52× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,283.0 | 14,528.7 | 15.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,434.0 | 727.5 | 15.72× faster |
| random.randint | 3 elements | 4,294.3 | 271.0 | 15.85× faster |
| 2D vector normalization | pre-existing rows | 1,826.0 | 114.9 | 15.89× faster |
| 3D vector normalization | pre-existing rows | 1,854.3 | 115.7 | 16.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,296.0 | 702.0 | 16.09× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,374.7 | 4,588.1 | 16.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,644.5 | 762.5 | 16.58× faster |
| Output reuse: var | 8 × 3, float64 | 9,288.2 | 558.0 | 16.65× faster |
| nanmin | 3 elements, finite/NaN | 2,350.8 | 140.9 | 16.68× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,084.2 | 184.7 | 16.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,288.0 | 734.0 | 16.74× faster |
| Output reuse: std | 8 × 3, float64 | 9,815.6 | 584.0 | 16.81× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,312.0 | 849.5 | 16.85× faster |
| unique: return counts | 8 elements | 8,451.2 | 500.2 | 16.90× faster |
| nanmax | 3 elements, finite/NaN | 2,367.1 | 136.2 | 17.38× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,572.8 | 260.9 | 17.53× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,488.5 | 3,497.1 | 17.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,409.8 | 3,474.6 | 17.67× faster |
| Arguments: unique equal nan | 8 elements | 8,137.4 | 460.1 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,623.5 | 713.5 | 17.69× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,529.3 | 3,454.7 | 17.81× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,684.3 | 3,452.5 | 17.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,691.0 | 707.0 | 17.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,907.4 | 498.1 | 19.89× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,036.0 | 1,233.5 | 20.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,093.5 | 546.5 | 20.30× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,317.0 | 1,193.0 | 20.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,744.5 | 526.0 | 20.43× faster |
| Arguments: var correction | 8 × 3, float64 | 9,515.1 | 460.6 | 20.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,493.0 | 505.0 | 20.78× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,477.1 | 2,802.3 | 20.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,234.7 | 815.9 | 21.12× faster |
| Array protocol: contains | 3 int64 elements | 1,428.2 | 67.5 | 21.16× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,208.3 | 480.9 | 21.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,677.8 | 440.0 | 22.00× faster |
| Arguments: unique options | 8 elements | 17,682.9 | 782.9 | 22.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,044.5 | 483.5 | 22.84× faster |
| Arguments: std correction | 8 × 3, float64 | 9,966.1 | 433.1 | 23.01× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 11,759.0 | 499.0 | 23.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,149.6 | 428.6 | 23.68× faster |
| unique | 3 elements | 6,825.0 | 276.6 | 24.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 11,988.0 | 482.5 | 24.85× faster |
| isclose | 3 elements | 13,500.7 | 500.2 | 26.99× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,747.0 | 502.0 | 27.38× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,830.5 | 495.0 | 27.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,292.1 | 1,987.3 | 28.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,660.3 | 1,932.3 | 29.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,640.8 | 1,908.9 | 30.72× faster |
| std | 3 elements | 8,965.5 | 287.0 | 31.24× faster |
| allclose | 3 elements | 15,158.6 | 349.9 | 43.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,694.8 | 888.8 | 45.79× faster |
| unique: axis=0, return index | 8 × 2 | 31,929.5 | 678.4 | 47.07× faster |
| unique: axis=0, return counts | 8 × 2 | 38,593.6 | 712.0 | 54.20× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,712.6 | 909.6 | 55.75× faster |
| 3D vector cross product | pre-existing rows | 14,462.7 | 126.5 | 114.33× faster |
| cross | 3 elements | 14,537.7 | 124.9 | 116.39× faster |
| Array protocol: repr | 3 int64 elements | 19,040.0 | 104.7 | 181.85× faster |
| coplanar | 4 points | 19,933.0 | 69.2 | 288.05× faster |
| coplanar | 1,024 points | 1,109,754.7 | 1,685.2 | 658.53× faster |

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
