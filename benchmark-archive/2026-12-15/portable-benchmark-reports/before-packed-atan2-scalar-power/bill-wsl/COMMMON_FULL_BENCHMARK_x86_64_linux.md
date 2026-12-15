# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:27 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1903/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.78× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 920.0 | 2,875.1 | 3.13× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 890.0 | 2,660.0 | 2.99× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 880.0 | 2,485.1 | 2.82× slower |
| ceil **NumPy wins** | 1,024 elements | 690.9 | 1,875.8 | 2.72× slower |
| trunc **NumPy wins** | 1,024 elements | 744.0 | 2,004.5 | 2.69× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 890.0 | 2,365.1 | 2.66× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,520.0 | 3,725.1 | 2.45× slower |
| rint **NumPy wins** | 1,024 elements | 719.0 | 1,749.5 | 2.43× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,545.1 | 3,700.0 | 2.39× slower |
| floor **NumPy wins** | 1,024 elements | 717.2 | 1,566.1 | 2.18× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,510.1 | 3,120.0 | 2.07× slower |
| fmin.different **NumPy wins** | 1,024 elements | 797.5 | 1,608.5 | 2.02× slower |
| minimum **NumPy wins** | 1,024 elements | 771.7 | 1,458.3 | 1.89× slower |
| fmin **NumPy wins** | 1,024 elements | 836.5 | 1,567.5 | 1.87× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,575.1 | 2,870.0 | 1.82× slower |
| fmax **NumPy wins** | 1,024 elements | 882.0 | 1,606.0 | 1.82× slower |
| maximum **NumPy wins** | 1,024 elements | 776.4 | 1,412.7 | 1.82× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,690.0 | 1.81× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 750.0 | 1,350.0 | 1.80× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,917.6 | 4,868.2 | 1.67× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,850.1 | 19,200.3 | 1.49× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,950.0 | 2,900.0 | 1.49× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,500.0 | 2,230.0 | 1.49× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,284.0 | 4,882.0 | 1.49× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,095.2 | 20,730.3 | 1.47× slower |
| isnan **NumPy wins** | 1,024 elements | 664.5 | 968.0 | 1.46× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,685.2 | 16,535.2 | 1.42× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,770.0 | 2,470.0 | 1.40× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,800.0 | 1.27× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,138.6 | 1,422.2 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 19,650.5 | 24,250.5 | 1.23× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,700.0 | 21,600.0 | 1.22× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 790.0 | 960.0 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,801.0 | 21,600.0 | 1.21× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 748.6 | 903.7 | 1.21× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 749.5 | 889.6 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,500.5 | 24,200.0 | 1.18× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 877.4 | 1,033.5 | 1.18× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 762.3 | 897.1 | 1.18× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 766.8 | 891.7 | 1.16× slower |
| vecdot **NumPy wins** | 1,024 elements | 885.0 | 1,027.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,500.0 | 23,700.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,300.0 | 21,100.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,200.0 | 20,901.0 | 1.15× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,615.1 | 8,730.1 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,850.0 | 21,601.0 | 1.15× slower |
| log **NumPy wins** | 1,024 elements | 5,483.6 | 6,264.1 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,900.0 | 21,550.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,000.0 | 23,900.0 | 1.14× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 810.0 | 920.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,700.5 | 21,200.0 | 1.13× slower |
| argmin **NumPy wins** | 1,024 elements | 1,664.0 | 1,876.5 | 1.13× slower |
| right shift **NumPy wins** | 1,024 elements | 911.3 | 1,027.6 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,900.0 | 21,300.0 | 1.13× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 808.2 | 908.0 | 1.12× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 799.0 | 895.8 | 1.12× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 811.4 | 903.9 | 1.11× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 813.8 | 906.0 | 1.11× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,000.0 | 1.11× slower |
| log1p **NumPy wins** | 1,024 elements | 7,148.6 | 7,918.1 | 1.11× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,590.3 | 23,880.3 | 1.11× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,511.6 | 7,176.6 | 1.10× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,315.2 | 10,130.1 | 1.09× slower |
| argmax **NumPy wins** | 1,024 elements | 1,699.5 | 1,839.0 | 1.08× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,720.1 | 1,860.0 | 1.08× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,748.1 | 7,271.6 | 1.08× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,450.1 | 11,200.1 | 1.07× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,070.1 | 8,575.1 | 1.06× slower |
| log2 **NumPy wins** | 1,024 elements | 6,065.1 | 6,417.6 | 1.06× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,000.0 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,945.3 | 23,095.3 | 1.05× slower |
| left shift **NumPy wins** | 1,024 elements | 798.1 | 837.3 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,260.2 | 18,010.2 | 1.04× slower |
| Array method: min **NumPy wins** | 1,024 elements | 908.8 | 944.9 | 1.04× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,750.1 | 5,977.1 | 1.04× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,595.0 | 1,655.0 | 1.04× slower |
| Array method: max **NumPy wins** | 1,024 elements | 912.2 | 946.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 125.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 120.0 | 124.0 | 1.03× slower |
| sqrt out **NumPy wins** | 512 elements | 950.0 | 980.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 120.5 | 124.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.0 | 1.03× slower |
| divide **NumPy wins** | 1,024 elements | 966.5 | 987.7 | 1.02× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,740.0 | 4,840.0 | 1.02× slower |
| isfinite **NumPy wins** | 1,024 elements | 710.5 | 724.5 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,649.2 | 1,677.2 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 14,843.7 | 15,052.2 | 1.01× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,385.1 | 2,400.0 | 1.01× slower |
| isinf **NumPy wins** | 1,024 elements | 714.0 | 718.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 81.1 | 81.5 | 1.00× slower |
| true divide **NumPy wins** | 1,024 elements | 991.8 | 994.3 | 1.00× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,630.3 | 1,633.1 | 1.00× slower |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| pow | 1,024 elements | 15,065.2 | 15,062.2 | 1.00× faster |
| integer equal | 1,024 elements, int64 | 695.4 | 694.6 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 81.1 | 80.7 | 1.00× faster |
| arctan | 1,024 elements | 6,665.6 | 6,584.6 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 5,000.0 | 1.02× faster |
| Array method: tolist | 3 elements | 214.1 | 206.5 | 1.04× faster |
| exp | 1,024 elements | 5,749.6 | 5,530.6 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 5,000.0 | 1.04× faster |
| sign | 1,024 elements | 1,276.1 | 1,218.4 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,855.1 | 8,440.1 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 141,537.4 | 134,885.3 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,650.1 | 9,190.1 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,885.1 | 8,460.1 | 1.05× faster |
| Array method: tolist | 1,024 elements | 25,192.3 | 23,972.3 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,050.5 | 4,800.0 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.5 | 4,750.0 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 279.6 | 262.3 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 118,583.1 | 110,426.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 439.0 | 406.8 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,580.1 | 6,980.1 | 1.09× faster |
| random.uniform | 1,024 elements | 8,200.6 | 7,486.6 | 1.10× faster |
| operator.left shift | 1,024 elements | 816.6 | 743.0 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| interp | 1,024 elements | 6,319.1 | 5,696.6 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| integer not equal | 1,024 elements, int64 | 738.1 | 659.2 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 5,000.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 5,000.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 314.0 | 280.0 | 1.12× faster |
| integer operator.equal | 1,024 elements, int64 | 751.2 | 666.3 | 1.13× faster |
| equal | 1,024 elements | 629.6 | 558.2 | 1.13× faster |
| round.decimals | 1,024 elements | 4,613.1 | 4,071.1 | 1.13× faster |
| logical not | 1,024 elements | 1,161.8 | 1,024.8 | 1.13× faster |
| power | 3 elements | 448.7 | 395.6 | 1.13× faster |
| remainder | 1,024 elements | 7,840.3 | 6,910.1 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 114,047.6 | 100,288.4 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 5,100.0 | 1.14× faster |
| pow | 3 elements | 447.6 | 392.9 | 1.14× faster |
| divmod | 1,024 elements | 9,992.1 | 8,770.3 | 1.14× faster |
| Array method: tobytes | 3 elements | 160.4 | 140.5 | 1.14× faster |
| greater | 1,024 elements | 631.4 | 552.8 | 1.14× faster |
| not equal | 1,024 elements | 632.8 | 552.9 | 1.14× faster |
| square | 3 elements | 414.5 | 362.0 | 1.15× faster |
| Array method: transpose | 3 elements | 336.5 | 292.5 | 1.15× faster |
| around.decimals | 1,024 elements | 4,686.6 | 4,052.1 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,705.7 | 77,240.1 | 1.16× faster |
| integer operator.not equal | 1,024 elements, int64 | 782.9 | 674.1 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,900.0 | 1.16× faster |
| arctan2 | 1,024 elements | 15,524.2 | 13,333.7 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| Output reuse: clip | 512 × 3, float64 | 3,350.1 | 2,860.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,501.0 | 8,100.0 | 1.17× faster |
| bincount | 1,024 elements | 1,384.5 | 1,180.0 | 1.17× faster |
| round | 1,024 elements | 1,926.2 | 1,639.3 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| greater equal | 1,024 elements | 641.4 | 544.7 | 1.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,800.0 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,800.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| around | 1,024 elements | 1,961.0 | 1,655.0 | 1.18× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 590.0 | 1.19× faster |
| trunc | 3 elements | 435.0 | 366.5 | 1.19× faster |
| Array method: transpose | 1,024 elements | 330.0 | 277.5 | 1.19× faster |
| floor divide | 1,024 elements | 8,728.6 | 7,332.8 | 1.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| less equal | 1,024 elements | 712.9 | 598.6 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: square | 512 × 3, float64 | 865.0 | 720.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 8,995.1 | 7,465.1 | 1.20× faster |
| Output reuse: log1p | 8 × 3, float64 | 630.0 | 520.0 | 1.21× faster |
| Output reuse: equal | 512 × 3, float64 | 1,000.0 | 820.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 267.5 | 218.4 | 1.22× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 790.0 | 1.23× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 480.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 8,200.0 | 1.23× faster |
| less | 1,024 elements | 764.1 | 620.1 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 246.0 | 199.5 | 1.23× faster |
| mod | 1,024 elements | 8,236.7 | 6,661.5 | 1.24× faster |
| Output reuse: log | 8 × 3, float64 | 620.0 | 500.0 | 1.24× faster |
| Output reuse: sin | 512 × 3, float64 | 9,330.1 | 7,520.1 | 1.24× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,050.0 | 840.0 | 1.25× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 480.0 | 1.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,560.1 | 5,240.1 | 1.25× faster |
| mod | 3 elements | 438.7 | 348.4 | 1.26× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,490.1 | 3,560.0 | 1.26× faster |
| Output reuse: greater | 512 × 3, float64 | 1,000.1 | 790.0 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,000.0 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 450.0 | 1.27× faster |
| sin out | 512 elements | 3,865.0 | 3,040.0 | 1.27× faster |
| remainder | 3 elements | 447.0 | 351.4 | 1.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 770.1 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 670.0 | 520.0 | 1.29× faster |
| Output reuse: arctan | 8 × 3, float64 | 610.0 | 470.0 | 1.30× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,000.1 | 770.0 | 1.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,062.8 | 15,366.7 | 1.31× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,020.0 | 780.0 | 1.31× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,440.0 | 1,095.0 | 1.32× faster |
| Output reuse: exp | 8 × 3, float64 | 610.1 | 460.0 | 1.33× faster |
| Output reuse: arcsin | 8 × 3, float64 | 650.0 | 490.0 | 1.33× faster |
| Arguments: fromiter count | 512 Python integers | 9,905.2 | 7,460.1 | 1.33× faster |
| zeros | 1,024 elements | 316.7 | 238.4 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 2,250.5 | 1.33× faster |
| Array method: ravel | 1,024 elements | 190.9 | 143.2 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| nvarray | 3 elements | 214.2 | 160.6 | 1.33× faster |
| squeeze | 1 × 3 | 350.5 | 262.5 | 1.34× faster |
| Array method: ravel | 3 elements | 191.0 | 143.0 | 1.34× faster |
| Output reuse: floor divide | 8 × 3, float64 | 930.1 | 695.0 | 1.34× faster |
| multiply | 1,024 elements | 767.8 | 570.6 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,470.1 | 9,260.1 | 1.35× faster |
| floor divide | 3 elements | 433.9 | 321.9 | 1.35× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,245.1 | 3,140.1 | 1.35× faster |
| zeros | 3 elements | 213.5 | 157.7 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,465.2 | 9,185.1 | 1.36× faster |
| flip | 3 elements | 566.5 | 416.0 | 1.36× faster |
| signbit | 1,024 elements | 564.0 | 414.0 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 220.0 | 160.0 | 1.38× faster |
| flip | 1,024 elements | 575.0 | 417.5 | 1.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 430.2 | 311.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 4,400.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 4,400.0 | 1.39× faster |
| Array method: reshape | 3 elements | 268.1 | 191.6 | 1.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,290.1 | 3,780.1 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| log10 | 1,024 elements | 9,255.1 | 6,605.1 | 1.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,454.8 | 14,582.2 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 420.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 4,400.0 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,510.0 | 1,070.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,200.0 | 850.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.5 | 4,600.0 | 1.41× faster |
| fromiter | 1,024 elements | 21,854.3 | 15,404.7 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,250.5 | 4,400.0 | 1.42× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 11,400.0 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,600.0 | 1.42× faster |
| add | 1,024 elements | 765.3 | 534.2 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 3,000.0 | 1.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,305.1 | 8,560.1 | 1.44× faster |
| Array method: prod | 1,024 elements | 1,917.0 | 1,328.0 | 1.44× faster |
| concatenate | 3 elements | 672.0 | 465.5 | 1.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,430.0 | 1,680.0 | 1.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| float64 | scalar 1,024 | 202.5 | 139.0 | 1.46× faster |
| empty | 1,024 elements | 239.7 | 164.5 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,200.5 | 7,000.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,100.0 | 6,900.0 | 1.46× faster |
| float64 | scalar 3 | 203.5 | 139.0 | 1.46× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,000.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,060.0 | 720.0 | 1.47× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 11,200.0 | 1.47× faster |
| bitwise or | 1,024 elements | 780.1 | 529.5 | 1.47× faster |
| square | 1,024 elements | 716.5 | 484.0 | 1.48× faster |
| empty | 3 elements | 213.7 | 143.7 | 1.49× faster |
| integer minimum | 1,024 elements, int64 | 848.6 | 570.2 | 1.49× faster |
| Output reuse: tan | 512 × 3, float64 | 11,780.1 | 7,910.1 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.1 | 730.0 | 1.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,400.0 | 1.50× faster |
| Output reuse: divide | 512 × 3, float64 | 1,590.0 | 1,060.0 | 1.50× faster |
| unique | 1,024 elements | 12,699.7 | 8,454.7 | 1.50× faster |
| random.seed | seed value | 1,677.0 | 1,115.0 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,001.0 | 13,200.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| fmax | 3 elements | 479.0 | 315.5 | 1.52× faster |
| atleast 1d | 1,024 elements | 354.5 | 232.5 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 13,950.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,800.0 | 13,601.0 | 1.53× faster |
| integer abs | 1,024 elements, int64 | 727.2 | 475.4 | 1.53× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 10,100.0 | 1.53× faster |
| concatenate | 1,024 elements | 1,155.0 | 752.5 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,690.0 | 1,100.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 20,200.0 | 13,100.0 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,730.0 | 1,120.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,750.5 | 14,650.5 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 877.5 | 564.4 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,500.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,230.1 | 7,835.1 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| expm1 | 3 elements | 411.5 | 263.0 | 1.56× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,601.0 | 13,800.0 | 1.57× faster |
| iterable | 3 elements | 185.5 | 118.5 | 1.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,750.0 | 3,030.0 | 1.57× faster |
| integer operator.subtract | 1,024 elements, int64 | 777.4 | 495.1 | 1.57× faster |
| where(condition): 1d | 8 elements | 440.0 | 280.0 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 770.0 | 490.0 | 1.57× faster |
| subtract | 1,024 elements | 845.9 | 537.7 | 1.57× faster |
| Output reuse: sinh | 8 × 3, float64 | 740.0 | 470.0 | 1.57× faster |
| fabs | 3 elements | 415.5 | 263.5 | 1.58× faster |
| integer absolute | 1,024 elements, int64 | 744.1 | 471.1 | 1.58× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,760.8 | 40,915.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,000.0 | 10,100.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,300.5 | 14,701.0 | 1.58× faster |
| Array method: copy | 3 elements | 296.6 | 187.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| Output reuse: remainder | 8 × 3, float64 | 920.0 | 580.0 | 1.59× faster |
| log | 3 elements | 432.0 | 272.0 | 1.59× faster |
| empty like | 3 elements | 377.0 | 237.0 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 2,450.0 | 1.59× faster |
| atleast 1d | 3 elements | 354.5 | 222.5 | 1.59× faster |
| fmin | 3 elements | 471.5 | 295.5 | 1.60× faster |
| Array method: astype | 1,024 elements | 923.3 | 578.4 | 1.60× faster |
| hypot | 1,024 elements | 9,730.5 | 6,095.6 | 1.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 746.3 | 467.1 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 787.1 | 490.4 | 1.61× faster |
| copysign | 3 elements | 473.0 | 294.5 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| bincount | 3 elements | 427.5 | 265.5 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,250.5 | 13,800.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,200.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,850.0 | 1.61× faster |
| Arguments: fromiter count | 8 Python integers | 920.1 | 570.0 | 1.61× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,940.1 | 2,440.0 | 1.61× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.5 | 1.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,230.0 | 760.0 | 1.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,860.0 | 2,380.1 | 1.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,450.5 | 16,301.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,800.0 | 1.63× faster |
| Output reuse: radians | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,490.0 | 2,130.0 | 1.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,000.0 | 1,830.0 | 1.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 66,925.9 | 40,805.5 | 1.64× faster |
| array | 3 elements | 381.7 | 232.4 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 881.7 | 536.2 | 1.64× faster |
| take | 1,024 elements | 2,473.0 | 1,503.5 | 1.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,530.0 | 930.0 | 1.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 850.5 | 1.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,400.0 | 850.1 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,250.5 | 4,400.0 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,220.0 | 740.0 | 1.65× faster |
| Arguments: bincount weights | 8 elements | 595.0 | 360.0 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| log1p | 3 elements | 418.5 | 252.0 | 1.66× faster |
| atleast 2d | 1,024 elements | 613.0 | 369.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,200.0 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 680.0 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,801.0 | 16,100.0 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,570.1 | 1,540.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,170.0 | 700.0 | 1.67× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,120.0 | 670.0 | 1.67× faster |
| arcsin | 3 elements | 424.5 | 253.5 | 1.67× faster |
| ptp | 1,024 elements | 3,106.0 | 1,853.0 | 1.68× faster |
| exp | 3 elements | 435.0 | 259.5 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,225.2 | 7,290.1 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,500.0 | 15,800.0 | 1.68× faster |
| Array method: flatten | 3 elements | 299.6 | 178.6 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 898.4 | 535.2 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 950.5 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 950.0 | 1.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 950.0 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 800.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 980.0 | 580.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| arcsinh | 3 elements | 418.0 | 246.5 | 1.70× faster |
| degrees | 3 elements | 391.4 | 230.2 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,300.0 | 16,050.0 | 1.70× faster |
| add | 3 elements | 409.6 | 240.7 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,300.0 | 3,700.0 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 310.0 | 182.0 | 1.70× faster |
| rad2deg | 3 elements | 389.3 | 228.5 | 1.70× faster |
| where(condition): 1d | 512 elements | 1,510.1 | 885.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,110.1 | 650.0 | 1.71× faster |
| Arguments: take clip | 512 × 3, float64 | 3,145.1 | 1,840.1 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,450.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,170.0 | 680.0 | 1.72× faster |
| nvarray | 1,024 elements | 350.9 | 203.8 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,900.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 880.0 | 510.1 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,400.0 | 12,400.0 | 1.73× faster |
| radians | 3 elements | 390.4 | 226.1 | 1.73× faster |
| subtract | 3 elements | 410.2 | 237.5 | 1.73× faster |
| deg2rad | 3 elements | 393.3 | 227.7 | 1.73× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,210.0 | 700.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,100.0 | 12,200.0 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,469.5 | 3,159.7 | 1.73× faster |
| sin out | 8 elements | 520.0 | 300.0 | 1.73× faster |
| Arguments: empty like shape | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| arctan | 3 elements | 443.0 | 255.5 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,650.0 | 950.1 | 1.74× faster |
| multiply | 3 elements | 415.1 | 238.9 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,200.0 | 690.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,700.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 315.0 | 180.5 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 890.1 | 510.0 | 1.75× faster |
| atleast 2d | 3 elements | 657.5 | 376.5 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 33,345.4 | 19,070.2 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.5 | 1.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,500.0 | 1.76× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,810.0 | 1,595.0 | 1.76× faster |
| Output reuse: cos | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| sqrt out | 8 elements | 460.0 | 260.0 | 1.77× faster |
| logical or | 1,024 elements | 1,650.6 | 929.4 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| fromiter | 3 elements | 801.0 | 450.0 | 1.78× faster |
| var | 1,024 elements | 13,537.2 | 7,597.6 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,650.5 | 2,600.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.0 | 12,800.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,850.5 | 5,500.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 3D vector subtraction | pre-existing rows | 422.5 | 234.7 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,550.5 | 5,300.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,550.0 | 1.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,110.2 | 6,675.1 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: transpose axes | 512 × 3, float64 | 710.0 | 390.0 | 1.82× faster |
| rint | 3 elements | 404.5 | 222.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,700.0 | 1.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 73,505.9 | 40,095.5 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 73,690.9 | 40,140.5 | 1.84× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,030.0 | 1,650.0 | 1.84× faster |
| Arguments: transpose axes | 8 × 3, float64 | 680.0 | 370.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 470.0 | 255.0 | 1.84× faster |
| logical or | 3 elements | 413.0 | 223.8 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,250.5 | 12,050.5 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 890.1 | 480.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 910.0 | 490.0 | 1.86× faster |
| true divide | 3 elements | 406.8 | 219.0 | 1.86× faster |
| divide | 3 elements | 402.2 | 215.6 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,300.5 | 11,900.0 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| var | 3 elements | 11,464.7 | 6,110.1 | 1.88× faster |
| log2 | 3 elements | 432.5 | 230.5 | 1.88× faster |
| matmul | 1,024 elements | 921.1 | 490.8 | 1.88× faster |
| iterable | 1,024 elements | 222.5 | 118.5 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| bitwise and | 1,024 elements | 792.8 | 421.7 | 1.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 420.0 | 1.88× faster |
| Output reuse: arccos | 8 × 3, float64 | 650.0 | 345.0 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,100.5 | 8,000.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 421.6 | 223.1 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 424.9 | 224.2 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,450.5 | 3,400.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,102.9 | 1,108.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,450.5 | 9,700.0 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 410.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 590.0 | 310.0 | 1.90× faster |
| integer power | 1,024 elements, int64 | 2,107.6 | 1,106.7 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 5,089.8 | 2,672.1 | 1.90× faster |
| where(condition): 2d | 512 × 2 | 5,370.0 | 2,815.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: tan | 8 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 824.9 | 431.2 | 1.91× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,320.0 | 690.0 | 1.91× faster |
| linalg.norm | 1,024 elements | 1,749.7 | 909.9 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 390.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 2,129.3 | 1,106.8 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 425.0 | 220.2 | 1.93× faster |
| arange | 1,024 elements | 788.2 | 408.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,700.0 | 4,500.0 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 424.9 | 219.7 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 600.0 | 310.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,150.5 | 10,400.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.5 | 11,400.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,650.0 | 9,100.0 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 830.1 | 427.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 2,700.0 | 1.94× faster |
| Output reuse: divide | 8 × 3, float64 | 740.0 | 380.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.2 | 693.7 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.5 | 11,700.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,800.0 | 4,000.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.5 | 10,400.0 | 1.95× faster |
| diagonal | 1 × 3 | 900.5 | 461.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,750.5 | 10,100.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 428.3 | 218.7 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 9,700.0 | 1.96× faster |
| Output reuse: isinf | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,450.0 | 3,800.0 | 1.96× faster |
| Output reuse: stack | 512 × 3, float64 | 8,130.1 | 4,145.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,295.0 | 1,170.0 | 1.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,901.0 | 8,100.0 | 1.96× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,064.4 | 4,107.9 | 1.96× faster |
| frombuffer | 3 elements | 352.5 | 179.5 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 11,600.0 | 1.97× faster |
| arctan2 | 3 elements | 444.1 | 225.3 | 1.97× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.5 | 7,900.0 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| Array method: astype | 3 elements | 394.3 | 199.4 | 1.98× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.0 | 470.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,850.0 | 2,450.0 | 1.98× faster |
| sinh | 3 elements | 447.5 | 226.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,500.0 | 5,300.0 | 1.98× faster |
| ndim | 1,024 elements | 284.5 | 143.5 | 1.98× faster |
| log10 | 3 elements | 458.5 | 231.0 | 1.98× faster |
| frombuffer | 1,024 elements | 353.5 | 178.0 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 653.9 | 329.0 | 1.99× faster |
| ndim | 3 elements | 285.5 | 143.5 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,501.0 | 9,800.0 | 1.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,300.5 | 12,200.0 | 1.99× faster |
| operator.xor | 1,024 elements | 791.7 | 396.9 | 1.99× faster |
| normalize | 1,024 elements | 3,624.4 | 1,816.3 | 2.00× faster |
| sinh | 1,024 elements | 11,849.7 | 5,931.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 900.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 740.0 | 370.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| isscalar | 1,024 elements | 846.0 | 423.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.5 | 5,000.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.5 | 2,500.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 614.0 | 306.5 | 2.00× faster |
| integer divide | 1,024 elements, int64 | 2,570.5 | 1,281.7 | 2.01× faster |
| logical xor | 3 elements | 405.2 | 202.0 | 2.01× faster |
| Array method: copy | 1,024 elements | 528.6 | 263.1 | 2.01× faster |
| integer operator.negative | 1,024 elements, int64 | 649.7 | 321.9 | 2.02× faster |
| isnan | 3 elements | 436.0 | 216.0 | 2.02× faster |
| fmin.different | 3 elements | 410.0 | 203.0 | 2.02× faster |
| integer true divide | 1,024 elements, int64 | 2,590.5 | 1,282.0 | 2.02× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 2,350.0 | 2.02× faster |
| isfinite | 3 elements | 438.5 | 216.5 | 2.03× faster |
| Output reuse: multiply | 8 × 3, float64 | 750.0 | 370.0 | 2.03× faster |
| Arguments: take clip | 8 × 3, float64 | 1,440.0 | 710.0 | 2.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,185.4 | 15,865.2 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,300.5 | 9,000.0 | 2.03× faster |
| isscalar | 3 elements | 834.5 | 410.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 8,100.0 | 2.04× faster |
| diagonal | 32 × 32 | 951.5 | 467.0 | 2.04× faster |
| sin | 3 elements | 399.6 | 195.9 | 2.04× faster |
| bitwise xor | 1,024 elements | 798.0 | 391.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| Output reuse: isnan | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,350.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.5 | 2,150.0 | 2.05× faster |
| empty like | 1,024 elements | 410.5 | 200.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,100.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,810.0 | 1,370.0 | 2.05× faster |
| integer add | 1,024 elements, int64 | 788.4 | 384.2 | 2.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 35,405.5 | 17,240.2 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 760.0 | 370.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,550.0 | 2,700.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,100.0 | 5,400.0 | 2.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 35,480.5 | 17,260.2 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,500.0 | 11,400.0 | 2.06× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 800.0 | 2.06× faster |
| size | 3 elements | 326.0 | 158.0 | 2.06× faster |
| size | 1,024 elements | 325.0 | 157.5 | 2.06× faster |
| bitwise and | 3 elements | 404.1 | 195.2 | 2.07× faster |
| operator.divmod | 3 elements | 1,034.9 | 498.9 | 2.07× faster |
| minimum | 3 elements | 440.8 | 212.4 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,600.0 | 2.08× faster |
| maximum | 3 elements | 417.6 | 201.0 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 358.5 | 172.5 | 2.08× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,620.0 | 1,260.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,900.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,400.0 | 2.08× faster |
| integer power | 3 elements, int64 | 403.6 | 193.7 | 2.08× faster |
| right shift | 3 elements | 409.9 | 196.7 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| bitwise not | 1,024 elements | 641.0 | 305.7 | 2.10× faster |
| copy | 3 elements | 583.5 | 278.0 | 2.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,795.3 | 8,475.2 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,688.5 | 1,279.4 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,600.5 | 11,700.0 | 2.10× faster |
| hypot | 3 elements | 416.4 | 198.0 | 2.10× faster |
| bitwise invert | 1,024 elements | 656.0 | 311.9 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer pow | 3 elements, int64 | 410.5 | 194.8 | 2.11× faster |
| tan | 3 elements | 396.0 | 187.9 | 2.11× faster |
| integer divmod | 3 elements, int64 | 1,008.2 | 477.7 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,750.1 | 2,250.0 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| arccos | 3 elements | 403.7 | 190.8 | 2.12× faster |
| logical and | 3 elements | 407.4 | 192.5 | 2.12× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,440.0 | 680.0 | 2.12× faster |
| cos | 3 elements | 400.7 | 189.2 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,250.5 | 10,500.0 | 2.12× faster |
| repeat | 1,024 elements | 2,987.0 | 1,409.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,150.0 | 2,900.0 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 9,000.0 | 2.12× faster |
| Array method: flatten | 1,024 elements | 528.3 | 248.9 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 411.4 | 193.7 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: negative | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| integer greater | 3 elements, int64 | 410.5 | 193.1 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,750.0 | 2,700.0 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| invert | 1,024 elements | 652.2 | 305.8 | 2.13× faster |
| integer less equal | 3 elements, int64 | 414.0 | 194.1 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 370.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| column stack | 1,024 elements | 3,213.0 | 1,503.0 | 2.14× faster |
| integer equal | 3 elements, int64 | 412.5 | 192.6 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| signbit | 3 elements | 420.0 | 196.0 | 2.14× faster |
| bitwise or | 3 elements | 401.5 | 187.3 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 7,229.9 | 3,366.5 | 2.15× faster |
| isinf | 3 elements | 463.0 | 215.5 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,350.0 | 9,000.0 | 2.15× faster |
| integer less | 3 elements, int64 | 409.1 | 190.1 | 2.15× faster |
| left shift | 3 elements | 403.9 | 187.6 | 2.15× faster |
| interp.periodic | 1,024 elements | 38,804.5 | 18,015.2 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 416.5 | 193.3 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.5 | 2.16× faster |
| integer multiply | 3 elements, int64 | 406.7 | 188.5 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 836.5 | 387.5 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 422.1 | 195.4 | 2.16× faster |
| integer add | 3 elements, int64 | 404.3 | 187.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,901.0 | 9,200.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,400.0 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.1 | 360.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,650.5 | 2,600.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 425.2 | 195.4 | 2.18× faster |
| integer mod | 3 elements, int64 | 429.3 | 196.8 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,200.0 | 2.18× faster |
| arange | 3 elements | 484.4 | 222.0 | 2.18× faster |
| integer subtract | 3 elements, int64 | 404.6 | 184.9 | 2.19× faster |
| clip | 1,024 elements | 3,168.2 | 1,445.9 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,650.5 | 8,500.5 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,800.5 | 11,300.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 431.4 | 196.4 | 2.20× faster |
| integer minimum | 3 elements, int64 | 410.9 | 187.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,000.0 | 2.20× faster |
| greater | 3 elements | 421.0 | 191.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,500.5 | 10,200.0 | 2.21× faster |
| operator.matmul | 1,024 elements | 904.5 | 410.0 | 2.21× faster |
| not equal | 3 elements | 425.4 | 192.6 | 2.21× faster |
| floor | 3 elements | 415.5 | 188.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,301.0 | 11,400.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,550.0 | 2,050.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,200.5 | 11,800.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| equal | 3 elements | 421.6 | 189.5 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| logical not | 3 elements | 385.1 | 172.9 | 2.23× faster |
| nonzero | 1,024 elements | 3,323.5 | 1,487.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,900.0 | 8,450.5 | 2.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,100.0 | 2.24× faster |
| Arguments: tobytes order | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,410.1 | 2,410.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.5 | 11,800.0 | 2.25× faster |
| negative | 1,024 elements | 683.9 | 304.5 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| Output reuse: fabs | 8 × 3, float64 | 495.0 | 220.0 | 2.25× faster |
| dot | 1,024 elements | 813.6 | 361.2 | 2.25× faster |
| integer not equal | 3 elements, int64 | 438.6 | 194.5 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,200.0 | 9,400.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 3,500.0 | 2.26× faster |
| bitwise xor | 3 elements | 419.1 | 185.6 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| ceil | 3 elements | 428.8 | 189.4 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,850.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 391.0 | 172.0 | 2.27× faster |
| invert | 3 elements | 391.3 | 171.9 | 2.28× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,760.0 | 2,530.0 | 2.28× faster |
| bitwise not | 3 elements | 389.1 | 170.9 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,500.0 | 2.28× faster |
| bitwise invert | 3 elements | 390.6 | 171.3 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.5 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.5 | 700.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 416.7 | 182.0 | 2.29× faster |
| sin | 1,024 elements | 5,989.7 | 2,614.5 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 385.5 | 168.1 | 2.29× faster |
| Output reuse: take | 8 × 3, float64 | 2,110.1 | 920.1 | 2.29× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,690.0 | 1,170.0 | 2.30× faster |
| integer positive | 3 elements, int64 | 388.8 | 169.1 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| positive | 3 elements | 389.1 | 168.8 | 2.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 650.0 | 2.31× faster |
| abs | 1,024 elements | 684.3 | 295.7 | 2.31× faster |
| sign | 3 elements | 407.4 | 176.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 388.4 | 167.5 | 2.32× faster |
| greater equal | 3 elements | 442.2 | 190.7 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,100.0 | 2.32× faster |
| inner | 1,024 elements | 984.0 | 423.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 7,800.5 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.5 | 4,200.0 | 2.33× faster |
| divmod | 3 elements | 1,018.1 | 435.2 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 701.8 | 299.2 | 2.35× faster |
| Array method: all | 1,024 elements | 1,672.4 | 711.1 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| nonzero | 3 elements | 706.0 | 300.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 7,900.0 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.5 | 9,700.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 760.0 | 320.0 | 2.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 760.0 | 320.0 | 2.38× faster |
| isneginf | 1,024 elements | 1,986.0 | 835.0 | 2.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,630.0 | 685.0 | 2.38× faster |
| absolute | 1,024 elements | 704.3 | 295.7 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| amin | 1,024 elements | 2,548.0 | 1,067.4 | 2.39× faster |
| array split | 1,024 elements | 9,570.1 | 4,001.1 | 2.39× faster |
| copysign | 1,024 elements | 1,372.5 | 573.5 | 2.39× faster |
| sqrt | 3 elements | 370.6 | 154.8 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 365.9 | 152.7 | 2.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,150.0 | 3,400.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,550.5 | 2,300.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 368.1 | 152.4 | 2.42× faster |
| squared length | 1,024 elements | 861.5 | 354.8 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,720.0 | 1,120.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| integer mod | 1,024 elements, int64 | 7,979.6 | 3,275.4 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 466.5 | 190.7 | 2.45× faster |
| operator.right shift | 3 elements | 461.5 | 188.4 | 2.45× faster |
| less equal | 3 elements | 496.3 | 202.6 | 2.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,600.5 | 9,600.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 650.0 | 2.46× faster |
| amax | 1,024 elements | 2,085.0 | 846.4 | 2.46× faster |
| absolute | 3 elements | 395.5 | 160.5 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.5 | 1,400.0 | 2.46× faster |
| result type | 3 elements | 273.4 | 110.9 | 2.47× faster |
| squared distance | 1,024 elements | 1,953.6 | 792.3 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 466.6 | 189.1 | 2.47× faster |
| result type | 1,024 elements | 273.5 | 110.8 | 2.47× faster |
| integer operator.bitwise or | 3 elements, int64 | 463.3 | 187.6 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 476.0 | 192.5 | 2.47× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,800.0 | 8,000.0 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 464.2 | 187.3 | 2.48× faster |
| integer operator.greater equal | 3 elements, int64 | 470.3 | 189.7 | 2.48× faster |
| integer operator.equal | 3 elements, int64 | 469.8 | 189.2 | 2.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 779.6 | 313.5 | 2.49× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,900.0 | 9,600.5 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,900.0 | 11,200.5 | 2.49× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 285.0 | 2.49× faster |
| where | 1,024 elements | 1,823.7 | 731.4 | 2.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 700.5 | 2.50× faster |
| Array method: min | 3 elements | 660.6 | 264.3 | 2.50× faster |
| operator.left shift | 3 elements | 466.9 | 186.8 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.5 | 600.0 | 2.50× faster |
| abs | 3 elements | 398.9 | 159.5 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 486.8 | 193.8 | 2.51× faster |
| random.randint | 1,024 elements | 14,212.7 | 5,652.6 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,050.0 | 3,200.5 | 2.52× faster |
| operator.floordiv | 3 elements | 489.5 | 194.6 | 2.52× faster |
| integer operator.bitwise and | 3 elements, int64 | 466.9 | 185.3 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,700.0 | 7,800.0 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,650.0 | 4,200.0 | 2.54× faster |
| integer operator.add | 3 elements, int64 | 461.3 | 181.9 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,150.5 | 7,550.0 | 2.54× faster |
| integer operator.not equal | 3 elements, int64 | 480.8 | 189.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| column stack | 3 elements | 2,102.0 | 827.5 | 2.54× faster |
| shape | 3 elements | 307.5 | 121.0 | 2.54× faster |
| cumprod | 1,024 elements | 5,652.0 | 2,223.6 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,850.5 | 2,300.0 | 2.54× faster |
| integer divmod | 1,024 elements, int64 | 9,559.0 | 3,753.3 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,000.5 | 5,100.0 | 2.55× faster |
| shape | 1,024 elements | 307.5 | 120.5 | 2.55× faster |
| operator.xor | 3 elements | 477.6 | 186.9 | 2.56× faster |
| bool | scalar 3 | 308.0 | 120.5 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 2,600.5 | 2.56× faster |
| nanmax | 1,024 elements, finite/NaN | 3,628.0 | 1,417.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 469.3 | 183.1 | 2.56× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,180.0 | 850.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| vstack | 1,024 elements | 2,995.5 | 1,167.5 | 2.57× faster |
| bool | scalar 1,024 | 308.0 | 120.0 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 464.1 | 180.7 | 2.57× faster |
| Array method: max | 3 elements | 674.6 | 262.6 | 2.57× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,500.0 | 7,200.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| integer remainder | 1,024 elements, int64 | 7,951.6 | 3,091.6 | 2.57× faster |
| in-place mod | 1,024 elements | 8,500.0 | 3,300.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,600.0 | 2.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,835.0 | 1,100.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D vector unary plus | pre-existing rows | 404.8 | 156.7 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: hypot | 8 × 3, float64 | 930.0 | 360.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.5 | 1,200.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,950.0 | 2,300.0 | 2.59× faster |
| 3D vector unary plus | pre-existing rows | 403.1 | 155.4 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,855.1 | 1,100.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| reshape | 1,024 elements | 895.0 | 344.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.5 | 2,300.0 | 2.61× faster |
| array equiv | 1,024 elements | 2,677.5 | 1,026.0 | 2.61× faster |
| operator.divmod | 1,024 elements | 9,782.5 | 3,737.1 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,901.0 | 9,500.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,651.0 | 9,400.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,100.1 | 800.0 | 2.63× faster |
| Output reuse: round | 8 × 3, float64 | 1,340.0 | 510.0 | 2.63× faster |
| unravel index | 3 elements | 1,005.0 | 382.0 | 2.63× faster |
| array split | 3 elements | 8,528.1 | 3,240.5 | 2.63× faster |
| Output reuse: take | 512 × 3, float64 | 4,240.1 | 1,610.0 | 2.63× faster |
| nanmin | 1,024 elements, finite/NaN | 3,689.5 | 1,399.5 | 2.64× faster |
| split | 1,024 elements | 10,757.1 | 4,080.1 | 2.64× faster |
| prod | 1,024 elements | 3,184.5 | 1,207.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,250.0 | 3,500.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| copy | 1,024 elements | 847.5 | 320.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,189.2 | 3,081.5 | 2.66× faster |
| flatnonzero | 1,024 elements | 4,034.1 | 1,515.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 436.0 | 163.3 | 2.67× faster |
| negative | 3 elements | 427.6 | 159.9 | 2.67× faster |
| eye | 2 × 2 | 1,223.5 | 457.5 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 442.4 | 165.4 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,301.0 | 7,200.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 6,700.0 | 2.69× faster |
| array equal | 1,024 elements | 2,293.0 | 853.5 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,650.5 | 8,800.0 | 2.69× faster |
| diag | 32 elements | 1,586.5 | 589.5 | 2.69× faster |
| integer operator.invert | 3 elements, int64 | 442.5 | 164.4 | 2.69× faster |
| random.rand | 3 elements | 765.0 | 284.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: fmin | 8 × 3, float64 | 760.0 | 280.0 | 2.71× faster |
| less | 3 elements | 556.9 | 204.9 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| vstack | 3 elements | 2,279.5 | 834.5 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,340.0 | 490.0 | 2.73× faster |
| Arguments: interp period | 512 elements | 19,440.3 | 7,105.0 | 2.74× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,170.1 | 790.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: fmax | 8 × 3, float64 | 770.0 | 280.0 | 2.75× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,780.0 | 1,010.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,450.0 | 2.76× faster |
| integer operator.absolute | 3 elements, int64 | 445.0 | 161.3 | 2.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.1 | 250.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,350.5 | 8,800.0 | 2.77× faster |
| diag | 3 elements | 1,363.5 | 492.5 | 2.77× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,110.0 | 760.0 | 2.78× faster |
| 3D vector negation | pre-existing rows | 417.5 | 150.3 | 2.78× faster |
| 2D vector negation | pre-existing rows | 417.2 | 149.9 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,250.0 | 6,900.0 | 2.79× faster |
| Array method: prod | 3 elements | 834.0 | 298.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,130.1 | 1,470.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 760.0 | 270.0 | 2.81× faster |
| split | 3 elements | 9,398.1 | 3,330.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,270.0 | 1,510.1 | 2.83× faster |
| Array method: sum | 1,024 elements | 968.0 | 341.8 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 25,600.0 | 9,000.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 260.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,400.5 | 2,600.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,800.5 | 9,400.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,800.5 | 9,700.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.5 | 1,700.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 1,064.5 | 368.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| arcsinh | 1,024 elements | 18,649.8 | 6,416.1 | 2.91× faster |
| integer divide | 3 elements, int64 | 952.9 | 327.6 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,600.0 | 3,300.0 | 2.91× faster |
| round.decimals | 3 elements | 3,184.0 | 1,091.5 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 2,860.0 | 980.0 | 2.92× faster |
| around.decimals | 3 elements | 3,127.5 | 1,070.5 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| integer true divide | 3 elements, int64 | 956.5 | 326.8 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| transpose | 16 × 64 | 548.0 | 187.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,450.5 | 9,000.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| count nonzero | 3 elements | 410.5 | 139.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 250.0 | 2.96× faster |
| Output reuse: not equal | 8 × 3, float64 | 740.0 | 250.0 | 2.96× faster |
| transpose | 1 × 3 | 550.5 | 185.5 | 2.97× faster |
| integer floor divide | 1,024 elements, int64 | 8,073.7 | 2,715.8 | 2.97× faster |
| cos | 1,024 elements | 6,901.8 | 2,315.6 | 2.98× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,270.0 | 760.0 | 2.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.5 | 1,400.0 | 3.00× faster |
| array equiv | 3 elements | 1,903.5 | 633.5 | 3.00× faster |
| operator.floordiv | 1,024 elements | 8,152.9 | 2,690.3 | 3.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,950.0 | 4,600.0 | 3.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,975.1 | 1,640.1 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 724.7 | 238.7 | 3.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| interp.unordered | 3 elements | 888.5 | 291.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| arccos | 1,024 elements | 6,859.8 | 2,228.3 | 3.08× faster |
| integer operator.positive | 1,024 elements, int64 | 718.1 | 231.9 | 3.10× faster |
| eye | 32 × 32 | 1,709.0 | 551.5 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.0 | 1,500.0 | 3.10× faster |
| reshape | 3 elements | 903.5 | 291.0 | 3.10× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 511.5 | 164.5 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 1,120.0 | 360.0 | 3.11× faster |
| Output reuse: clip | 8 × 3, float64 | 2,435.0 | 780.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,150.0 | 3.13× faster |
| rad2deg | 1,024 elements | 1,838.6 | 587.2 | 3.13× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,475.1 | 790.0 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,400.5 | 8,100.0 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,601.0 | 9,100.0 | 3.14× faster |
| Arguments: index range | 512 × 3, float64 | 28,470.4 | 9,050.2 | 3.15× faster |
| degrees | 1,024 elements | 1,857.7 | 589.9 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.5 | 1,600.0 | 3.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,001.0 | 1,900.5 | 3.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| isposinf | 1,024 elements | 2,487.0 | 783.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| integer operator.true divide | 3 elements, int64 | 971.5 | 304.5 | 3.19× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 23,000.5 | 7,200.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Array method: any | 3 elements | 1,396.5 | 436.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.5 | 1,900.0 | 3.21× faster |
| int64 | scalar 1,024 | 377.5 | 117.5 | 3.21× faster |
| Output reuse: less equal | 8 × 3, float64 | 740.1 | 230.0 | 3.22× faster |
| interp | 3 elements | 993.5 | 308.5 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,350.0 | 1,040.0 | 3.22× faster |
| stack | 1,024 elements | 3,418.4 | 1,060.5 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,550.5 | 1,100.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| int64 | scalar 3 | 378.0 | 117.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| fliplr | 1,024 elements | 468.0 | 144.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.5 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.5 | 1,200.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,100.0 | 8,600.0 | 3.27× faster |
| intp | scalar 3 | 382.5 | 117.0 | 3.27× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 700.0 | 3.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,001.0 | 7,900.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,601.0 | 1,700.0 | 3.29× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.5 | 500.0 | 3.30× faster |
| fliplr | 3 elements | 476.5 | 144.0 | 3.31× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,430.0 | 430.1 | 3.32× faster |
| tan | 1,024 elements | 8,562.2 | 2,570.7 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,800.1 | 540.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,850.0 | 550.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.0 | 1,500.0 | 3.37× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 19,120.3 | 5,665.1 | 3.38× faster |
| intp | scalar 1,024 | 395.5 | 117.0 | 3.38× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,400.3 | 8,670.1 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,950.5 | 3,800.0 | 3.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| trace | 1 × 3 | 1,417.0 | 415.0 | 3.41× faster |
| count nonzero | 1,024 elements | 931.0 | 271.5 | 3.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,150.0 | 1,500.0 | 3.43× faster |
| ravel multi index | 3 elements | 1,046.5 | 303.5 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 4,100.0 | 3.46× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,800.5 | 8,600.5 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| diff | 1,024 elements | 3,388.5 | 974.0 | 3.48× faster |
| trace | 32 × 32 | 1,521.5 | 436.5 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,980.0 | 565.0 | 3.50× faster |
| Array protocol: iter | 3 int64 elements | 802.5 | 228.9 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,700.0 | 3.51× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,890.1 | 2,530.0 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,101.0 | 9,950.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,600.0 | 3.53× faster |
| Array protocol: iter | 1,024 int64 elements | 37,039.0 | 10,495.1 | 3.53× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,910.0 | 540.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,250.0 | 4,000.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,900.0 | 3.56× faster |
| outer | 1,024 elements | 11,767.2 | 3,300.5 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.1 | 1,335.0 | 3.57× faster |
| array equal | 3 elements | 1,681.0 | 469.5 | 3.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,420.0 | 675.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 4,100.0 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| searchsorted | 1,024 elements | 14,334.2 | 3,976.0 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,400.0 | 3.61× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,620.1 | 2,110.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,950.5 | 2,200.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,935.0 | 1,360.0 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| matmul | 3 elements | 808.5 | 221.8 | 3.65× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,600.1 | 980.0 | 3.67× faster |
| frombuffer.offset | 1,024 elements | 695.5 | 189.0 | 3.68× faster |
| Array method: sum | 3 elements | 661.3 | 179.7 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| distance | 1,024 elements | 3,184.2 | 856.8 | 3.72× faster |
| stack | 3 elements | 2,520.1 | 676.8 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,300.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,350.5 | 4,100.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,750.5 | 1,000.0 | 3.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,650.1 | 970.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,280.0 | 340.0 | 3.76× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,250.0 | 3,500.0 | 3.79× faster |
| flatnonzero | 3 elements | 1,522.5 | 402.0 | 3.79× faster |
| Output reuse: sum | 512 × 3, float64 | 9,135.1 | 2,410.1 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,550.0 | 3,300.0 | 3.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.0 | 260.0 | 3.81× faster |
| cumsum | 1,024 elements | 4,686.6 | 1,228.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,300.0 | 340.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,400.0 | 3,500.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,951.0 | 3,900.0 | 3.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 41,876.5 | 10,883.1 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 3,300.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,400.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: radians | 512 × 3, float64 | 2,430.0 | 630.0 | 3.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 1,450.0 | 3.86× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,825.1 | 990.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 3,400.0 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,300.0 | 3.88× faster |
| broadcast shapes | 3 elements | 1,376.0 | 353.0 | 3.90× faster |
| frombuffer.offset | 3 elements | 716.5 | 183.5 | 3.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,450.0 | 3,700.0 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| diff | 3 elements | 2,764.0 | 707.0 | 3.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,775.1 | 1,220.0 | 3.91× faster |
| positive | 1,024 elements | 902.0 | 229.7 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,200.0 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,800.5 | 3,500.0 | 3.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,200.5 | 3,600.0 | 3.94× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,365.1 | 2,880.0 | 3.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,000.0 | 3,800.0 | 3.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,201.0 | 3,850.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.5 | 3,900.0 | 3.95× faster |
| full | 1,024 elements | 1,120.0 | 283.5 | 3.95× faster |
| identity | 2 × 2 | 1,981.0 | 500.5 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,100.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,500.5 | 3,400.0 | 3.97× faster |
| broadcast arrays | 3 elements | 1,638.0 | 412.5 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.5 | 3,600.0 | 3.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.5 | 1,200.0 | 4.00× faster |
| rollaxis | 1 × 3 | 868.5 | 216.0 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,000.0 | 4.03× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,120.1 | 1,020.0 | 4.04× faster |
| integer operator.matmul | 3 elements, int64 | 818.4 | 202.5 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,450.0 | 3,800.0 | 4.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,018.0 | 249.3 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,500.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,900.0 | 2,900.0 | 4.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,780.1 | 920.0 | 4.11× faster |
| where | 3 elements | 915.4 | 222.7 | 4.11× faster |
| identity | 32 × 32 | 2,478.5 | 602.5 | 4.11× faster |
| moveaxis | 1 × 3 | 3,645.6 | 885.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,497.0 | 363.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,850.0 | 3,600.0 | 4.12× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,040.7 | 251.5 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,940.0 | 1,190.0 | 4.15× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,050.3 | 252.7 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,200.0 | 4.17× faster |
| Array method: any | 1,024 elements | 1,847.5 | 443.0 | 4.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,635.2 | 2,550.0 | 4.17× faster |
| broadcast arrays | 1,024 elements | 1,679.5 | 402.5 | 4.17× faster |
| rollaxis | 16 × 64 | 883.0 | 211.0 | 4.18× faster |
| Arguments: searchsorted right | 512 elements | 1,430.0 | 340.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,350.0 | 3,400.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| Arguments: searchsorted right | 8 elements | 1,230.0 | 290.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| full like | 1,024 elements | 1,338.0 | 314.5 | 4.25× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,081.0 | 253.2 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,230.1 | 990.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.5 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,800.0 | 4.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,400.0 | 4.29× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 350.0 | 4.29× faster |
| ix  | 1,024 elements | 3,167.1 | 736.3 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| interp.unordered | 1,024 elements | 57,271.8 | 13,272.2 | 4.32× faster |
| hstack | 1,024 elements | 2,482.1 | 571.4 | 4.34× faster |
| moveaxis | 16 × 64 | 3,774.6 | 867.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| ix  | 3 elements | 3,140.8 | 718.9 | 4.37× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,750.2 | 2,460.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| vecdot | 3 elements | 770.0 | 175.5 | 4.39× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,110.2 | 253.0 | 4.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,900.0 | 1,800.0 | 4.39× faster |
| fabs | 1,024 elements | 1,822.5 | 414.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,600.0 | 4.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,285.4 | 7,270.1 | 4.44× faster |
| linspace: dtype=int64 | 512 samples | 8,440.1 | 1,900.0 | 4.44× faster |
| full | 3 elements | 804.0 | 180.5 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.5 | 650.0 | 4.46× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,520.0 | 340.0 | 4.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,127.1 | 251.6 | 4.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,530.0 | 340.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| all | 1,024 elements | 2,933.7 | 647.1 | 4.53× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,850.5 | 9,200.0 | 4.55× faster |
| ones | 1,024 elements | 1,362.4 | 298.7 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,600.0 | 4.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,149.8 | 251.9 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,138.4 | 248.9 | 4.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,580.1 | 1,000.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,520.0 | 330.1 | 4.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,161.1 | 252.0 | 4.61× faster |
| ones like | 1,024 elements | 1,912.5 | 415.0 | 4.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,155.1 | 1,550.0 | 4.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,192.1 | 258.0 | 4.62× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,242.9 | 268.3 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 891.2 | 191.9 | 4.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,535.0 | 760.0 | 4.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,630.1 | 995.0 | 4.65× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,265.0 | 700.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,430.1 | 520.0 | 4.67× faster |
| Output reuse: std | 512 × 3, float64 | 31,335.4 | 6,695.1 | 4.68× faster |
| take | 3 elements | 1,303.5 | 278.5 | 4.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,200.9 | 256.1 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,380.0 | 720.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.5 | 700.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,700.1 | 2,050.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 3D vector subtraction | existing row, tuple as left operand | 923.5 | 195.1 | 4.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,155.4 | 243.3 | 4.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 1,000.0 | 4.75× faster |
| Output reuse: var | 512 × 3, float64 | 30,040.4 | 6,310.1 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 902.5 | 189.4 | 4.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,870.2 | 2,070.0 | 4.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| unique: return index | 512 elements | 16,295.2 | 3,415.1 | 4.77× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,220.1 | 255.7 | 4.77× faster |
| 2D vector cross product | pre-existing rows | 516.9 | 108.1 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,600.0 | 750.0 | 4.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 924.2 | 192.5 | 4.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 3D vector addition | existing row, tuple as right operand | 908.0 | 188.2 | 4.82× faster |
| array | 1,024 elements | 29,016.4 | 6,013.4 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,001.0 | 1,450.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.5 | 1,500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.5 | 1,500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| Arguments: index range | 8 × 3, float64 | 3,010.1 | 620.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D vector addition | existing row, tuple as left operand | 921.3 | 189.6 | 4.86× faster |
| Arguments: std correction | 512 × 3, float64 | 31,715.4 | 6,525.1 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.1 | 310.0 | 4.87× faster |
| unique: return counts | 512 elements | 16,915.2 | 3,470.1 | 4.87× faster |
| 2D vector subtraction | existing row, tuple as left operand | 930.4 | 190.7 | 4.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,375.2 | 3,140.1 | 4.90× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,230.0 | 455.0 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 904.6 | 184.5 | 4.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 900.4 | 183.4 | 4.91× faster |
| Arguments: var correction | 512 × 3, float64 | 31,530.4 | 6,420.1 | 4.91× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,870.0 | 580.0 | 4.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,110.1 | 830.0 | 4.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,250.5 | 4.96× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 250.0 | 4.96× faster |
| radians | 1,024 elements | 1,862.5 | 374.9 | 4.97× faster |
| 2D vector addition | existing row, tuple as right operand | 921.9 | 185.4 | 4.97× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 5,100.0 | 4.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,035.0 | 810.0 | 4.98× faster |
| expand dims | 1,024 elements | 2,095.5 | 420.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,550.0 | 510.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.5 | 600.0 | 5.00× faster |
| repeat | 3 elements | 1,194.0 | 238.5 | 5.01× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,610.1 | 720.0 | 5.01× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 5,300.0 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 942.0 | 187.6 | 5.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 939.2 | 187.0 | 5.02× faster |
| Arguments: unique equal nan | 512 elements | 14,200.2 | 2,820.1 | 5.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 944.8 | 187.5 | 5.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.5 | 1,150.0 | 5.04× faster |
| indices | 32 × 32 | 3,959.6 | 783.5 | 5.05× faster |
| deg2rad | 1,024 elements | 1,856.2 | 367.2 | 5.06× faster |
| 3D vector addition | existing row, tuple as left operand | 966.3 | 191.1 | 5.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,595.0 | 710.0 | 5.06× faster |
| Arguments: std dtype | 512 × 3, float64 | 32,105.4 | 6,340.1 | 5.06× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,040.2 | 1,785.0 | 5.06× faster |
| expand dims | 3 elements | 2,178.0 | 430.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.5 | 1,400.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.5 | 1,300.0 | 5.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,050.5 | 600.0 | 5.08× faster |
| cross | 1,024 × 3 | 31,393.4 | 6,162.9 | 5.09× faster |
| operator.matmul | 3 elements | 806.5 | 158.0 | 5.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 32,965.4 | 6,410.1 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,350.0 | 650.0 | 5.15× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,875.4 | 5,990.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.5 | 600.0 | 5.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,330.0 | 450.0 | 5.18× faster |
| inner | 3 elements | 821.0 | 158.0 | 5.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,201.0 | 1,000.0 | 5.20× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 240.0 | 5.21× faster |
| full like | 3 elements | 1,048.0 | 201.0 | 5.21× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,915.1 | 1,515.1 | 5.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,660.0 | 700.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 650.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,675.0 | 700.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 34,230.5 | 6,470.1 | 5.29× faster |
| outer | 3 elements | 2,158.5 | 407.5 | 5.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,300.0 | 430.0 | 5.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| Array method: all | 3 elements | 1,268.6 | 235.8 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,200.5 | 4,300.0 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,250.5 | 600.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,825.0 | 520.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.5 | 1,000.0 | 5.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,690.0 | 860.0 | 5.45× faster |
| meshgrid | two 32-element vectors | 17,369.2 | 3,178.5 | 5.46× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 1,014.0 | 185.5 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.5 | 1,000.0 | 5.50× faster |
| linalg.det | 32 × 32 | 10,881.1 | 1,971.4 | 5.52× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,480.0 | 630.0 | 5.52× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,391.5 | 250.0 | 5.57× faster |
| determinant | 32 × 32 | 10,966.1 | 1,967.7 | 5.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,250.1 | 1,470.0 | 5.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,740.1 | 310.0 | 5.61× faster |
| Output reuse: mean | 512 × 3, float64 | 13,075.2 | 2,320.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=bool | 512 elements | 1,420.0 | 250.0 | 5.68× faster |
| zeros like: dtype=int | 8 elements | 1,310.0 | 230.0 | 5.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 9,040.1 | 1,580.0 | 5.72× faster |
| broadcast to | 1,024 elements | 3,282.0 | 573.5 | 5.72× faster |
| broadcast to | 3 elements | 3,224.0 | 562.0 | 5.74× faster |
| in-place right shift | 3 elements | 1,150.0 | 200.0 | 5.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,760.0 | 305.0 | 5.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,860.9 | 12,430.1 | 5.78× faster |
| 2D vector dot product | pre-existing rows | 654.8 | 113.1 | 5.79× faster |
| ravel multi index | 1,024 elements | 4,929.6 | 851.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,860.1 | 1,350.0 | 5.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| Array method: mean | 1,024 elements | 3,383.0 | 574.5 | 5.89× faster |
| zeros like: dtype=float | 512 elements | 1,600.1 | 270.0 | 5.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,530.1 | 590.0 | 5.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| zeros like: dtype=int | 512 elements | 1,580.0 | 260.0 | 6.08× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,300.0 | 8,600.0 | 6.08× faster |
| Output reuse: ptp | 512 × 3, float64 | 38,310.5 | 6,285.1 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,340.1 | 1,200.0 | 6.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,760.8 | 10,545.1 | 6.14× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,642.7 | 266.3 | 6.17× faster |
| 2D vector squared length | pre-existing rows | 770.9 | 124.9 | 6.17× faster |
| random.uniform | 3 elements | 2,098.0 | 339.0 | 6.19× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,600.2 | 2,350.1 | 6.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,000.0 | 3,700.0 | 6.22× faster |
| linspace: dtype=float64 | 512 samples | 6,980.1 | 1,120.0 | 6.23× faster |
| std | 1,024 elements | 13,923.2 | 2,227.5 | 6.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,515.1 | 880.0 | 6.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,301.0 | 8,600.0 | 6.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 950.0 | 6.32× faster |
| dot | 3 elements | 693.7 | 109.8 | 6.32× faster |
| 3D vector dot product | pre-existing rows | 659.7 | 104.3 | 6.33× faster |
| around | 3 elements | 1,356.0 | 214.0 | 6.34× faster |
| 3D vector squared length | pre-existing rows | 703.5 | 110.9 | 6.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 77,040.9 | 12,140.2 | 6.35× faster |
| sum | 1,024 elements | 2,231.1 | 351.1 | 6.35× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,095.8 | 10,200.1 | 6.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.5 | 500.0 | 6.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,740.0 | 270.0 | 6.44× faster |
| Array protocol: contains | 1,024 int64 elements | 2,359.3 | 364.3 | 6.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.5 | 500.0 | 6.50× faster |
| argsort | 3 elements, non-monotonic | 1,673.5 | 256.0 | 6.54× faster |
| hstack | 3 elements | 1,703.3 | 260.1 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| meshgrid | two 3-element vectors | 15,772.7 | 2,400.0 | 6.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,590.1 | 845.0 | 6.62× faster |
| Arguments: interp period | 8 elements | 11,240.2 | 1,680.0 | 6.69× faster |
| ptp | 3 elements | 2,621.0 | 389.5 | 6.73× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,690.0 | 840.0 | 6.77× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 450.0 | 6.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,695.1 | 835.1 | 6.82× faster |
| Output reuse: sum | 8 × 3, float64 | 2,260.0 | 330.0 | 6.85× faster |
| ones | 3 elements | 995.2 | 145.2 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.5 | 700.0 | 6.86× faster |
| Output reuse: amin | 512 × 3, float64 | 18,725.2 | 2,720.1 | 6.88× faster |
| argmax | 3 elements | 1,423.0 | 206.0 | 6.91× faster |
| nansum | 1,024 elements, finite/NaN | 8,942.1 | 1,293.5 | 6.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,450.0 | 1,800.0 | 6.92× faster |
| Output reuse: amax | 512 × 3, float64 | 19,040.2 | 2,740.0 | 6.95× faster |
| Output reuse: prod | 512 × 3, float64 | 8,790.1 | 1,260.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 700.0 | 7.00× faster |
| Output reuse: prod | 8 × 3, float64 | 2,100.0 | 300.0 | 7.00× faster |
| isneginf | 3 elements | 1,320.0 | 186.0 | 7.10× faster |
| squared length | 3 elements | 764.3 | 107.6 | 7.10× faster |
| Array method: mean | 3 elements | 2,915.5 | 406.5 | 7.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,880.3 | 2,770.0 | 7.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,940.0 | 270.1 | 7.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 550.0 | 7.27× faster |
| argwhere | 1,024 elements | 6,655.4 | 913.7 | 7.28× faster |
| diagflat | 32 elements | 4,947.1 | 678.0 | 7.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,865.1 | 940.0 | 7.30× faster |
| ones like | 3 elements | 1,433.5 | 195.5 | 7.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,860.2 | 2,705.1 | 7.34× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,170.1 | 1,110.0 | 7.36× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| Output reuse: amin | 8 × 3, float64 | 2,445.0 | 330.0 | 7.41× faster |
| zeros like | 3 elements | 1,157.7 | 155.7 | 7.44× faster |
| argmin | 3 elements | 1,532.5 | 205.5 | 7.46× faster |
| linspace: dtype=bool | 512 samples | 7,855.1 | 1,050.0 | 7.48× faster |
| searchsorted | 3 elements | 1,234.0 | 162.5 | 7.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,235.0 | 425.0 | 7.61× faster |
| zeros like | 1,024 elements | 1,601.2 | 210.1 | 7.62× faster |
| Output reuse: amax | 8 × 3, float64 | 2,490.0 | 325.0 | 7.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 1,455.7 | 188.6 | 7.72× faster |
| cumsum | 3 elements | 2,072.5 | 268.0 | 7.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,430.1 | 830.0 | 7.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| interp.periodic | 3 elements | 11,317.2 | 1,456.5 | 7.77× faster |
| Output reuse: all | 8 × 3, float64 | 2,415.0 | 310.0 | 7.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,400.0 | 2,100.0 | 7.81× faster |
| Output reuse: any | 8 × 3, float64 | 2,355.0 | 300.0 | 7.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| round | 3 elements | 1,347.4 | 168.0 | 8.02× faster |
| Array protocol: repr | 1,024 int64 elements | 45,539.2 | 5,675.5 | 8.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,100.0 | 2,000.0 | 8.05× faster |
| diagflat | 3 elements | 4,740.6 | 584.5 | 8.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 29,070.4 | 3,560.1 | 8.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,200.0 | 1,950.0 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,995.1 | 240.0 | 8.31× faster |
| linspace: endpoint=False | 512 samples | 5,700.0 | 680.1 | 8.38× faster |
| linspace: dtype=int64 | 8 samples | 6,965.1 | 830.0 | 8.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 65,835.8 | 7,715.1 | 8.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,685.1 | 780.0 | 8.57× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,600.1 | 770.0 | 8.57× faster |
| indices | 2 × 2 | 2,921.5 | 340.5 | 8.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,075.8 | 7,465.1 | 8.58× faster |
| linspace | 1,024 elements | 6,988.7 | 813.3 | 8.59× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,470.7 | 6,880.1 | 8.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 66,620.8 | 7,660.1 | 8.70× faster |
| isclose | 1,024 elements | 21,998.8 | 2,522.5 | 8.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,470.1 | 740.0 | 8.74× faster |
| linspace: retstep=True | 512 samples | 6,475.1 | 740.0 | 8.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,200.8 | 6,870.0 | 8.76× faster |
| unique: return index | 8 elements | 6,145.1 | 700.0 | 8.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,505.0 | 285.0 | 8.79× faster |
| prod | 3 elements | 1,885.0 | 214.0 | 8.81× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,995.0 | 340.0 | 8.81× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,880.0 | 440.0 | 8.82× faster |
| mean function: out | 512 × 4 × 3, float64 | 67,020.8 | 7,575.1 | 8.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 67,560.8 | 7,620.1 | 8.87× faster |
| tile | 1,024 elements | 4,583.6 | 515.0 | 8.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,190.8 | 6,870.1 | 8.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,885.8 | 7,465.1 | 8.96× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 64,340.8 | 7,170.1 | 8.97× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 67,065.9 | 7,470.1 | 8.98× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 65,335.8 | 7,275.1 | 8.98× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,605.8 | 6,850.1 | 8.99× faster |
| isposinf | 3 elements | 1,884.5 | 209.0 | 9.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,705.8 | 7,385.0 | 9.03× faster |
| mean | 1,024 elements | 4,030.6 | 442.5 | 9.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 68,380.8 | 7,410.1 | 9.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.0 | 1,300.0 | 9.31× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 68,470.9 | 7,300.1 | 9.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,455.1 | 260.0 | 9.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,510.2 | 1,000.0 | 9.51× faster |
| sum | 3 elements | 1,848.4 | 194.3 | 9.51× faster |
| unique: return index, return counts, return inverse | 512 elements | 39,425.4 | 4,110.1 | 9.59× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,795.1 | 1,120.0 | 9.64× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,415.0 | 250.0 | 9.66× faster |
| Arguments: diff order axis | 8 × 3, float64 | 8,175.1 | 840.0 | 9.73× faster |
| clip | 3 elements | 2,525.0 | 258.0 | 9.79× faster |
| cumprod | 3 elements | 1,871.6 | 188.5 | 9.93× faster |
| Output reuse: all | 512 × 3, float64 | 8,585.1 | 860.0 | 9.98× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,695.0 | 360.0 | 10.26× faster |
| amax | 3 elements | 1,718.1 | 167.3 | 10.27× faster |
| amin | 3 elements | 1,752.2 | 170.3 | 10.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,500.0 | 1,600.0 | 10.31× faster |
| any | 3 elements | 2,736.0 | 262.0 | 10.44× faster |
| Output reuse: any | 512 × 3, float64 | 8,170.1 | 780.0 | 10.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,565.1 | 340.0 | 10.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,500.0 | 2,800.0 | 10.54× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,745.1 | 260.0 | 10.56× faster |
| linspace: dtype=float64 | 8 samples | 6,230.0 | 590.0 | 10.56× faster |
| Arguments: unique options | 512 elements | 39,080.5 | 3,680.0 | 10.62× faster |
| squared distance | 3 elements | 1,265.6 | 118.8 | 10.65× faster |
| linspace: endpoint=False | 8 samples | 4,855.1 | 450.0 | 10.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,201.0 | 1,500.0 | 10.80× faster |
| determinant | 3 × 3 | 3,316.4 | 306.9 | 10.81× faster |
| linalg.det | 3 × 3 | 3,286.6 | 303.9 | 10.81× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,070.0 | 190.0 | 10.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,600.0 | 1,500.0 | 11.07× faster |
| allclose | 1,024 elements | 25,185.8 | 2,231.5 | 11.29× faster |
| linspace: retstep=True | 8 samples | 5,495.0 | 480.0 | 11.45× faster |
| linspace: dtype=bool | 8 samples | 6,910.0 | 600.0 | 11.52× faster |
| 3D vector squared distance | pre-existing rows | 1,304.5 | 113.2 | 11.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,950.5 | 1,200.0 | 11.63× faster |
| 2D vector squared distance | pre-existing rows | 1,304.4 | 111.4 | 11.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,750.0 | 2,700.0 | 11.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,305.0 | 280.0 | 11.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,750.0 | 400.0 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,250.5 | 1,200.0 | 11.88× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,635.1 | 390.0 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.0 | 1,200.0 | 11.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 29,715.4 | 2,480.1 | 11.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 30,135.4 | 2,490.0 | 12.10× faster |
| any | 1,024 elements | 3,210.0 | 264.0 | 12.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 1,200.0 | 12.50× faster |
| 3D vector distance | pre-existing rows | 2,119.5 | 167.9 | 12.62× faster |
| 2D vector distance | pre-existing rows | 2,090.3 | 165.4 | 12.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,200.0 | 1,200.0 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| distance | 3 elements | 2,259.7 | 176.8 | 12.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,005.4 | 2,180.0 | 12.85× faster |
| 2D vector length (norm) | pre-existing rows | 1,511.8 | 117.5 | 12.87× faster |
| 3D vector length (norm) | pre-existing rows | 1,541.7 | 118.9 | 12.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 1,200.0 | 13.00× faster |
| linalg.norm | 3 elements | 1,636.9 | 124.9 | 13.11× faster |
| mean | 3 elements | 3,540.6 | 263.0 | 13.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,100.0 | 13.64× faster |
| unravel index | 1,024 elements | 15,086.7 | 1,087.0 | 13.88× faster |
| all | 3 elements | 2,396.3 | 172.6 | 13.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,030.1 | 290.0 | 13.90× faster |
| nansum | 3 elements, finite/NaN | 5,208.6 | 362.5 | 14.37× faster |
| roll | 1,024 elements | 10,631.1 | 708.5 | 15.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,875.3 | 1,450.0 | 15.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,601.0 | 900.0 | 15.11× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,485.0 | 230.0 | 15.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| Output reuse: mean | 8 × 3, float64 | 4,925.0 | 320.1 | 15.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 900.0 | 15.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,905.1 | 250.0 | 15.62× faster |
| tile | 3 elements | 4,014.6 | 257.0 | 15.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 351,054.6 | 22,130.3 | 15.86× faster |
| normalize | 3 elements | 2,503.0 | 155.6 | 16.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.5 | 800.0 | 16.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,650.0 | 900.0 | 16.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.5 | 900.0 | 16.33× faster |
| 2D vector normalization | pre-existing rows | 2,446.8 | 148.4 | 16.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,250.5 | 800.0 | 16.56× faster |
| Output reuse: var | 8 × 3, float64 | 11,375.1 | 680.0 | 16.73× faster |
| argwhere | 3 elements | 3,238.5 | 192.0 | 16.87× faster |
| nanmax | 3 elements, finite/NaN | 3,273.0 | 187.5 | 17.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,815.1 | 330.0 | 17.62× faster |
| linspace | 3 elements | 5,535.5 | 314.1 | 17.62× faster |
| Output reuse: std | 8 × 3, float64 | 12,235.1 | 690.0 | 17.73× faster |
| roll | 3 elements | 9,819.6 | 547.5 | 17.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| 3D vector normalization | pre-existing rows | 2,705.3 | 148.2 | 18.25× faster |
| Array protocol: contains | 3 int64 elements | 1,878.5 | 101.2 | 18.56× faster |
| nanmin | 3 elements, finite/NaN | 3,310.5 | 177.0 | 18.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 700.0 | 18.86× faster |
| unique: axis=0, return counts | 512 × 2 | 250,203.1 | 12,370.2 | 20.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,150.0 | 600.0 | 20.25× faster |
| Arguments: unique equal nan | 8 elements | 11,210.2 | 550.0 | 20.38× faster |
| random.randint | 3 elements | 6,871.1 | 315.5 | 21.78× faster |
| unique: axis=0, return index | 512 × 2 | 266,728.3 | 12,090.2 | 22.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,400.5 | 600.0 | 22.33× faster |
| unique: return counts | 8 elements | 13,175.2 | 580.0 | 22.72× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,090.2 | 520.0 | 23.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,025.2 | 850.0 | 23.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,500.0 | 700.0 | 23.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,830.2 | 500.0 | 23.66× faster |
| Arguments: var correction | 8 × 3, float64 | 12,840.1 | 540.0 | 23.78× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,600.0 | 600.0 | 26.00× faster |
| Arguments: std correction | 8 × 3, float64 | 13,305.2 | 510.0 | 26.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 290,323.6 | 11,080.1 | 26.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,900.0 | 600.0 | 26.50× faster |
| unique | 3 elements | 9,000.0 | 335.6 | 26.82× faster |
| Arguments: var ddof | 8 × 3, float64 | 16,015.2 | 590.0 | 27.14× faster |
| Arguments: unique options | 8 elements | 23,420.3 | 860.0 | 27.23× faster |
| unique: return index, return counts, return inverse | 8 elements | 24,920.3 | 900.0 | 27.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,100.0 | 600.0 | 28.50× faster |
| isclose | 3 elements | 17,879.7 | 605.0 | 29.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 17,185.2 | 570.1 | 30.14× faster |
| std | 3 elements | 12,063.7 | 375.0 | 32.17× faster |
| allclose | 3 elements | 20,570.3 | 538.5 | 38.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 58,345.8 | 990.0 | 58.94× faster |
| unique: axis=0, return index | 8 × 2 | 54,470.7 | 810.0 | 67.25× faster |
| unique: axis=0, return counts | 8 × 2 | 59,745.7 | 830.0 | 71.98× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 75,641.0 | 1,050.0 | 72.04× faster |
| 3D vector cross product | pre-existing rows | 20,774.3 | 154.3 | 134.64× faster |
| cross | 3 elements | 22,258.3 | 163.2 | 136.39× faster |
| Array protocol: repr | 3 int64 elements | 32,595.4 | 170.1 | 191.62× faster |
| coplanar | 4 points | 29,246.9 | 78.5 | 372.57× faster |
| coplanar | 1,024 points | 1,388,361.0 | 1,581.0 | 878.15× faster |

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
