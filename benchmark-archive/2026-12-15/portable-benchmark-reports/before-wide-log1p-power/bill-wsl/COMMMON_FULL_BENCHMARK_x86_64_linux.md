# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 12:27 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1893/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.80× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 960.0 | 2,880.0 | 3.00× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 950.0 | 2,670.1 | 2.81× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 930.0 | 2,460.0 | 2.65× slower |
| ceil **NumPy wins** | 1,024 elements | 701.2 | 1,844.3 | 2.63× slower |
| trunc **NumPy wins** | 1,024 elements | 764.0 | 1,946.5 | 2.55× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 940.0 | 2,370.1 | 2.52× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,535.0 | 3,625.1 | 2.36× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,580.0 | 3,710.1 | 2.35× slower |
| rint **NumPy wins** | 1,024 elements | 757.5 | 1,756.5 | 2.32× slower |
| floor **NumPy wins** | 1,024 elements | 702.7 | 1,569.6 | 2.23× slower |
| fmin **NumPy wins** | 1,024 elements | 823.5 | 1,751.5 | 2.13× slower |
| fmin.different **NumPy wins** | 1,024 elements | 746.0 | 1,490.5 | 2.00× slower |
| fmax **NumPy wins** | 1,024 elements | 758.0 | 1,503.0 | 1.98× slower |
| minimum **NumPy wins** | 1,024 elements | 789.6 | 1,451.0 | 1.84× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,580.0 | 2,870.0 | 1.82× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 760.0 | 1,360.0 | 1.79× slower |
| maximum **NumPy wins** | 1,024 elements | 782.6 | 1,393.3 | 1.78× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,670.0 | 2,915.1 | 1.75× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,590.0 | 2,765.0 | 1.74× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,490.2 | 4,160.2 | 1.67× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,480.1 | 2,240.0 | 1.51× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,810.2 | 20,315.3 | 1.47× slower |
| isnan **NumPy wins** | 1,024 elements | 711.0 | 1,044.0 | 1.47× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,952.5 | 4,271.3 | 1.45× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,190.2 | 18,945.3 | 1.44× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,060.0 | 2,870.1 | 1.39× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,970.1 | 16,530.2 | 1.38× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,795.0 | 2,455.0 | 1.37× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 22,080.3 | 29,965.4 | 1.36× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,900.0 | 1.32× slower |
| arctan **NumPy wins** | 1,024 elements | 6,555.1 | 8,372.1 | 1.28× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,525.2 | 12,030.2 | 1.26× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,152.0 | 1,454.0 | 1.26× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 780.0 | 975.0 | 1.25× slower |
| pow **NumPy wins** | 1,024 elements | 14,807.2 | 18,335.7 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,100.0 | 21,100.0 | 1.23× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 740.8 | 908.8 | 1.23× slower |
| log **NumPy wins** | 1,024 elements | 5,560.6 | 6,810.1 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,401.0 | 18,700.5 | 1.21× slower |
| asarray **NumPy wins** | 3 elements | 123.0 | 149.0 | 1.21× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,500.0 | 18,750.5 | 1.21× slower |
| power **NumPy wins** | 1,024 elements | 14,843.7 | 17,919.2 | 1.21× slower |
| right shift **NumPy wins** | 1,024 elements | 855.0 | 1,031.7 | 1.21× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 749.1 | 900.9 | 1.20× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,715.1 | 8,062.1 | 1.20× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 917.0 | 1,096.0 | 1.20× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 764.2 | 910.3 | 1.19× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 757.4 | 901.6 | 1.19× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,890.1 | 10,430.1 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,950.5 | 18,400.0 | 1.15× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,300.0 | 21,100.0 | 1.15× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,690.1 | 8,865.1 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,900.0 | 20,600.0 | 1.15× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,300.0 | 18,700.0 | 1.15× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 820.0 | 940.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,900.0 | 18,201.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,001.0 | 20,600.5 | 1.14× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,050.5 | 20,600.0 | 1.14× slower |
| argmin **NumPy wins** | 1,024 elements | 1,666.5 | 1,893.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,050.5 | 18,200.0 | 1.13× slower |
| log2 **NumPy wins** | 1,024 elements | 6,047.1 | 6,856.1 | 1.13× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,532.6 | 7,401.1 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,301.0 | 20,600.0 | 1.13× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,700.5 | 16,500.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,800.0 | 18,800.0 | 1.12× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,750.0 | 16,500.0 | 1.12× slower |
| vecdot **NumPy wins** | 1,024 elements | 759.5 | 848.5 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,800.5 | 18,700.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,300.0 | 18,100.0 | 1.11× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 800.2 | 887.6 | 1.11× slower |
| log1p **NumPy wins** | 1,024 elements | 7,319.1 | 8,064.6 | 1.10× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 816.6 | 895.4 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,800.0 | 18,400.0 | 1.10× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,075.1 | 8,820.1 | 1.09× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 838.3 | 906.2 | 1.08× slower |
| divmod **NumPy wins** | 1,024 elements | 10,514.6 | 11,300.6 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,930.3 | 23,540.4 | 1.07× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,970.2 | 10,685.2 | 1.07× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 838.2 | 895.0 | 1.07× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,600.0 | 1,700.0 | 1.06× slower |
| isinf **NumPy wins** | 1,024 elements | 754.0 | 797.0 | 1.06× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,730.0 | 1,820.1 | 1.05× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,100.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,280.3 | 17,990.2 | 1.04× slower |
| argmax **NumPy wins** | 1,024 elements | 1,706.0 | 1,774.5 | 1.04× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,900.0 | 18,601.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 123.5 | 128.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 124.0 | 128.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 124.0 | 128.5 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,350.5 | 21,900.0 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,800.0 | 18,200.0 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,652.2 | 1,689.2 | 1.02× slower |
| isfinite **NumPy wins** | 1,024 elements | 778.5 | 795.0 | 1.02× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,900.5 | 22,200.5 | 1.01× slower |
| true divide **NumPy wins** | 1,024 elements | 987.5 | 994.2 | 1.01× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,642.0 | 1,649.9 | 1.00× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 275.9 | 276.6 | 1.00× slower |
| Array method: min **NumPy wins** | 1,024 elements | 911.4 | 911.5 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| sqrt out | 512 elements | 900.0 | 900.0 | same speed |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,401.0 | 5,400.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 82.5 | 82.4 | 1.00× faster |
| Array method: max | 1,024 elements | 914.8 | 912.8 | 1.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,650.1 | 10,625.1 | 1.00× faster |
| expm1 | 1,024 elements | 5,546.1 | 5,521.6 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 82.5 | 82.1 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 141,142.5 | 137,648.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,750.5 | 1.03× faster |
| integer equal | 1,024 elements, int64 | 690.0 | 667.2 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 14,000.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,917.8 | 24,745.3 | 1.05× faster |
| Array method: transpose | 1,024 elements | 335.0 | 319.5 | 1.05× faster |
| Array method: tolist | 3 elements | 217.9 | 206.9 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 5,500.0 | 1.05× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 500.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 118,557.2 | 111,588.6 | 1.06× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,490.0 | 2,340.1 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,730.1 | 8,180.2 | 1.07× faster |
| integer not equal | 1,024 elements, int64 | 712.0 | 667.1 | 1.07× faster |
| Array method: tolist.rows | 3 × 3 float64 | 310.5 | 289.0 | 1.07× faster |
| sign | 1,024 elements | 1,299.2 | 1,209.2 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,950.0 | 4,600.0 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 5,200.0 | 1.08× faster |
| Output reuse: degrees | 8 × 3, float64 | 460.0 | 425.0 | 1.08× faster |
| left shift | 1,024 elements | 824.6 | 757.3 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,660.1 | 7,030.1 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 590.0 | 540.0 | 1.09× faster |
| random.uniform | 1,024 elements | 8,487.6 | 7,753.1 | 1.09× faster |
| power | 3 elements | 442.7 | 402.5 | 1.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| pow | 3 elements | 441.0 | 400.9 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,450.5 | 14,900.0 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 4,800.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| operator.left shift | 1,024 elements | 835.2 | 751.0 | 1.11× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,195.1 | 4,660.1 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| integer operator.equal | 1,024 elements, int64 | 745.7 | 665.4 | 1.12× faster |
| logical not | 1,024 elements | 1,156.1 | 1,031.3 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 4,900.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| not equal | 1,024 elements | 623.6 | 552.5 | 1.13× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 505.0 | 1.13× faster |
| divide | 1,024 elements | 1,285.9 | 1,136.6 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 113,702.6 | 100,329.9 | 1.13× faster |
| Array method: tobytes | 3 elements | 160.1 | 140.9 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.5 | 5,350.0 | 1.14× faster |
| bincount | 1,024 elements | 1,359.0 | 1,191.0 | 1.14× faster |
| less equal | 1,024 elements | 645.1 | 564.9 | 1.14× faster |
| equal | 1,024 elements | 682.9 | 597.7 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 5,600.0 | 1.14× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.0 | 480.0 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 15,000.0 | 1.15× faster |
| around | 1,024 elements | 1,942.5 | 1,685.0 | 1.15× faster |
| Output reuse: cos | 512 × 3, float64 | 9,010.1 | 7,815.1 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,300.0 | 15,000.0 | 1.15× faster |
| interp | 1,024 elements | 6,508.1 | 5,612.1 | 1.16× faster |
| exp | 1,024 elements | 5,645.1 | 4,865.6 | 1.16× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,100.1 | 5,250.0 | 1.16× faster |
| integer operator.not equal | 1,024 elements, int64 | 772.2 | 664.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 91,093.3 | 78,312.1 | 1.16× faster |
| arctan2 | 1,024 elements | 15,758.2 | 13,541.2 | 1.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 3,000.0 | 1.17× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 470.0 | 1.17× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 520.0 | 1.17× faster |
| less | 1,024 elements | 639.4 | 544.6 | 1.17× faster |
| Output reuse: trunc | 8 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 510.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 475.3 | 402.5 | 1.18× faster |
| Array method: transpose | 3 elements | 329.5 | 279.0 | 1.18× faster |
| remainder | 1,024 elements | 7,806.9 | 6,606.6 | 1.18× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 600.0 | 1.18× faster |
| Output reuse: clip | 512 × 3, float64 | 3,395.1 | 2,860.1 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 18,200.0 | 15,300.5 | 1.19× faster |
| greater | 1,024 elements | 713.0 | 599.2 | 1.19× faster |
| greater equal | 1,024 elements | 679.7 | 570.3 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 241.0 | 202.0 | 1.19× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 365.1 | 1.21× faster |
| arccos | 1,024 elements | 6,842.7 | 5,675.5 | 1.21× faster |
| floor divide | 1,024 elements | 9,765.2 | 8,088.6 | 1.21× faster |
| Output reuse: equal | 512 × 3, float64 | 930.1 | 770.0 | 1.21× faster |
| Output reuse: not equal | 512 × 3, float64 | 955.1 | 790.0 | 1.21× faster |
| Output reuse: exp | 8 × 3, float64 | 570.0 | 470.0 | 1.21× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 780.0 | 1.22× faster |
| round | 1,024 elements | 2,027.7 | 1,657.6 | 1.22× faster |
| remainder | 3 elements | 431.2 | 352.2 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,550.5 | 2,900.0 | 1.22× faster |
| round.decimals | 1,024 elements | 4,864.1 | 3,970.6 | 1.23× faster |
| square | 3 elements | 451.5 | 368.0 | 1.23× faster |
| floor divide | 3 elements | 453.4 | 369.0 | 1.23× faster |
| Output reuse: greater | 512 × 3, float64 | 960.0 | 780.0 | 1.23× faster |
| Output reuse: sin | 512 × 3, float64 | 9,650.1 | 7,830.1 | 1.23× faster |
| Output reuse: power | 8 × 3, float64 | 1,030.1 | 835.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 268.4 | 217.2 | 1.24× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,100.0 | 1.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 770.0 | 1.26× faster |
| sin out | 512 elements | 3,515.1 | 2,780.0 | 1.26× faster |
| mod | 3 elements | 437.6 | 346.0 | 1.26× faster |
| around.decimals | 1,024 elements | 4,860.6 | 3,840.1 | 1.27× faster |
| signbit | 1,024 elements | 674.5 | 526.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.5 | 9,200.0 | 1.28× faster |
| trunc | 3 elements | 431.5 | 335.0 | 1.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 980.0 | 760.0 | 1.29× faster |
| mod | 1,024 elements | 8,620.8 | 6,665.6 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,460.0 | 1,120.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 9,201.0 | 1.30× faster |
| Output reuse: square | 512 × 3, float64 | 940.0 | 720.0 | 1.31× faster |
| float64 | scalar 1,024 | 182.5 | 139.5 | 1.31× faster |
| multiply | 1,024 elements | 769.3 | 586.8 | 1.31× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,580.0 | 3,480.1 | 1.32× faster |
| sin | 1,024 elements | 6,700.4 | 5,083.4 | 1.32× faster |
| log10 | 1,024 elements | 9,248.6 | 6,960.6 | 1.33× faster |
| fromiter | 1,024 elements | 21,736.3 | 16,356.2 | 1.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,128.3 | 15,108.2 | 1.33× faster |
| zeros | 1,024 elements | 316.6 | 237.2 | 1.33× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,230.1 | 3,915.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 191.2 | 143.1 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 1,190.0 | 890.0 | 1.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.1 | 440.0 | 1.34× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,280.0 | 3,190.0 | 1.34× faster |
| Array method: ravel | 3 elements | 191.7 | 142.6 | 1.34× faster |
| log | 3 elements | 468.0 | 344.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: floor divide | 8 × 3, float64 | 890.0 | 650.1 | 1.37× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,020.0 | 745.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 4,300.0 | 1.37× faster |
| empty | 1,024 elements | 239.7 | 174.4 | 1.37× faster |
| flip | 1,024 elements | 542.5 | 394.0 | 1.38× faster |
| empty like | 3 elements | 385.0 | 279.5 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 690.0 | 500.0 | 1.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,310.2 | 8,915.1 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 787.2 | 569.6 | 1.38× faster |
| integer minimum | 1,024 elements, int64 | 797.0 | 576.6 | 1.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 4,700.0 | 1.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,710.2 | 9,860.2 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,600.0 | 1,150.0 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 404.9 | 290.4 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 4,300.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 4,800.0 | 1.40× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,360.1 | 1,690.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,785.1 | 9,860.2 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| squeeze | 1 × 3 | 363.0 | 258.0 | 1.41× faster |
| cos | 1,024 elements | 7,137.9 | 5,071.8 | 1.41× faster |
| Arguments: astype copy | 8 × 3, float64 | 240.0 | 170.0 | 1.41× faster |
| Output reuse: tan | 512 × 3, float64 | 11,800.1 | 8,335.1 | 1.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,823.8 | 14,654.2 | 1.42× faster |
| nvarray | 3 elements | 208.6 | 146.5 | 1.42× faster |
| Array method: reshape | 3 elements | 267.0 | 187.2 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 420.0 | 1.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 860.0 | 600.1 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,080.1 | 750.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Output reuse: divide | 512 × 3, float64 | 1,570.0 | 1,085.1 | 1.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,450.0 | 1,000.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 465.0 | 320.0 | 1.45× faster |
| zeros | 3 elements | 210.9 | 145.0 | 1.45× faster |
| integer absolute | 1,024 elements, int64 | 701.6 | 481.1 | 1.46× faster |
| integer abs | 1,024 elements, int64 | 704.5 | 482.0 | 1.46× faster |
| empty | 3 elements | 208.2 | 142.3 | 1.46× faster |
| concatenate | 3 elements | 737.5 | 504.0 | 1.46× faster |
| Arguments: fromiter count | 512 Python integers | 11,355.2 | 7,710.1 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,585.0 | 1,070.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,700.0 | 1.48× faster |
| copysign | 3 elements | 416.5 | 280.5 | 1.48× faster |
| concatenate | 1,024 elements | 1,252.5 | 842.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 736.4 | 494.5 | 1.49× faster |
| random.seed | seed value | 1,727.0 | 1,159.5 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,750.5 | 4,500.0 | 1.50× faster |
| unique | 1,024 elements | 12,441.7 | 8,278.1 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.5 | 7,900.0 | 1.51× faster |
| add | 1,024 elements | 815.3 | 539.6 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,950.5 | 4,600.0 | 1.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,625.1 | 3,060.1 | 1.51× faster |
| fabs | 3 elements | 447.5 | 296.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 2,700.0 | 1.52× faster |
| square | 1,024 elements | 837.5 | 548.0 | 1.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,530.2 | 8,190.1 | 1.53× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 405.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 460.0 | 300.0 | 1.53× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| iterable | 1,024 elements | 183.5 | 119.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,900.0 | 14,200.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 7,900.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| flip | 3 elements | 581.5 | 374.5 | 1.55× faster |
| iterable | 3 elements | 184.0 | 118.5 | 1.55× faster |
| Output reuse: cos | 8 × 3, float64 | 575.0 | 370.0 | 1.55× faster |
| fmin | 3 elements | 438.0 | 281.5 | 1.56× faster |
| array | 3 elements | 371.7 | 238.8 | 1.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 734.8 | 471.2 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 525.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 390.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,440.0 | 920.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 838.1 | 534.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.5 | 4,400.0 | 1.57× faster |
| atleast 1d | 1,024 elements | 399.5 | 253.5 | 1.58× faster |
| hypot | 1,024 elements | 10,226.6 | 6,486.1 | 1.58× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,010.0 | 640.0 | 1.58× faster |
| log2 | 3 elements | 433.0 | 274.0 | 1.58× faster |
| atleast 1d | 3 elements | 400.5 | 253.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,870.0 | 2,440.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,890.0 | 1,820.1 | 1.59× faster |
| Array method: astype | 1,024 elements | 905.1 | 569.8 | 1.59× faster |
| expm1 | 3 elements | 408.5 | 257.0 | 1.59× faster |
| tan | 1,024 elements | 8,732.7 | 5,479.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,200.0 | 1.59× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 59,915.7 | 37,580.4 | 1.59× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,790.0 | 1,120.0 | 1.60× faster |
| take | 1,024 elements | 2,507.0 | 1,567.5 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,000.0 | 1.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,200.0 | 750.0 | 1.60× faster |
| log1p | 3 elements | 434.5 | 271.0 | 1.60× faster |
| Array method: copy | 3 elements | 276.7 | 172.4 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 2,955.0 | 1,840.0 | 1.61× faster |
| fmax | 3 elements | 439.0 | 272.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| subtract | 1,024 elements | 845.5 | 524.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,400.0 | 1.61× faster |
| arctan | 3 elements | 414.5 | 256.5 | 1.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,200.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,600.5 | 15,800.0 | 1.62× faster |
| sinh | 1,024 elements | 11,916.7 | 7,349.6 | 1.62× faster |
| Output reuse: arccos | 8 × 3, float64 | 600.0 | 370.0 | 1.62× faster |
| nvarray | 1,024 elements | 322.9 | 199.0 | 1.62× faster |
| rint | 3 elements | 409.5 | 252.0 | 1.62× faster |
| Output reuse: sin | 8 × 3, float64 | 585.1 | 360.0 | 1.63× faster |
| bitwise and | 1,024 elements | 774.5 | 475.8 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,250.0 | 1.63× faster |
| log10 | 3 elements | 453.5 | 278.0 | 1.63× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,485.0 | 910.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| Array method: flatten | 3 elements | 292.8 | 178.9 | 1.64× faster |
| degrees | 3 elements | 374.8 | 228.9 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 4,700.0 | 1.64× faster |
| rad2deg | 3 elements | 374.6 | 228.6 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 869.3 | 529.2 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.0 | 510.1 | 1.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,550.0 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 840.0 | 510.0 | 1.65× faster |
| arcsin | 3 elements | 409.0 | 248.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,000.0 | 14,500.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 3,800.0 | 1.66× faster |
| radians | 3 elements | 374.2 | 225.6 | 1.66× faster |
| deg2rad | 3 elements | 376.1 | 226.5 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 980.0 | 590.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,200.1 | 720.0 | 1.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,385.0 | 830.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,240.0 | 740.0 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 833.9 | 496.4 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 3,800.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,538.8 | 3,287.0 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,360.1 | 1,400.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,301.0 | 14,400.5 | 1.69× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,810.7 | 37,635.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 6,900.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,945.1 | 2,320.0 | 1.70× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.1 | 270.0 | 1.70× faster |
| var | 1,024 elements | 13,106.7 | 7,667.1 | 1.71× faster |
| Array method: prod | 1,024 elements | 2,062.0 | 1,206.0 | 1.71× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 660.0 | 1.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,630.1 | 2,120.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 301.5 | 176.0 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,100.0 | 18,700.5 | 1.72× faster |
| arcsinh | 3 elements | 437.0 | 254.5 | 1.72× faster |
| frombuffer.writable | 3 elements | 303.5 | 176.5 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,170.0 | 680.0 | 1.72× faster |
| add | 3 elements | 413.7 | 240.4 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 930.0 | 540.0 | 1.72× faster |
| sin out | 8 elements | 450.0 | 260.0 | 1.73× faster |
| multiply | 3 elements | 413.7 | 239.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,901.0 | 13,200.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,235.0 | 710.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,101.0 | 6,950.5 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,001.0 | 13,200.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: transpose axes | 8 × 3, float64 | 700.0 | 400.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 930.0 | 530.0 | 1.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,225.2 | 6,960.1 | 1.76× faster |
| isfinite | 3 elements | 456.5 | 259.5 | 1.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,440.3 | 9,910.2 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,250.1 | 710.1 | 1.76× faster |
| where(condition): 1d | 512 elements | 1,620.0 | 920.0 | 1.76× faster |
| logical or | 1,024 elements | 1,651.3 | 937.5 | 1.76× faster |
| isnan | 3 elements | 454.5 | 258.0 | 1.76× faster |
| atleast 2d | 1,024 elements | 713.0 | 404.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,950.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,900.0 | 12,401.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| subtract | 3 elements | 414.6 | 234.6 | 1.77× faster |
| Output reuse: floor | 8 × 3, float64 | 460.1 | 260.0 | 1.77× faster |
| ptp | 1,024 elements | 3,446.5 | 1,947.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,140.0 | 640.0 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,115.1 | 6,790.1 | 1.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,201.0 | 13,000.0 | 1.78× faster |
| atleast 2d | 3 elements | 711.0 | 398.0 | 1.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,700.0 | 11,000.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 5,062.0 | 2,826.0 | 1.79× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 245.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.5 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,600.5 | 13,100.0 | 1.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,301.0 | 18,400.0 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 33,405.5 | 18,440.3 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,850.0 | 10,900.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| sinh | 3 elements | 416.5 | 228.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 466.2 | 255.2 | 1.83× faster |
| empty like | 1,024 elements | 429.5 | 235.0 | 1.83× faster |
| signbit | 3 elements | 464.5 | 254.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 900.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 300.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.5 | 300.0 | 1.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,680.9 | 37,420.5 | 1.84× faster |
| isinf | 3 elements | 496.5 | 270.5 | 1.84× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| logical xor | 3 elements | 408.7 | 222.1 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,900.0 | 1.84× faster |
| bincount | 3 elements | 438.5 | 238.0 | 1.84× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,485.8 | 37,635.4 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,300.0 | 6,100.0 | 1.85× faster |
| arange | 1,024 elements | 767.2 | 413.8 | 1.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,280.0 | 690.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,601.0 | 13,800.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,935.0 | 1,580.0 | 1.86× faster |
| true divide | 3 elements | 401.3 | 216.0 | 1.86× faster |
| var | 3 elements | 11,271.2 | 6,052.6 | 1.86× faster |
| integer add | 1,024 elements, int64 | 734.9 | 394.4 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 750.5 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: stack | 512 × 3, float64 | 7,935.1 | 4,250.0 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| logical or | 3 elements | 411.9 | 219.0 | 1.88× faster |
| divide | 3 elements | 425.4 | 226.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 460.4 | 243.4 | 1.89× faster |
| Output reuse: divide | 8 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: isnan | 8 × 3, float64 | 455.0 | 240.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 464.7 | 244.6 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,600.0 | 6,100.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,800.0 | 4,100.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,800.0 | 4,100.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,200.0 | 12,700.0 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 2,097.3 | 1,099.5 | 1.91× faster |
| sqrt out | 8 elements | 440.0 | 230.1 | 1.91× faster |
| Output reuse: signbit | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,700.0 | 3,500.0 | 1.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 785.0 | 410.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,100.0 | 13,100.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,112.1 | 1,101.4 | 1.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 457.8 | 237.0 | 1.93× faster |
| exp | 3 elements | 485.0 | 251.0 | 1.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,300.5 | 7,400.0 | 1.93× faster |
| copy | 3 elements | 542.5 | 280.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 3,200.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 3,200.0 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 464.4 | 239.5 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 2,130.3 | 1,098.2 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,744.7 | 898.9 | 1.94× faster |
| where(condition): 2d | 512 × 2 | 5,730.1 | 2,950.1 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 821.0 | 422.5 | 1.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,501.0 | 11,000.0 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 467.9 | 239.3 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,450.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,500.0 | 1.96× faster |
| matmul | 1,024 elements | 930.5 | 473.9 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 10,400.0 | 1.97× faster |
| Arguments: take clip | 8 × 3, float64 | 1,380.0 | 700.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,100.0 | 10,700.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 410.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,950.5 | 10,600.0 | 1.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,403.1 | 708.6 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 443.4 | 223.3 | 1.99× faster |
| Array method: astype | 3 elements | 388.8 | 195.6 | 1.99× faster |
| normalize | 1,024 elements | 3,375.6 | 1,695.3 | 1.99× faster |
| integer operator.negative | 1,024 elements, int64 | 645.5 | 323.5 | 2.00× faster |
| bitwise xor | 1,024 elements | 829.8 | 415.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 850.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 850.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 410.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| integer divide | 1,024 elements, int64 | 2,598.7 | 1,298.3 | 2.00× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,625.1 | 1,810.0 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 661.4 | 330.1 | 2.00× faster |
| fmin.different | 3 elements | 382.0 | 190.5 | 2.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 837.8 | 417.8 | 2.01× faster |
| arccos | 3 elements | 385.1 | 192.0 | 2.01× faster |
| frombuffer | 1,024 elements | 354.5 | 176.0 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 2,612.6 | 1,296.2 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,600.0 | 12,200.0 | 2.02× faster |
| fromiter | 3 elements | 787.5 | 390.0 | 2.02× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.0 | 460.0 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 616.0 | 304.0 | 2.03× faster |
| ndim | 3 elements | 291.0 | 143.5 | 2.03× faster |
| frombuffer | 3 elements | 362.0 | 178.5 | 2.03× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 6,800.0 | 2.03× faster |
| sin | 3 elements | 383.6 | 189.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,200.0 | 11,400.0 | 2.04× faster |
| integer less equal | 3 elements, int64 | 413.9 | 203.3 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| size | 3 elements | 325.0 | 159.5 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,450.0 | 1,200.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,400.0 | 2.04× faster |
| invert | 1,024 elements | 639.4 | 313.1 | 2.04× faster |
| isscalar | 1,024 elements | 805.0 | 394.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,199.7 | 4,009.7 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,450.5 | 10,000.0 | 2.05× faster |
| ndim | 1,024 elements | 293.5 | 143.5 | 2.05× faster |
| bitwise and | 3 elements | 517.9 | 253.2 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,500.0 | 6,100.0 | 2.05× faster |
| operator.xor | 1,024 elements | 804.1 | 392.0 | 2.05× faster |
| arctan2 | 3 elements | 462.6 | 225.4 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,000.5 | 7,300.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| integer power | 3 elements, int64 | 404.1 | 196.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 2,600.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| size | 1,024 elements | 325.5 | 158.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,100.0 | 9,750.5 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 660.0 | 320.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,550.5 | 11,900.0 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.5 | 800.0 | 2.06× faster |
| cos | 3 elements | 387.7 | 187.9 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 640.0 | 310.0 | 2.06× faster |
| integer pow | 3 elements, int64 | 405.6 | 196.4 | 2.07× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,850.1 | 1,380.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,850.0 | 12,000.0 | 2.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,410.0 | 680.0 | 2.07× faster |
| bitwise not | 1,024 elements | 656.0 | 316.2 | 2.07× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 481.5 | 232.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,550.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,251.0 | 10,700.0 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 351.5 | 169.0 | 2.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,245.4 | 15,495.2 | 2.08× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,646.7 | 1,271.7 | 2.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 33,460.4 | 16,070.2 | 2.08× faster |
| bitwise invert | 1,024 elements | 651.3 | 312.7 | 2.08× faster |
| diagonal | 32 × 32 | 941.5 | 451.5 | 2.09× faster |
| tan | 3 elements | 388.9 | 186.4 | 2.09× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| maximum | 3 elements | 418.5 | 200.3 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| bitwise or | 1,024 elements | 840.6 | 401.8 | 2.09× faster |
| minimum | 3 elements | 438.7 | 209.5 | 2.09× faster |
| integer equal | 3 elements, int64 | 409.5 | 195.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,100.0 | 2.10× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,410.0 | 1,150.0 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 849.7 | 405.4 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,845.1 | 1,355.1 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| dot | 1,024 elements | 754.2 | 359.1 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,300.5 | 6,800.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 5,700.0 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 411.2 | 195.2 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,900.0 | 11,800.5 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,700.0 | 2.11× faster |
| arange | 3 elements | 464.8 | 220.1 | 2.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 33,880.4 | 16,035.2 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,900.0 | 6,100.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.5 | 2,600.0 | 2.12× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,340.1 | 2,520.1 | 2.12× faster |
| integer multiply | 3 elements, int64 | 403.6 | 190.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 3D vector unary plus | pre-existing rows | 379.3 | 178.4 | 2.13× faster |
| Array method: flatten | 1,024 elements | 514.8 | 242.1 | 2.13× faster |
| integer remainder | 3 elements, int64 | 422.2 | 198.4 | 2.13× faster |
| integer greater | 3 elements, int64 | 409.3 | 192.2 | 2.13× faster |
| Array method: copy | 1,024 elements | 510.2 | 239.5 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| logical and | 3 elements | 413.6 | 194.1 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,250.0 | 2.13× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 370.0 | 2.14× faster |
| right shift | 3 elements | 403.4 | 188.4 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: take | 8 × 3, float64 | 2,015.0 | 940.0 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,100.5 | 11,700.0 | 2.15× faster |
| floor | 3 elements | 407.0 | 189.7 | 2.15× faster |
| ceil | 3 elements | 408.2 | 190.2 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.5 | 9,400.0 | 2.15× faster |
| bitwise invert | 3 elements | 370.9 | 172.5 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,600.0 | 2,600.0 | 2.15× faster |
| operator.divmod | 3 elements | 1,030.4 | 478.1 | 2.16× faster |
| integer less | 3 elements, int64 | 413.0 | 191.6 | 2.16× faster |
| integer mod | 3 elements, int64 | 427.7 | 198.2 | 2.16× faster |
| invert | 3 elements | 371.4 | 172.1 | 2.16× faster |
| integer add | 3 elements, int64 | 405.4 | 187.8 | 2.16× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,400.0 | 2,500.1 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,500.0 | 2.16× faster |
| sign | 3 elements | 383.6 | 177.4 | 2.16× faster |
| diagonal | 1 × 3 | 925.5 | 427.5 | 2.16× faster |
| integer positive | 3 elements, int64 | 367.0 | 169.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,950.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,150.5 | 5,600.0 | 2.17× faster |
| isscalar | 3 elements | 853.0 | 393.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 403.8 | 186.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 432.6 | 199.0 | 2.17× faster |
| left shift | 3 elements | 414.8 | 190.8 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,660.1 | 2,140.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,250.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,000.0 | 10,100.0 | 2.18× faster |
| bitwise not | 3 elements | 374.0 | 171.7 | 2.18× faster |
| hypot | 3 elements | 434.9 | 199.6 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 454.6 | 208.5 | 2.18× faster |
| repeat | 1,024 elements | 2,992.0 | 1,372.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,200.0 | 2.18× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 330.0 | 2.18× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.1 | 440.0 | 2.18× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.1 | 330.0 | 2.18× faster |
| nonzero | 1,024 elements | 3,296.5 | 1,509.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| less | 3 elements | 419.7 | 191.8 | 2.19× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,300.0 | 12,000.5 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.0 | 12,000.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,400.0 | 9,300.0 | 2.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.1 | 360.0 | 2.19× faster |
| bitwise or | 3 elements | 438.0 | 199.4 | 2.20× faster |
| negative | 1,024 elements | 680.9 | 309.7 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| integer operator.invert | 1,024 elements, int64 | 707.2 | 321.3 | 2.20× faster |
| less equal | 3 elements | 444.2 | 201.7 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,450.0 | 12,900.0 | 2.21× faster |
| logical not | 3 elements | 383.0 | 173.4 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| clip | 1,024 elements | 3,192.8 | 1,442.6 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 700.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 416.1 | 187.7 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,000.0 | 2,700.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 371.8 | 166.6 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,800.0 | 12,000.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 39,171.6 | 17,526.8 | 2.23× faster |
| integer absolute | 3 elements, int64 | 373.3 | 167.0 | 2.24× faster |
| positive | 3 elements | 380.8 | 170.1 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 2,900.0 | 2.24× faster |
| not equal | 3 elements | 427.4 | 190.5 | 2.24× faster |
| integer negative | 3 elements, int64 | 380.6 | 169.6 | 2.24× faster |
| integer divmod | 3 elements, int64 | 1,021.5 | 454.2 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| copysign | 1,024 elements | 1,309.0 | 578.0 | 2.26× faster |
| 2D vector unary plus | pre-existing rows | 411.5 | 181.6 | 2.27× faster |
| column stack | 1,024 elements | 3,618.0 | 1,594.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,200.0 | 2.27× faster |
| bitwise xor | 3 elements | 446.4 | 196.2 | 2.28× faster |
| equal | 3 elements | 464.6 | 204.1 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 7,576.2 | 3,323.2 | 2.28× faster |
| float64 | scalar 3 | 284.0 | 124.5 | 2.28× faster |
| integer not equal | 3 elements, int64 | 437.0 | 191.3 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 416.0 | 181.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,300.0 | 2.30× faster |
| sqrt | 3 elements | 368.8 | 159.9 | 2.31× faster |
| flatnonzero | 3 elements | 1,393.0 | 603.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,250.0 | 2,700.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,300.5 | 2,700.0 | 2.33× faster |
| squared length | 1,024 elements | 830.5 | 355.8 | 2.33× faster |
| absolute | 1,024 elements | 707.4 | 302.9 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,600.0 | 10,500.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,500.0 | 11,300.0 | 2.35× faster |
| greater | 3 elements | 484.8 | 206.5 | 2.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,720.0 | 1,155.1 | 2.35× faster |
| operator.matmul | 1,024 elements | 905.5 | 384.5 | 2.36× faster |
| greater equal | 3 elements | 478.6 | 203.0 | 2.36× faster |
| amin | 1,024 elements | 1,972.2 | 836.4 | 2.36× faster |
| amax | 1,024 elements | 1,983.7 | 841.1 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,700.5 | 13,000.0 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 458.8 | 194.2 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,150.0 | 10,200.0 | 2.37× faster |
| abs | 1,024 elements | 706.9 | 298.4 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,600.0 | 3,200.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,000.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,550.0 | 11,600.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,900.5 | 8,800.0 | 2.38× faster |
| array split | 1,024 elements | 9,334.1 | 3,928.6 | 2.38× faster |
| inner | 1,024 elements | 1,004.5 | 422.5 | 2.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 680.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,500.0 | 4,800.0 | 2.40× faster |
| nonzero | 3 elements | 715.5 | 298.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| copy | 1,024 elements | 880.5 | 366.5 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 421.9 | 175.6 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.5 | 1,700.0 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,100.5 | 1,700.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 409.8 | 169.8 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,300.0 | 3,850.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| squared distance | 1,024 elements | 1,918.2 | 792.3 | 2.42× faster |
| Array method: all | 1,024 elements | 1,714.2 | 705.9 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,200.0 | 11,200.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,700.0 | 4,800.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| abs | 3 elements | 393.2 | 161.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: hypot | 8 × 3, float64 | 880.0 | 360.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 413.4 | 169.0 | 2.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| result type | 3 elements | 270.3 | 109.8 | 2.46× faster |
| isneginf | 1,024 elements | 2,305.0 | 936.0 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,600.0 | 2.47× faster |
| in-place mod | 1,024 elements | 8,400.0 | 3,400.0 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 477.1 | 192.8 | 2.47× faster |
| flatnonzero | 1,024 elements | 3,866.6 | 1,560.5 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 469.3 | 189.4 | 2.48× faster |
| result type | 1,024 elements | 269.6 | 108.8 | 2.48× faster |
| integer operator.less equal | 3 elements, int64 | 470.9 | 190.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| integer operator.greater | 3 elements, int64 | 470.0 | 189.5 | 2.48× faster |
| divmod | 3 elements | 1,116.6 | 450.2 | 2.48× faster |
| arcsinh | 1,024 elements | 18,573.3 | 7,485.6 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| absolute | 3 elements | 400.4 | 161.2 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,650.0 | 9,900.0 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 470.5 | 188.9 | 2.49× faster |
| unravel index | 3 elements | 911.0 | 365.5 | 2.49× faster |
| integer operator.bitwise and | 3 elements, int64 | 464.9 | 186.4 | 2.49× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 751.4 | 300.9 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.5 | 700.0 | 2.50× faster |
| operator.left shift | 3 elements | 466.8 | 186.5 | 2.50× faster |
| operator.right shift | 3 elements | 471.0 | 188.1 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 474.1 | 189.0 | 2.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 2,900.0 | 2.52× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 290.0 | 2.52× faster |
| split | 1,024 elements | 10,473.7 | 4,156.1 | 2.52× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,650.5 | 18,900.0 | 2.52× faster |
| column stack | 3 elements | 2,171.0 | 861.0 | 2.52× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 420.1 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 469.0 | 185.7 | 2.53× faster |
| shape | 3 elements | 307.0 | 121.5 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,550.5 | 1,800.0 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.1 | 280.0 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| negative | 3 elements | 412.7 | 161.9 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 900.0 | 2.56× faster |
| bool | scalar 1,024 | 281.5 | 110.0 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| bool | scalar 3 | 282.0 | 110.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,750.1 | 1,070.1 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 280.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,700.0 | 9,600.0 | 2.57× faster |
| integer operator.add | 3 elements, int64 | 465.8 | 180.6 | 2.58× faster |
| operator.floordiv | 3 elements | 534.0 | 206.5 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,500.0 | 2,900.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 2,900.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 429.7 | 166.1 | 2.59× faster |
| shape | 1,024 elements | 308.0 | 118.5 | 2.60× faster |
| operator.xor | 3 elements | 481.4 | 185.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,500.0 | 2.60× faster |
| integer operator.less | 3 elements, int64 | 490.4 | 188.5 | 2.60× faster |
| integer operator.multiply | 3 elements, int64 | 474.9 | 182.3 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 280.0 | 2.61× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,920.1 | 1,120.0 | 2.61× faster |
| nanmin | 1,024 elements, finite/NaN | 3,673.1 | 1,407.5 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 650.5 | 2.61× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 680.0 | 260.0 | 2.62× faster |
| operator.divmod | 1,024 elements | 9,714.3 | 3,708.3 | 2.62× faster |
| where | 1,024 elements | 1,868.9 | 713.3 | 2.62× faster |
| diag | 3 elements | 1,266.0 | 482.5 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 9,724.2 | 3,703.9 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 15,100.0 | 5,750.5 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 425.3 | 161.9 | 2.63× faster |
| integer mod | 1,024 elements, int64 | 8,117.0 | 3,088.6 | 2.63× faster |
| integer remainder | 1,024 elements, int64 | 8,117.2 | 3,085.9 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| Array method: prod | 3 elements | 773.0 | 293.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 3,600.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,020.0 | 765.1 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,700.0 | 4,800.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,700.5 | 4,800.0 | 2.65× faster |
| Output reuse: take | 512 × 3, float64 | 4,255.1 | 1,605.1 | 2.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,194.8 | 3,091.1 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 436.2 | 164.5 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,900.0 | 2.66× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,000.0 | 18,000.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.5 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.5 | 600.0 | 2.67× faster |
| nanmax | 1,024 elements, finite/NaN | 3,674.0 | 1,373.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 483.8 | 180.5 | 2.68× faster |
| prod | 1,024 elements | 3,431.5 | 1,279.5 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,400.0 | 7,600.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| array equiv | 1,024 elements | 2,898.0 | 1,077.5 | 2.69× faster |
| random.rand | 3 elements | 821.0 | 305.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| random.randint | 1,024 elements | 15,250.7 | 5,633.1 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| diag | 32 elements | 1,649.0 | 604.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,700.0 | 9,400.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,201.0 | 1,900.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 3,900.0 | 2.74× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,950.0 | 710.0 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,050.5 | 7,300.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,600.5 | 7,500.0 | 2.75× faster |
| array equal | 1,024 elements | 2,491.5 | 907.0 | 2.75× faster |
| cumprod | 1,024 elements | 7,911.1 | 2,879.4 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,450.0 | 3,800.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,250.5 | 9,900.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,900.5 | 9,400.5 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,350.0 | 2,300.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 447.7 | 162.1 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 650.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D vector negation | pre-existing rows | 452.1 | 162.2 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,300.0 | 8,000.0 | 2.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,750.0 | 1,700.0 | 2.79× faster |
| array split | 3 elements | 8,650.1 | 3,092.0 | 2.80× faster |
| intp | scalar 1,024 | 345.0 | 123.0 | 2.80× faster |
| Array method: sum | 1,024 elements | 950.6 | 337.6 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,975.0 | 1,410.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,400.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,450.0 | 2.83× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,460.5 | 10,415.1 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,860.0 | 1,360.0 | 2.84× faster |
| Arguments: interp period | 512 elements | 19,135.3 | 6,740.1 | 2.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,550.5 | 9,700.0 | 2.84× faster |
| reshape | 1,024 elements | 922.0 | 324.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| integer positive | 1,024 elements, int64 | 683.6 | 239.1 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 500.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,300.0 | 2,900.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,200.0 | 2,850.0 | 2.88× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 785.0 | 2.88× faster |
| Array method: min | 3 elements | 667.8 | 231.5 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| Array method: max | 3 elements | 665.5 | 228.9 | 2.91× faster |
| integer true divide | 3 elements, int64 | 931.6 | 320.3 | 2.91× faster |
| integer divide | 3 elements, int64 | 932.2 | 318.5 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 705.0 | 240.0 | 2.94× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,010.0 | 1,020.0 | 2.95× faster |
| interp.unordered | 3 elements | 878.0 | 297.5 | 2.95× faster |
| int64 | scalar 1,024 | 320.5 | 108.0 | 2.97× faster |
| split | 3 elements | 9,405.1 | 3,168.0 | 2.97× faster |
| int64 | scalar 3 | 320.0 | 107.5 | 2.98× faster |
| integer floor divide | 1,024 elements, int64 | 8,158.2 | 2,728.1 | 2.99× faster |
| sort | 3 elements, non-monotonic | 1,034.0 | 345.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,100.5 | 700.0 | 3.00× faster |
| transpose | 16 × 64 | 548.0 | 182.5 | 3.00× faster |
| eye | 2 × 2 | 1,401.0 | 466.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,300.0 | 9,400.0 | 3.01× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,110.0 | 700.0 | 3.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,475.1 | 820.0 | 3.02× faster |
| count nonzero | 3 elements | 421.5 | 139.5 | 3.02× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,240.0 | 740.0 | 3.03× faster |
| intp | scalar 3 | 325.5 | 107.5 | 3.03× faster |
| integer operator.positive | 1,024 elements, int64 | 711.6 | 234.3 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 16,150.0 | 5,300.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,100.5 | 10,200.5 | 3.05× faster |
| operator.floordiv | 1,024 elements | 8,981.4 | 2,944.1 | 3.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,940.0 | 960.1 | 3.06× faster |
| Output reuse: round | 8 × 3, float64 | 1,470.0 | 480.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 31,300.0 | 10,200.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.5 | 1,400.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 1,110.0 | 360.0 | 3.08× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,420.1 | 460.0 | 3.09× faster |
| round.decimals | 3 elements | 3,315.5 | 1,070.5 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,500.0 | 3.10× faster |
| reshape | 3 elements | 951.5 | 305.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.5 | 1,200.0 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 791.5 | 252.7 | 3.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,535.1 | 1,760.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| array equiv | 3 elements | 2,146.0 | 680.0 | 3.16× faster |
| integer operator.true divide | 3 elements, int64 | 964.6 | 305.3 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| rad2deg | 1,024 elements | 1,839.1 | 579.4 | 3.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| vstack | 3 elements | 2,913.5 | 909.5 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 2,500.1 | 780.0 | 3.21× faster |
| around.decimals | 3 elements | 3,290.0 | 1,025.5 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| degrees | 1,024 elements | 1,865.2 | 579.1 | 3.22× faster |
| interp | 3 elements | 997.0 | 309.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 53,601.0 | 16,550.0 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| Arguments: index range | 512 × 3, float64 | 28,390.3 | 8,665.2 | 3.28× faster |
| fliplr | 1,024 elements | 472.5 | 144.0 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| fliplr | 3 elements | 484.5 | 147.0 | 3.30× faster |
| Output reuse: stack | 8 × 3, float64 | 3,040.1 | 920.1 | 3.30× faster |
| isposinf | 1,024 elements | 2,936.0 | 886.5 | 3.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,520.1 | 1,060.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,534.0 | 10,944.1 | 3.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,070.1 | 620.0 | 3.34× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 19,405.3 | 5,805.1 | 3.34× faster |
| broadcast arrays | 3 elements | 1,572.0 | 469.5 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,050.5 | 2,100.0 | 3.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,200.5 | 6,900.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| array equal | 3 elements | 1,912.0 | 565.5 | 3.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,700.0 | 7,000.0 | 3.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| stack | 1,024 elements | 3,418.9 | 998.5 | 3.42× faster |
| Array protocol: iter | 1,024 int64 elements | 37,061.5 | 10,777.1 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| eye | 32 × 32 | 1,954.5 | 565.5 | 3.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,560.1 | 1,030.0 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| trace | 32 × 32 | 1,543.0 | 443.5 | 3.48× faster |
| distance | 1,024 elements | 2,986.8 | 854.3 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,400.0 | 4,100.0 | 3.51× faster |
| trace | 1 × 3 | 1,481.5 | 421.5 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,980.1 | 2,545.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.5 | 1,300.0 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,020.1 | 570.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,900.0 | 4,200.0 | 3.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,850.0 | 520.1 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.5 | 4,050.5 | 3.57× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| count nonzero | 1,024 elements | 965.5 | 270.0 | 3.58× faster |
| unique with inverse indices | 512 elements, float64, reversed | 35,050.5 | 9,800.0 | 3.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,535.1 | 1,265.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 3,900.0 | 3.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.5 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,360.0 | 1,210.0 | 3.60× faster |
| broadcast arrays | 1,024 elements | 1,569.0 | 434.0 | 3.62× faster |
| searchsorted | 1,024 elements | 14,499.7 | 4,010.6 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,101.0 | 3,900.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,050.5 | 3.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,530.1 | 2,080.0 | 3.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,850.0 | 510.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.5 | 3,950.5 | 3.65× faster |
| unique: return counts | 512 elements | 16,900.2 | 4,630.1 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 2,600.0 | 3.65× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,290.0 | 350.0 | 3.69× faster |
| Output reuse: sum | 512 × 3, float64 | 8,895.2 | 2,410.0 | 3.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,600.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,700.0 | 3,700.5 | 3.70× faster |
| vstack | 1,024 elements | 4,538.1 | 1,225.0 | 3.70× faster |
| broadcast shapes | 1,024 elements | 1,399.0 | 377.5 | 3.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,780.0 | 750.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| matmul | 3 elements | 812.7 | 218.8 | 3.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,785.1 | 2,890.0 | 3.73× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.1 | 265.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,700.0 | 4,200.0 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,350.5 | 2,500.0 | 3.74× faster |
| full | 1,024 elements | 1,223.5 | 327.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,840.0 | 490.1 | 3.75× faster |
| Array method: any | 3 elements | 1,518.0 | 404.0 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,970.0 | 1,050.0 | 3.78× faster |
| diff | 1,024 elements | 3,474.6 | 918.5 | 3.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,980.0 | 1,050.0 | 3.79× faster |
| ravel multi index | 3 elements | 1,005.0 | 265.0 | 3.79× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.5 | 1,000.0 | 3.80× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,690.0 | 970.0 | 3.80× faster |
| full like | 1,024 elements | 1,522.5 | 399.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,200.0 | 4,500.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,400.0 | 3.82× faster |
| positive | 1,024 elements | 907.5 | 236.8 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| frombuffer.offset | 3 elements | 702.0 | 183.0 | 3.84× faster |
| transpose | 1 × 3 | 715.5 | 186.5 | 3.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,900.5 | 4,400.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,310.1 | 1,120.0 | 3.85× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,310.0 | 340.1 | 3.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,800.5 | 4,100.0 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| outer | 1,024 elements | 12,661.2 | 3,281.6 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,001.9 | 259.3 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.5 | 3,700.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,700.5 | 3,800.0 | 3.87× faster |
| in-place left shift | 1,024 elements | 1,550.5 | 400.0 | 3.88× faster |
| stack | 3 elements | 2,556.2 | 658.8 | 3.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 16,300.5 | 4,200.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 4,000.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.5 | 900.0 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,650.0 | 4,000.0 | 3.91× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,640.1 | 930.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,042.0 | 266.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,100.5 | 4,100.0 | 3.93× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,355.0 | 345.0 | 3.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,400.0 | 3.93× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,150.5 | 4,100.0 | 3.94× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,320.0 | 335.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,800.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,850.0 | 3,500.0 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,058.7 | 267.1 | 3.96× faster |
| Array method: sum | 3 elements | 652.7 | 164.6 | 3.97× faster |
| frombuffer.offset | 1,024 elements | 799.0 | 201.0 | 3.98× faster |
| Output reuse: radians | 512 × 3, float64 | 2,430.0 | 610.1 | 3.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,110.0 | 3.99× faster |
| broadcast shapes | 3 elements | 1,446.0 | 362.0 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.5 | 800.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,083.8 | 270.9 | 4.00× faster |
| identity | 2 × 2 | 2,202.0 | 550.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,700.0 | 3,400.0 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.0 | 3,300.5 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.0 | 3,300.0 | 4.03× faster |
| ix  | 1,024 elements | 3,109.6 | 770.4 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,150.0 | 3,750.0 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,072.5 | 265.4 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.5 | 1,200.0 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,088.3 | 269.2 | 4.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,550.5 | 3,800.0 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,061.7 | 259.4 | 4.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,050.0 | 4.10× faster |
| rollaxis | 1 × 3 | 870.0 | 211.5 | 4.11× faster |
| rollaxis | 16 × 64 | 879.0 | 213.5 | 4.12× faster |
| moveaxis | 1 × 3 | 3,677.0 | 893.0 | 4.12× faster |
| ix  | 3 elements | 3,125.5 | 758.3 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,950.5 | 4,100.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,300.0 | 4.15× faster |
| diff | 3 elements | 2,705.0 | 650.5 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,050.0 | 4,100.0 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.5 | 1,250.0 | 4.16× faster |
| identity | 32 × 32 | 2,692.0 | 646.0 | 4.17× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,066.2 | 255.8 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,400.5 | 3,450.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,089.5 | 260.8 | 4.18× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,580.1 | 2,530.0 | 4.18× faster |
| integer operator.matmul | 3 elements, int64 | 826.9 | 197.3 | 4.19× faster |
| vecdot | 3 elements | 663.0 | 158.0 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,139.3 | 270.9 | 4.21× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,675.0 | 1,110.0 | 4.21× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,400.0 | 330.0 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 3,700.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,500.0 | 4.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,800.0 | 2,050.0 | 4.29× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,670.1 | 2,480.0 | 4.30× faster |
| interp.unordered | 1,024 elements | 56,993.8 | 13,235.2 | 4.31× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,270.1 | 2,150.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| repeat | 3 elements | 1,173.0 | 272.0 | 4.31× faster |
| full like | 3 elements | 1,166.5 | 269.5 | 4.33× faster |
| moveaxis | 16 × 64 | 3,778.1 | 872.5 | 4.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,107.0 | 255.5 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: searchsorted right | 512 elements | 1,430.0 | 330.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.0 | 1,300.0 | 4.35× faster |
| where | 3 elements | 934.4 | 214.8 | 4.35× faster |
| all | 1,024 elements | 2,848.9 | 654.4 | 4.35× faster |
| take | 3 elements | 1,215.0 | 279.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,125.2 | 257.7 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 876.1 | 200.2 | 4.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,170.3 | 267.4 | 4.38× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,131.5 | 258.0 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 870.8 | 198.4 | 4.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,800.0 | 2,000.0 | 4.40× faster |
| full | 3 elements | 880.0 | 199.5 | 4.41× faster |
| fabs | 1,024 elements | 2,074.5 | 470.0 | 4.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,230.4 | 7,070.1 | 4.42× faster |
| linspace: dtype=int64 | 512 samples | 8,565.1 | 1,935.1 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 700.0 | 4.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 7,100.0 | 1,600.0 | 4.44× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,158.4 | 260.4 | 4.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,210.1 | 720.0 | 4.46× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,144.6 | 255.5 | 4.48× faster |
| unique: return index | 512 elements | 14,950.2 | 3,330.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.5 | 800.0 | 4.50× faster |
| hstack | 1,024 elements | 2,530.7 | 560.4 | 4.52× faster |
| Arguments: searchsorted right | 8 elements | 1,310.1 | 290.0 | 4.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 914.3 | 200.7 | 4.56× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 906.4 | 198.9 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 903.5 | 197.8 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.5 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 898.1 | 196.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 910.1 | 198.9 | 4.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| cumsum | 1,024 elements | 6,057.6 | 1,318.5 | 4.59× faster |
| 3D vector subtraction | existing row, tuple as left operand | 926.4 | 201.4 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 650.0 | 4.62× faster |
| Array method: any | 1,024 elements | 1,844.0 | 399.5 | 4.62× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 926.1 | 200.5 | 4.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,100.5 | 5,650.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.5 | 1,200.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| ones | 1,024 elements | 1,401.0 | 301.7 | 4.64× faster |
| 2D vector addition | existing row, tuple as left operand | 900.2 | 193.6 | 4.65× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 937.1 | 200.9 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.5 | 600.0 | 4.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,715.2 | 2,080.0 | 4.67× faster |
| 3D vector subtraction | existing row, tuple as right operand | 928.2 | 198.6 | 4.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,625.0 | 560.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D vector cross product | pre-existing rows | 551.6 | 117.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 8,500.0 | 1,800.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,500.5 | 1,800.0 | 4.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,165.1 | 670.0 | 4.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,700.1 | 780.0 | 4.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,800.5 | 800.0 | 4.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,430.0 | 510.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 8,100.5 | 1,700.0 | 4.76× faster |
| Arguments: index range | 8 × 3, float64 | 3,145.1 | 660.0 | 4.77× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 650.5 | 4.77× faster |
| Arguments: unique equal nan | 512 elements | 13,685.2 | 2,870.1 | 4.77× faster |
| 3D vector addition | existing row, tuple as left operand | 935.2 | 196.1 | 4.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,345.0 | 910.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,600.0 | 1,800.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,600.0 | 1,800.0 | 4.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.1 | 890.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 750.5 | 4.80× faster |
| Output reuse: var | 512 × 3, float64 | 30,750.5 | 6,410.1 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 750.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 930.4 | 193.8 | 4.80× faster |
| 2D vector addition | existing row, tuple as right operand | 917.7 | 190.4 | 4.82× faster |
| array | 1,024 elements | 28,973.9 | 6,009.2 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 8,200.0 | 1,700.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,200.0 | 1,700.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 8,201.0 | 1,700.0 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.5 | 600.0 | 4.83× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,130.0 | 440.0 | 4.84× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,185.0 | 450.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| zeros like: dtype=bool | 8 elements | 1,360.1 | 280.0 | 4.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,625.0 | 540.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 750.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,830.0 | 580.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,300.0 | 1,700.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,300.0 | 1,700.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 8,300.0 | 1,700.0 | 4.88× faster |
| 3D vector addition | existing row, tuple as right operand | 936.0 | 191.4 | 4.89× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,695.4 | 6,665.1 | 4.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.5 | 700.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.5 | 700.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,400.0 | 1,700.0 | 4.94× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,785.5 | 6,415.1 | 4.95× faster |
| Output reuse: std | 512 × 3, float64 | 32,620.5 | 6,580.1 | 4.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,920.0 | 790.0 | 4.96× faster |
| expand dims | 1,024 elements | 2,140.5 | 430.5 | 4.97× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,780.1 | 760.0 | 4.97× faster |
| radians | 1,024 elements | 1,861.5 | 373.5 | 4.98× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,415.1 | 685.0 | 4.99× faster |
| cross | 1,024 × 3 | 30,181.4 | 6,052.7 | 4.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,025.2 | 3,010.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,500.0 | 1,700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,500.0 | 1,700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.5 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| deg2rad | 1,024 elements | 1,856.9 | 370.4 | 5.01× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,970.1 | 1,380.0 | 5.05× faster |
| expand dims | 3 elements | 2,189.5 | 431.5 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.5 | 650.0 | 5.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,910.1 | 770.0 | 5.08× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,945.4 | 6,090.1 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| Arguments: std correction | 512 × 3, float64 | 31,935.4 | 6,250.1 | 5.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,600.5 | 5,200.5 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| inner | 3 elements | 843.5 | 164.5 | 5.13× faster |
| indices | 32 × 32 | 3,722.6 | 725.5 | 5.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,670.4 | 5,975.1 | 5.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,215.1 | 820.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Array method: all | 3 elements | 1,273.3 | 247.5 | 5.14× faster |
| Arguments: var correction | 512 × 3, float64 | 30,805.4 | 5,980.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,250.5 | 1,600.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.5 | 1,200.0 | 5.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,410.1 | 1,820.0 | 5.17× faster |
| operator.matmul | 3 elements | 781.0 | 151.0 | 5.17× faster |
| outer | 3 elements | 2,227.5 | 430.0 | 5.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,150.0 | 800.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,300.0 | 1,600.0 | 5.19× faster |
| ones like | 1,024 elements | 1,952.0 | 374.0 | 5.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 650.5 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,570.0 | 300.0 | 5.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,410.0 | 650.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,850.0 | 1,100.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,450.5 | 1,400.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.5 | 600.0 | 5.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,410.0 | 450.0 | 5.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,295.0 | 800.0 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,200.0 | 4,300.0 | 5.40× faster |
| Output reuse: mean | 512 × 3, float64 | 12,955.2 | 2,400.0 | 5.40× faster |
| zeros like: dtype=float | 8 elements | 1,190.0 | 220.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| zeros like: dtype=int | 8 elements | 1,200.0 | 220.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,200.5 | 1,300.0 | 5.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| meshgrid | two 32-element vectors | 17,815.8 | 3,204.5 | 5.56× faster |
| 3D vector dot product | pre-existing rows | 641.8 | 115.2 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.5 | 700.0 | 5.57× faster |
| 2D vector dot product | pre-existing rows | 641.1 | 115.0 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.5 | 1,000.0 | 5.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,530.0 | 630.0 | 5.60× faster |
| determinant | 32 × 32 | 11,021.1 | 1,965.6 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,300.0 | 5.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,650.0 | 650.0 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 1,520.0 | 270.0 | 5.63× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,470.1 | 1,500.1 | 5.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| broadcast to | 1,024 elements | 3,126.5 | 551.0 | 5.67× faster |
| ravel multi index | 1,024 elements | 4,921.6 | 865.5 | 5.69× faster |
| linalg.det | 32 × 32 | 11,025.2 | 1,934.4 | 5.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,875.1 | 1,380.0 | 5.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 250.0 | 5.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,550.1 | 620.1 | 5.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| broadcast to | 3 elements | 3,095.5 | 538.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 1,300.0 | 5.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 9,045.1 | 1,550.1 | 5.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,165.1 | 880.0 | 5.87× faster |
| dot | 3 elements | 645.5 | 109.1 | 5.92× faster |
| ones like | 3 elements | 1,470.0 | 247.0 | 5.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,965.1 | 1,330.1 | 5.99× faster |
| Array method: mean | 1,024 elements | 3,434.6 | 573.5 | 5.99× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,690.6 | 6,115.1 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,000.0 | 500.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,845.8 | 11,280.1 | 6.01× faster |
| linspace: dtype=float64 | 512 samples | 6,980.1 | 1,160.0 | 6.02× faster |
| zeros like: dtype=float | 512 elements | 1,530.0 | 250.0 | 6.12× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,900.0 | 310.0 | 6.13× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,515.8 | 10,625.1 | 6.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,945.8 | 11,150.2 | 6.18× faster |
| zeros like: dtype=int | 512 elements | 1,550.0 | 250.0 | 6.20× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,000.5 | 3,700.0 | 6.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,005.2 | 2,410.1 | 6.23× faster |
| isneginf | 3 elements | 1,579.0 | 253.0 | 6.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,105.1 | 810.0 | 6.30× faster |
| sum | 1,024 elements | 2,143.2 | 339.1 | 6.32× faster |
| around | 3 elements | 1,507.0 | 237.5 | 6.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,910.0 | 300.0 | 6.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,960.1 | 1,090.0 | 6.39× faster |
| random.uniform | 3 elements | 2,212.5 | 346.0 | 6.39× faster |
| Array protocol: contains | 1,024 int64 elements | 2,376.9 | 371.5 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| std | 1,024 elements | 14,578.2 | 2,234.5 | 6.52× faster |
| mean | 1,024 elements | 4,534.1 | 688.5 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: prod | 512 × 3, float64 | 8,670.1 | 1,310.0 | 6.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,630.7 | 9,410.1 | 6.66× faster |
| Array method: mean | 3 elements | 2,969.0 | 446.0 | 6.66× faster |
| ones | 3 elements | 981.3 | 146.5 | 6.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| argsort | 3 elements, non-monotonic | 1,730.0 | 257.5 | 6.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.0 | 900.0 | 6.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 14,150.0 | 2,100.0 | 6.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,400.0 | 800.0 | 6.75× faster |
| Output reuse: amin | 512 × 3, float64 | 18,585.3 | 2,745.1 | 6.77× faster |
| squared length | 3 elements | 727.6 | 106.8 | 6.81× faster |
| meshgrid | two 3-element vectors | 16,039.7 | 2,334.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,500.0 | 800.0 | 6.88× faster |
| Output reuse: amax | 512 × 3, float64 | 18,970.3 | 2,750.0 | 6.90× faster |
| argmin | 3 elements | 1,469.0 | 212.5 | 6.91× faster |
| argmax | 3 elements | 1,435.5 | 207.5 | 6.92× faster |
| ptp | 3 elements | 2,833.0 | 407.0 | 6.96× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,300.1 | 760.0 | 6.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,600.0 | 800.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,890.0 | 270.0 | 7.00× faster |
| Arguments: interp period | 8 elements | 11,445.1 | 1,630.0 | 7.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,285.0 | 750.0 | 7.05× faster |
| 3D vector squared length | pre-existing rows | 770.0 | 108.4 | 7.10× faster |
| 2D vector squared length | pre-existing rows | 776.6 | 109.2 | 7.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,910.1 | 970.0 | 7.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,435.0 | 340.0 | 7.16× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,160.1 | 720.0 | 7.17× faster |
| argwhere | 1,024 elements | 6,447.6 | 896.9 | 7.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| diagflat | 32 elements | 4,977.6 | 689.5 | 7.22× faster |
| hstack | 3 elements | 1,794.8 | 246.2 | 7.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,860.3 | 2,715.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 450.0 | 7.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,200.0 | 300.0 | 7.33× faster |
| Output reuse: prod | 8 × 3, float64 | 2,275.0 | 310.0 | 7.34× faster |
| linspace: dtype=bool | 512 samples | 7,830.1 | 1,065.0 | 7.35× faster |
| nansum | 1,024 elements, finite/NaN | 10,242.1 | 1,390.0 | 7.37× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| interp.periodic | 3 elements | 11,047.7 | 1,493.0 | 7.40× faster |
| Output reuse: sum | 8 × 3, float64 | 2,375.0 | 320.0 | 7.42× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,400.2 | 2,715.1 | 7.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 450.0 | 7.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 450.0 | 7.56× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,180.1 | 420.0 | 7.57× faster |
| Output reuse: amin | 8 × 3, float64 | 2,510.0 | 330.0 | 7.61× faster |
| zeros like | 1,024 elements | 1,565.9 | 205.7 | 7.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,125.3 | 3,685.0 | 7.63× faster |
| searchsorted | 3 elements | 1,321.0 | 171.0 | 7.73× faster |
| zeros like | 3 elements | 1,203.1 | 154.0 | 7.81× faster |
| Output reuse: amax | 8 × 3, float64 | 2,660.0 | 340.0 | 7.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,095.7 | 7,645.1 | 7.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 1,800.0 | 7.94× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Array protocol: repr | 1,024 int64 elements | 46,400.6 | 5,794.0 | 8.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,955.1 | 740.0 | 8.05× faster |
| linspace: endpoint=False | 512 samples | 5,725.1 | 710.0 | 8.06× faster |
| diagflat | 3 elements | 4,574.6 | 567.0 | 8.07× faster |
| cumsum | 3 elements | 2,319.0 | 285.0 | 8.14× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,760.0 | 460.0 | 8.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,855.1 | 960.0 | 8.18× faster |
| Output reuse: any | 8 × 3, float64 | 2,455.1 | 300.0 | 8.18× faster |
| indices | 2 × 2 | 2,793.5 | 340.0 | 8.22× faster |
| round | 3 elements | 1,440.7 | 170.4 | 8.45× faster |
| linspace: dtype=int64 | 8 samples | 7,020.0 | 830.0 | 8.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,401.0 | 1,700.0 | 8.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,085.7 | 6,815.1 | 8.52× faster |
| Output reuse: all | 8 × 3, float64 | 2,560.0 | 300.0 | 8.53× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,690.8 | 7,105.1 | 8.54× faster |
| linspace | 1,024 elements | 6,901.1 | 807.7 | 8.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,065.8 | 7,120.1 | 8.58× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,230.0 | 260.0 | 8.58× faster |
| cumprod | 3 elements | 1,888.4 | 219.3 | 8.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,065.8 | 7,050.1 | 8.66× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,440.7 | 6,400.0 | 8.66× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,610.8 | 6,720.1 | 8.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,150.8 | 6,985.1 | 8.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,965.1 | 680.0 | 8.77× faster |
| linspace: retstep=True | 512 samples | 6,405.1 | 730.0 | 8.77× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,485.0 | 280.0 | 8.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,240.1 | 700.0 | 8.91× faster |
| tile | 1,024 elements | 4,622.6 | 517.0 | 8.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,600.0 | 9.00× faster |
| isposinf | 3 elements | 2,037.0 | 225.5 | 9.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,030.8 | 6,945.1 | 9.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,400.4 | 3,670.1 | 9.10× faster |
| isclose | 1,024 elements | 22,401.8 | 2,461.5 | 9.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,510.7 | 6,945.1 | 9.14× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,860.8 | 6,840.1 | 9.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,195.7 | 6,215.1 | 9.20× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,920.7 | 6,320.1 | 9.32× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,500.8 | 6,780.1 | 9.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,490.2 | 1,010.0 | 9.40× faster |
| prod | 3 elements | 2,115.0 | 225.0 | 9.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,355.0 | 250.0 | 9.42× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 59,850.8 | 6,280.1 | 9.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,500.0 | 9.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,285.1 | 650.0 | 9.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,925.7 | 6,130.1 | 9.78× faster |
| Arguments: unique options | 512 elements | 39,045.5 | 3,990.0 | 9.79× faster |
| clip | 3 elements | 2,527.8 | 257.9 | 9.80× faster |
| Output reuse: all | 512 × 3, float64 | 8,370.2 | 850.0 | 9.85× faster |
| unique: return index | 8 elements | 6,000.1 | 590.0 | 10.17× faster |
| amin | 3 elements | 1,688.4 | 166.0 | 10.17× faster |
| amax | 3 elements | 1,684.6 | 164.9 | 10.22× faster |
| squared distance | 3 elements | 1,223.8 | 117.9 | 10.38× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,810.0 | 270.0 | 10.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,000.2 | 1,140.1 | 10.53× faster |
| sum | 3 elements | 1,767.9 | 167.5 | 10.55× faster |
| any | 3 elements | 2,934.0 | 277.0 | 10.59× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,710.0 | 350.0 | 10.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,900.0 | 1,300.0 | 10.69× faster |
| 3D vector squared distance | pre-existing rows | 1,318.4 | 123.2 | 10.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 34,250.5 | 3,200.0 | 10.70× faster |
| determinant | 3 × 3 | 3,336.4 | 310.1 | 10.76× faster |
| linalg.det | 3 × 3 | 3,363.0 | 307.7 | 10.93× faster |
| 2D vector squared distance | pre-existing rows | 1,321.4 | 120.5 | 10.97× faster |
| linspace: dtype=float64 | 8 samples | 6,255.0 | 570.0 | 10.97× faster |
| Output reuse: any | 512 × 3, float64 | 8,560.1 | 780.0 | 10.97× faster |
| any | 1,024 elements | 3,382.0 | 308.0 | 10.98× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,860.1 | 350.0 | 11.03× faster |
| linspace: retstep=True | 8 samples | 5,630.1 | 510.0 | 11.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,401.0 | 1,300.0 | 11.08× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,120.0 | 280.0 | 11.14× faster |
| linspace: dtype=bool | 8 samples | 6,690.1 | 600.0 | 11.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,160.0 | 190.0 | 11.37× faster |
| linspace: endpoint=False | 8 samples | 5,270.1 | 455.0 | 11.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 36,000.5 | 3,100.5 | 11.61× faster |
| allclose | 1,024 elements | 25,867.9 | 2,179.5 | 11.87× faster |
| 3D vector distance | pre-existing rows | 2,170.7 | 181.6 | 11.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,350.1 | 280.0 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,501.0 | 1,200.0 | 12.08× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 27,615.3 | 2,285.1 | 12.08× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,250.1 | 430.0 | 12.21× faster |
| 2D vector distance | pre-existing rows | 2,142.8 | 175.5 | 12.21× faster |
| 2D vector length (norm) | pre-existing rows | 1,587.0 | 129.5 | 12.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,285.1 | 430.0 | 12.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 27,585.3 | 2,210.0 | 12.48× faster |
| distance | 3 elements | 2,189.6 | 172.3 | 12.71× faster |
| linalg.norm | 3 elements | 1,581.1 | 123.8 | 12.77× faster |
| all | 3 elements | 2,362.2 | 184.4 | 12.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,350.0 | 1,100.0 | 13.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,800.0 | 1,100.0 | 13.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,050.0 | 1,100.0 | 13.68× faster |
| unravel index | 1,024 elements | 15,015.2 | 1,085.5 | 13.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,350.5 | 1,100.0 | 13.95× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,655.0 | 260.0 | 14.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,500.5 | 1,100.0 | 14.09× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,110.1 | 290.0 | 14.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 31,270.4 | 2,200.0 | 14.21× faster |
| 3D vector length (norm) | pre-existing rows | 1,854.6 | 128.7 | 14.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,000.0 | 1,100.0 | 14.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,350.5 | 500.0 | 14.70× faster |
| tile | 3 elements | 3,949.1 | 266.5 | 14.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 24,735.3 | 1,660.0 | 14.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 500.0 | 15.00× faster |
| nansum | 3 elements, finite/NaN | 5,819.6 | 381.0 | 15.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,201.0 | 900.0 | 15.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,800.0 | 1,000.0 | 15.80× faster |
| normalize | 3 elements | 2,459.6 | 155.2 | 15.85× faster |
| roll | 1,024 elements | 12,047.2 | 753.0 | 16.00× faster |
| Output reuse: mean | 8 × 3, float64 | 5,290.1 | 330.0 | 16.03× faster |
| mean | 3 elements | 4,415.6 | 273.0 | 16.17× faster |
| argwhere | 3 elements | 3,092.7 | 186.2 | 16.61× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 360,059.7 | 21,515.3 | 16.74× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,525.0 | 270.0 | 16.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,800.0 | 1,000.0 | 16.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 900.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,700.5 | 900.0 | 17.45× faster |
| 3D vector normalization | pre-existing rows | 2,853.7 | 163.2 | 17.49× faster |
| linspace | 3 elements | 5,398.5 | 308.4 | 17.50× faster |
| Output reuse: var | 8 × 3, float64 | 11,910.2 | 660.0 | 18.05× faster |
| nanmax | 3 elements, finite/NaN | 3,221.0 | 177.5 | 18.15× faster |
| 2D vector normalization | pre-existing rows | 2,929.7 | 161.1 | 18.19× faster |
| Array protocol: contains | 3 int64 elements | 1,878.5 | 102.8 | 18.27× faster |
| nanmin | 3 elements, finite/NaN | 3,234.5 | 177.0 | 18.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,600.5 | 900.0 | 18.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,800.0 | 800.0 | 18.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,135.1 | 330.0 | 18.59× faster |
| Output reuse: std | 8 × 3, float64 | 12,460.2 | 660.0 | 18.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,900.0 | 800.0 | 19.88× faster |
| Arguments: unique equal nan | 8 elements | 11,165.1 | 560.0 | 19.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,300.0 | 700.0 | 20.43× faster |
| random.randint | 3 elements | 7,388.6 | 356.0 | 20.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 27,250.5 | 1,300.0 | 20.96× faster |
| roll | 3 elements | 10,877.2 | 513.5 | 21.18× faster |
| unique: axis=0, return counts | 512 × 2 | 243,382.9 | 11,390.1 | 21.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.5 | 600.0 | 21.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,195.1 | 560.0 | 21.78× faster |
| unique: axis=0, return index | 512 × 2 | 264,073.2 | 11,980.1 | 22.04× faster |
| Arguments: var correction | 8 × 3, float64 | 11,640.2 | 525.0 | 22.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,915.2 | 890.0 | 22.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,450.5 | 600.0 | 22.42× faster |
| unique: return counts | 8 elements | 11,455.1 | 510.0 | 22.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,750.5 | 600.0 | 22.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,923.3 | 11,825.1 | 23.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,910.1 | 550.0 | 23.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,730.2 | 490.0 | 23.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,720.2 | 500.0 | 25.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 17,850.0 | 700.0 | 25.50× faster |
| Arguments: std correction | 8 × 3, float64 | 12,880.1 | 500.0 | 25.76× faster |
| unique | 3 elements | 9,400.0 | 350.5 | 26.82× faster |
| Arguments: unique options | 8 elements | 22,750.3 | 820.0 | 27.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,735.3 | 800.0 | 28.42× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 19,950.0 | 700.0 | 28.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 20,150.0 | 700.0 | 28.79× faster |
| isclose | 3 elements | 18,109.3 | 555.0 | 32.63× faster |
| std | 3 elements | 12,069.7 | 353.5 | 34.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,255.7 | 1,020.0 | 56.13× faster |
| unique: axis=0, return index | 8 × 2 | 45,285.6 | 730.1 | 62.03× faster |
| allclose | 3 elements | 21,264.8 | 340.0 | 62.54× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,820.8 | 930.0 | 68.62× faster |
| unique: axis=0, return counts | 8 × 2 | 58,255.7 | 820.0 | 71.04× faster |
| 3D vector cross product | pre-existing rows | 21,594.3 | 167.0 | 129.31× faster |
| cross | 3 elements | 22,017.3 | 160.9 | 136.84× faster |
| Array protocol: repr | 3 int64 elements | 32,809.4 | 169.7 | 193.34× faster |
| coplanar | 4 points | 32,428.0 | 82.5 | 393.07× faster |
| coplanar | 1,024 points | 1,372,989.2 | 1,641.0 | 836.68× faster |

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
