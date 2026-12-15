# nvarray common-path full benchmark (x86_64, linux)

Measured on Bill-WSL with Clang 21.1.8 and NumPy 2.5.5 using the shared-transcendentals integration worktree with the refined arctan bound and shared power correction. The portable kernel source SHA-256 begins with `6e298eb27707`.

**2026-12-15 12:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1890/1997**
Median nvarray vs NumPy: **2.59× faster** · Average nvarray vs NumPy: **4.78× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 910.0 | 2,590.0 | 2.85× slower |
| trunc **NumPy wins** | 1,024 elements | 701.0 | 1,977.5 | 2.82× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 890.0 | 2,440.1 | 2.74× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 870.0 | 2,310.0 | 2.66× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 910.0 | 2,340.0 | 2.57× slower |
| ceil **NumPy wins** | 1,024 elements | 828.4 | 2,077.0 | 2.51× slower |
| rint **NumPy wins** | 1,024 elements | 721.0 | 1,737.5 | 2.41× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,515.0 | 3,630.1 | 2.40× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,540.1 | 3,640.0 | 2.36× slower |
| floor **NumPy wins** | 1,024 elements | 702.1 | 1,550.8 | 2.21× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,530.0 | 3,110.0 | 2.03× slower |
| fmin.different **NumPy wins** | 1,024 elements | 788.0 | 1,568.5 | 1.99× slower |
| fmax **NumPy wins** | 1,024 elements | 809.5 | 1,574.5 | 1.95× slower |
| minimum **NumPy wins** | 1,024 elements | 789.6 | 1,450.3 | 1.84× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,560.1 | 2,830.0 | 1.81× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,470.0 | 2,620.1 | 1.78× slower |
| fmin **NumPy wins** | 1,024 elements | 863.0 | 1,532.0 | 1.78× slower |
| maximum **NumPy wins** | 1,024 elements | 789.5 | 1,397.8 | 1.77× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 760.0 | 1,330.0 | 1.75× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,572.8 | 4,269.8 | 1.66× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,430.0 | 2,180.0 | 1.52× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,450.2 | 20,055.3 | 1.49× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,970.0 | 2,925.0 | 1.48× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,022.4 | 4,362.0 | 1.44× slower |
| isnan **NumPy wins** | 1,024 elements | 633.0 | 879.5 | 1.39× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,700.1 | 16,115.3 | 1.38× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,760.0 | 2,415.1 | 1.37× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,145.1 | 18,015.2 | 1.37× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,315.1 | 12,390.2 | 1.33× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 22,025.2 | 29,245.4 | 1.33× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,150.6 | 1,453.1 | 1.26× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,801.0 | 17,200.0 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,800.0 | 23,201.0 | 1.23× slower |
| argmin **NumPy wins** | 1,024 elements | 1,686.5 | 2,077.0 | 1.23× slower |
| pow **NumPy wins** | 1,024 elements | 14,483.2 | 17,749.2 | 1.23× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 732.7 | 894.8 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,900.0 | 21,700.0 | 1.21× slower |
| power **NumPy wins** | 1,024 elements | 14,700.7 | 17,808.2 | 1.21× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 731.7 | 881.6 | 1.20× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,600.5 | 17,550.0 | 1.20× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,450.5 | 17,200.0 | 1.19× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,032.6 | 7,175.6 | 1.19× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,400.0 | 21,700.0 | 1.18× slower |
| isfinite **NumPy wins** | 1,024 elements | 679.5 | 801.0 | 1.18× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 755.5 | 888.4 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,700.0 | 1.17× slower |
| right shift **NumPy wins** | 1,024 elements | 875.4 | 1,026.4 | 1.17× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 903.4 | 1,053.3 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,850.0 | 23,100.0 | 1.16× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,400.0 | 22,401.0 | 1.15× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 783.2 | 900.2 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,750.5 | 22,700.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,901.0 | 21,700.0 | 1.15× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,689.6 | 7,678.1 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,400.0 | 21,100.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,400.0 | 21,100.0 | 1.15× slower |
| argmax **NumPy wins** | 1,024 elements | 1,699.0 | 1,946.5 | 1.15× slower |
| arctan **NumPy wins** | 1,024 elements | 6,200.6 | 7,092.6 | 1.14× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 737.3 | 843.1 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,950.5 | 22,800.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,000.0 | 21,700.0 | 1.14× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 785.6 | 896.0 | 1.14× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,675.1 | 8,730.1 | 1.14× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 810.0 | 920.0 | 1.14× slower |
| log **NumPy wins** | 1,024 elements | 5,522.6 | 6,262.1 | 1.13× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 779.2 | 880.3 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,900.0 | 21,350.5 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,000.0 | 21,400.0 | 1.13× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 787.0 | 885.9 | 1.13× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,000.5 | 20,200.0 | 1.12× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,450.5 | 17,250.5 | 1.12× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,700.5 | 21,701.0 | 1.10× slower |
| vecdot **NumPy wins** | 1,024 elements | 809.0 | 889.0 | 1.10× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 820.0 | 900.0 | 1.10× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,940.1 | 9,770.1 | 1.09× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,680.0 | 1,820.0 | 1.08× slower |
| log1p **NumPy wins** | 1,024 elements | 7,144.1 | 7,738.1 | 1.08× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,300.0 | 19,800.0 | 1.08× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,050.1 | 8,675.1 | 1.08× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,210.1 | 10,990.1 | 1.08× slower |
| log2 **NumPy wins** | 1,024 elements | 5,967.1 | 6,378.1 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,890.3 | 23,375.3 | 1.07× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,950.5 | 18,000.0 | 1.06× slower |
| floor divide **NumPy wins** | 1,024 elements | 10,603.4 | 11,213.2 | 1.06× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,830.2 | 10,300.2 | 1.05× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,800.5 | 15,500.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 111.5 | 116.5 | 1.04× slower |
| sqrt out **NumPy wins** | 512 elements | 900.0 | 940.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 112.0 | 116.5 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,400.5 | 18,000.0 | 1.03× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,100.5 | 15,600.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 110.5 | 113.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 113.0 | 115.5 | 1.02× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,530.0 | 1,560.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 5,400.0 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,670.6 | 1,690.9 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,700.0 | 21,901.0 | 1.01× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,654.0 | 1,667.9 | 1.01× slower |
| true divide **NumPy wins** | 1,024 elements | 976.9 | 984.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,100.0 | 14,200.0 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,350.5 | 22,500.0 | 1.01× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,025.2 | 18,075.2 | 1.00× slower |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 190.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 82.7 | 82.6 | 1.00× faster |
| divide | 1,024 elements | 1,029.9 | 1,027.6 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 83.1 | 82.7 | 1.00× faster |
| Array method: max | 1,024 elements | 895.8 | 889.7 | 1.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,840.1 | 4,800.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 5,400.0 | 1.02× faster |
| Array method: min | 1,024 elements | 919.5 | 900.6 | 1.02× faster |
| left shift | 1,024 elements | 914.7 | 894.9 | 1.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,310.1 | 2,240.1 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 14,100.0 | 1.04× faster |
| Array method: transpose | 1,024 elements | 322.5 | 311.0 | 1.04× faster |
| Array method: tolist | 3 elements | 211.0 | 202.9 | 1.04× faster |
| expm1 | 1,024 elements | 5,624.1 | 5,381.1 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 136,251.8 | 129,971.7 | 1.05× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,000.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 25,646.3 | 24,366.3 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 190.0 | 1.05× faster |
| integer equal | 1,024 elements, int64 | 686.1 | 650.7 | 1.05× faster |
| sign | 1,024 elements | 1,275.5 | 1,207.0 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 5,200.0 | 1.06× faster |
| exp | 1,024 elements | 5,588.1 | 5,280.1 | 1.06× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,900.0 | 16,900.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 16,800.5 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 115,287.0 | 108,052.4 | 1.07× faster |
| floor divide | 3 elements | 437.6 | 407.7 | 1.07× faster |
| power | 3 elements | 449.7 | 413.3 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 723.6 | 659.6 | 1.10× faster |
| Output reuse: log | 8 × 3, float64 | 560.0 | 510.0 | 1.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 281.5 | 255.9 | 1.10× faster |
| isinf | 1,024 elements | 765.0 | 694.5 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,050.5 | 950.5 | 1.11× faster |
| integer not equal | 1,024 elements, int64 | 738.1 | 665.7 | 1.11× faster |
| Array method: transpose | 3 elements | 337.5 | 304.0 | 1.11× faster |
| Output reuse: exp | 512 × 3, float64 | 7,670.1 | 6,905.1 | 1.11× faster |
| greater | 1,024 elements | 687.5 | 617.9 | 1.11× faster |
| operator.left shift | 1,024 elements | 817.7 | 731.9 | 1.12× faster |
| less equal | 1,024 elements | 625.0 | 559.3 | 1.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: clip | 512 × 3, float64 | 3,310.1 | 2,950.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| pow | 3 elements | 453.4 | 402.4 | 1.13× faster |
| logical not | 1,024 elements | 1,155.0 | 1,024.8 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 5,500.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 5,100.0 | 1.13× faster |
| equal | 1,024 elements | 644.8 | 571.4 | 1.13× faster |
| mod | 3 elements | 427.1 | 378.3 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 5,400.0 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,950.5 | 15,000.0 | 1.13× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,350.5 | 15,350.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 110,909.0 | 98,112.8 | 1.13× faster |
| random.uniform | 1,024 elements | 8,119.6 | 7,182.1 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 456.0 | 401.7 | 1.14× faster |
| Array method: tobytes | 3 elements | 157.8 | 138.8 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,150.0 | 5,400.0 | 1.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,785.1 | 7,710.1 | 1.14× faster |
| mod | 1,024 elements | 7,388.0 | 6,475.1 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 331.5 | 290.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 84,917.6 | 74,394.0 | 1.14× faster |
| remainder | 3 elements | 424.8 | 371.8 | 1.14× faster |
| less | 1,024 elements | 689.2 | 599.4 | 1.15× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,085.1 | 5,280.1 | 1.15× faster |
| bincount | 1,024 elements | 1,301.5 | 1,127.0 | 1.15× faster |
| interp | 1,024 elements | 6,444.6 | 5,572.6 | 1.16× faster |
| around | 1,024 elements | 1,938.0 | 1,667.5 | 1.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 490.0 | 1.16× faster |
| integer operator.not equal | 1,024 elements, int64 | 775.0 | 664.2 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 5,300.0 | 1.17× faster |
| Output reuse: cos | 512 × 3, float64 | 8,990.1 | 7,680.1 | 1.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,900.0 | 1.17× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 520.0 | 1.17× faster |
| arctan2 | 1,024 elements | 15,836.2 | 13,483.2 | 1.17× faster |
| remainder | 1,024 elements | 7,759.5 | 6,604.3 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| around.decimals | 1,024 elements | 4,697.6 | 3,990.1 | 1.18× faster |
| not equal | 1,024 elements | 673.1 | 570.0 | 1.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,700.5 | 14,950.5 | 1.18× faster |
| round | 1,024 elements | 1,947.8 | 1,640.9 | 1.19× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 480.1 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,750.5 | 14,901.0 | 1.19× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 385.0 | 1.19× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 9,410.2 | 7,835.1 | 1.20× faster |
| divmod | 1,024 elements | 10,601.1 | 8,784.5 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 480.0 | 1.21× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 715.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 259.2 | 212.7 | 1.22× faster |
| greater equal | 1,024 elements | 693.0 | 568.6 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| sin out | 512 elements | 3,530.1 | 2,865.1 | 1.23× faster |
| square | 3 elements | 410.5 | 333.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,250.5 | 18,800.0 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.0 | 580.0 | 1.24× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 780.0 | 1.24× faster |
| Output reuse: arcsin | 8 × 3, float64 | 610.0 | 490.0 | 1.24× faster |
| Output reuse: power | 8 × 3, float64 | 1,010.0 | 810.0 | 1.25× faster |
| round.decimals | 1,024 elements | 4,923.1 | 3,940.6 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 760.0 | 1.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 760.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,000.0 | 8,750.5 | 1.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.0 | 770.0 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,065.0 | 845.1 | 1.26× faster |
| arccos | 1,024 elements | 6,830.4 | 5,401.6 | 1.26× faster |
| Output reuse: expm1 | 8 × 3, float64 | 570.1 | 450.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,900.0 | 8,600.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,550.5 | 2,800.0 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 635.0 | 500.0 | 1.27× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 755.1 | 1.27× faster |
| Output reuse: exp | 8 × 3, float64 | 575.0 | 450.0 | 1.28× faster |
| trunc | 3 elements | 424.0 | 330.5 | 1.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,700.0 | 18,400.0 | 1.29× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 760.0 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,100.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 246.0 | 190.5 | 1.29× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 740.0 | 1.30× faster |
| sin | 1,024 elements | 6,615.5 | 5,078.3 | 1.30× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 460.0 | 1.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,700.1 | 3,590.1 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,480.1 | 1,130.0 | 1.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,992.8 | 15,259.7 | 1.31× faster |
| cos | 1,024 elements | 7,211.4 | 5,483.3 | 1.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,290.0 | 4,015.1 | 1.32× faster |
| Output reuse: remainder | 8 × 3, float64 | 820.0 | 620.0 | 1.32× faster |
| Output reuse: floor divide | 8 × 3, float64 | 875.0 | 660.0 | 1.33× faster |
| Array method: ravel | 3 elements | 186.0 | 140.2 | 1.33× faster |
| Array method: ravel | 1,024 elements | 187.1 | 140.2 | 1.33× faster |
| float64 | scalar 3 | 201.0 | 150.0 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,625.1 | 9,420.1 | 1.34× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,190.1 | 3,105.1 | 1.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,540.0 | 1,140.0 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 230.0 | 170.0 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,600.2 | 9,190.1 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 4,800.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 4,800.0 | 1.38× faster |
| fromiter | 1,024 elements | 20,794.8 | 15,001.2 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 408.3 | 293.8 | 1.39× faster |
| squeeze | 1 × 3 | 351.5 | 252.0 | 1.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,325.1 | 8,830.1 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 4,800.0 | 1.40× faster |
| multiply | 1,024 elements | 771.6 | 547.7 | 1.41× faster |
| flip | 3 elements | 553.0 | 392.5 | 1.41× faster |
| empty | 1,024 elements | 230.7 | 163.2 | 1.41× faster |
| log10 | 1,024 elements | 9,137.1 | 6,457.1 | 1.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,540.3 | 14,504.2 | 1.42× faster |
| nvarray | 3 elements | 208.7 | 147.2 | 1.42× faster |
| Output reuse: tan | 512 × 3, float64 | 11,810.1 | 8,320.1 | 1.42× faster |
| Array method: reshape | 3 elements | 264.1 | 186.0 | 1.42× faster |
| signbit | 1,024 elements | 639.0 | 450.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 4,700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,310.0 | 905.0 | 1.45× faster |
| integer subtract | 1,024 elements, int64 | 711.8 | 491.0 | 1.45× faster |
| zeros | 3 elements | 208.1 | 143.4 | 1.45× faster |
| Output reuse: divide | 512 × 3, float64 | 1,540.0 | 1,060.0 | 1.45× faster |
| empty | 3 elements | 207.1 | 142.5 | 1.45× faster |
| integer abs | 1,024 elements, int64 | 706.5 | 485.5 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| flip | 1,024 elements | 555.5 | 378.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,650.5 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,900.0 | 7,400.0 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 4,750.0 | 1.47× faster |
| integer absolute | 1,024 elements, int64 | 698.2 | 473.7 | 1.47× faster |
| float64 | scalar 1,024 | 201.5 | 136.0 | 1.48× faster |
| integer multiply | 1,024 elements, int64 | 787.0 | 530.7 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 3,300.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,000.0 | 7,400.0 | 1.49× faster |
| integer minimum | 1,024 elements, int64 | 838.7 | 563.8 | 1.49× faster |
| Array method: prod | 1,024 elements | 1,940.5 | 1,304.0 | 1.49× faster |
| zeros | 1,024 elements | 343.4 | 230.2 | 1.49× faster |
| unique | 1,024 elements | 12,297.7 | 8,208.1 | 1.50× faster |
| subtract | 1,024 elements | 789.0 | 526.2 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,950.0 | 1,300.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,950.0 | 1,300.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,200.0 | 1.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 707.3 | 469.7 | 1.51× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,145.1 | 760.1 | 1.51× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,680.0 | 1,115.0 | 1.51× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.1 | 640.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,950.0 | 2,600.0 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 4,400.0 | 1.52× faster |
| integer operator.multiply | 1,024 elements, int64 | 848.1 | 555.9 | 1.53× faster |
| concatenate | 3 elements | 679.0 | 445.0 | 1.53× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,455.0 | 950.0 | 1.53× faster |
| concatenate | 1,024 elements | 1,166.5 | 760.5 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 520.0 | 1.54× faster |
| integer maximum | 1,024 elements, int64 | 864.1 | 561.4 | 1.54× faster |
| integer operator.subtract | 1,024 elements, int64 | 762.3 | 493.7 | 1.54× faster |
| square | 1,024 elements | 742.0 | 480.5 | 1.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,770.0 | 2,440.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,190.0 | 770.0 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 710.0 | 1.55× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,410.2 | 7,990.1 | 1.55× faster |
| Array method: astype | 1,024 elements | 881.9 | 567.5 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,250.5 | 16,850.5 | 1.56× faster |
| tan | 1,024 elements | 8,585.2 | 5,506.0 | 1.56× faster |
| atleast 1d | 1,024 elements | 357.0 | 228.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,950.5 | 16,550.5 | 1.57× faster |
| take | 1,024 elements | 2,424.0 | 1,543.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.5 | 4,900.0 | 1.57× faster |
| atleast 1d | 3 elements | 361.0 | 229.5 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,740.0 | 1,105.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 950.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 585.0 | 370.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| random.seed | seed value | 1,676.0 | 1,057.5 | 1.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.5 | 1,100.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 4,900.0 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 670.0 | 420.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,950.5 | 3,100.0 | 1.60× faster |
| degrees | 3 elements | 372.9 | 233.2 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,575.0 | 1,610.1 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| rad2deg | 3 elements | 373.0 | 233.0 | 1.60× faster |
| nvarray | 1,024 elements | 321.3 | 200.3 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 4,800.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 4,800.0 | 1.60× faster |
| where(condition): 1d | 8 elements | 450.0 | 280.0 | 1.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,870.0 | 3,030.0 | 1.61× faster |
| hypot | 1,024 elements | 10,496.6 | 6,530.5 | 1.61× faster |
| Array method: flatten | 3 elements | 284.1 | 175.9 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 630.0 | 390.0 | 1.62× faster |
| array | 3 elements | 368.1 | 227.8 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,230.1 | 760.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,050.0 | 1.62× faster |
| bitwise not | 1,024 elements | 659.2 | 406.8 | 1.62× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Arguments: take clip | 512 × 3, float64 | 2,935.1 | 1,810.0 | 1.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,880.0 | 1,770.1 | 1.63× faster |
| Array method: copy | 3 elements | 285.3 | 174.7 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| ptp | 1,024 elements | 2,992.5 | 1,829.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| add | 1,024 elements | 884.5 | 539.8 | 1.64× faster |
| var | 1,024 elements | 13,275.2 | 8,078.6 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,710.8 | 38,655.5 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 27,301.0 | 16,550.5 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 1,000.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,300.0 | 1.65× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,520.0 | 2,130.0 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| var | 3 elements | 11,182.1 | 6,748.6 | 1.66× faster |
| iterable | 3 elements | 189.0 | 113.5 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 6,600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: rint | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,850.0 | 2,900.0 | 1.67× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,170.8 | 38,915.4 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,700.0 | 1.68× faster |
| integer add | 1,024 elements, int64 | 700.1 | 417.7 | 1.68× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,800.0 | 1.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,350.0 | 1,400.0 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 890.0 | 530.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,600.0 | 1.68× faster |
| radians | 3 elements | 386.2 | 229.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,230.0 | 730.0 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 860.0 | 510.0 | 1.69× faster |
| deg2rad | 3 elements | 411.3 | 243.9 | 1.69× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 450.0 | 1.69× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 355.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,700.0 | 1.70× faster |
| multiply | 3 elements | 401.5 | 235.4 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 304.5 | 178.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,050.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,401.0 | 15,400.0 | 1.71× faster |
| add | 3 elements | 410.5 | 238.1 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 2,900.0 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: radians | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,475.5 | 18,825.2 | 1.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,600.0 | 15,400.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| frombuffer.writable | 3 elements | 305.0 | 176.5 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 3,700.0 | 1.73× faster |
| Arguments: fromiter count | 512 Python integers | 13,120.2 | 7,570.1 | 1.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,180.0 | 680.0 | 1.74× faster |
| subtract | 3 elements | 406.7 | 234.3 | 1.74× faster |
| fabs | 3 elements | 411.5 | 237.0 | 1.74× faster |
| iterable | 1,024 elements | 198.5 | 113.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| where(condition): 1d | 512 elements | 1,490.0 | 850.0 | 1.75× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| fmax | 3 elements | 460.0 | 262.0 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 500.0 | 1.76× faster |
| logical or | 1,024 elements | 1,661.3 | 941.7 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 425.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,552.2 | 3,132.3 | 1.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.5 | 1,100.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,201.0 | 15,300.0 | 1.78× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,980.1 | 2,230.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| log1p | 3 elements | 417.0 | 233.5 | 1.79× faster |
| sinh | 1,024 elements | 11,482.7 | 6,428.1 | 1.79× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,890.2 | 7,190.1 | 1.79× faster |
| fromiter | 3 elements | 776.5 | 432.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,500.0 | 2,500.0 | 1.80× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,580.9 | 38,655.5 | 1.80× faster |
| arctan | 3 elements | 379.5 | 210.5 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 2,600.0 | 1.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,500.0 | 15,200.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,700.0 | 14,750.0 | 1.81× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,850.9 | 39,135.5 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,250.0 | 690.0 | 1.81× faster |
| expm1 | 3 elements | 428.5 | 236.5 | 1.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,170.0 | 645.0 | 1.81× faster |
| sin out | 8 elements | 490.0 | 270.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 590.0 | 325.0 | 1.82× faster |
| logical xor | 3 elements | 410.9 | 226.2 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,000.0 | 2,750.5 | 1.82× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,150.1 | 1,730.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 850.0 | 1.82× faster |
| fmin | 3 elements | 479.5 | 262.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 5,900.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,200.0 | 1.83× faster |
| arange | 1,024 elements | 756.5 | 412.6 | 1.83× faster |
| bincount | 3 elements | 424.5 | 231.5 | 1.83× faster |
| log2 | 3 elements | 424.5 | 231.0 | 1.84× faster |
| Arguments: transpose axes | 8 × 3, float64 | 680.0 | 370.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,150.0 | 14,201.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,900.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,500.5 | 5,700.0 | 1.84× faster |
| sinh | 3 elements | 411.0 | 223.0 | 1.84× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,190.1 | 645.0 | 1.85× faster |
| copysign | 3 elements | 473.5 | 256.5 | 1.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,800.0 | 14,500.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| divide | 3 elements | 400.6 | 215.5 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,650.0 | 2,500.0 | 1.86× faster |
| log10 | 3 elements | 433.5 | 233.0 | 1.86× faster |
| Output reuse: add | 512 × 3, float64 | 1,230.0 | 660.0 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 690.1 | 370.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| rint | 3 elements | 427.5 | 228.0 | 1.88× faster |
| empty like | 3 elements | 342.5 | 182.5 | 1.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,440.2 | 9,280.2 | 1.88× faster |
| true divide | 3 elements | 403.8 | 214.8 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 850.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,670.2 | 6,730.1 | 1.88× faster |
| atleast 2d | 1,024 elements | 630.5 | 334.5 | 1.88× faster |
| log | 3 elements | 460.0 | 244.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,600.0 | 3,500.0 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 436.3 | 231.3 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 28,250.5 | 14,950.5 | 1.89× faster |
| logical or | 3 elements | 417.8 | 221.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 27,250.5 | 14,400.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,800.5 | 17,300.0 | 1.90× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 813.8 | 429.2 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,066.4 | 1,089.4 | 1.90× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,400.0 | 17,601.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.5 | 1,000.0 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 410.0 | 1.90× faster |
| where(condition): 2d | 512 × 2 | 5,310.1 | 2,790.1 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 5,093.0 | 2,675.1 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 440.4 | 231.2 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 622.9 | 327.0 | 1.90× faster |
| normalize | 1,024 elements | 3,208.2 | 1,682.4 | 1.91× faster |
| Output reuse: stack | 512 × 3, float64 | 7,920.1 | 4,150.1 | 1.91× faster |
| integer power | 1,024 elements, int64 | 2,081.0 | 1,085.5 | 1.92× faster |
| Output reuse: sign | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,015.0 | 1,570.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 811.9 | 422.6 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 442.0 | 229.8 | 1.92× faster |
| arcsin | 3 elements | 443.5 | 230.5 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 2,113.3 | 1,097.3 | 1.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 23,850.5 | 12,350.0 | 1.93× faster |
| 2D vector addition | pre-existing rows | 441.2 | 228.4 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,950.0 | 1.93× faster |
| 3D vector addition | pre-existing rows | 445.4 | 230.4 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 600.1 | 310.0 | 1.94× faster |
| arccos | 3 elements | 387.2 | 199.9 | 1.94× faster |
| bitwise or | 1,024 elements | 778.6 | 401.0 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,789.9 | 921.5 | 1.94× faster |
| matmul | 1,024 elements | 920.2 | 473.6 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.5 | 900.0 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,417.6 | 4,309.7 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,700.0 | 11,100.0 | 1.95× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 745.0 | 380.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| integer remainder | 3 elements, int64 | 421.4 | 214.7 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 443.0 | 225.6 | 1.96× faster |
| ndim | 3 elements | 284.0 | 144.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 3,100.0 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 2,512.7 | 1,275.6 | 1.97× faster |
| atleast 2d | 3 elements | 660.5 | 335.0 | 1.97× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 360.1 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| isinf | 3 elements | 426.5 | 216.0 | 1.97× faster |
| Array method: copy | 1,024 elements | 506.1 | 255.9 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 465.1 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,550.0 | 2,300.0 | 1.98× faster |
| Array method: astype | 3 elements | 385.7 | 194.9 | 1.98× faster |
| arcsinh | 3 elements | 438.5 | 221.5 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,150.0 | 2,600.0 | 1.98× faster |
| isscalar | 1,024 elements | 847.5 | 427.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,950.5 | 3,000.0 | 1.98× faster |
| isscalar | 3 elements | 846.0 | 426.5 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,800.5 | 14,000.0 | 1.99× faster |
| fmin.different | 3 elements | 400.5 | 201.5 | 1.99× faster |
| integer operator.negative | 1,024 elements, int64 | 643.6 | 323.1 | 1.99× faster |
| frombuffer | 1,024 elements | 355.0 | 178.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,650.0 | 12,350.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 720.0 | 360.0 | 2.00× faster |
| isnan | 3 elements | 398.5 | 199.0 | 2.00× faster |
| random.rand | 3 elements | 704.5 | 351.5 | 2.00× faster |
| bitwise xor | 1,024 elements | 798.3 | 397.5 | 2.01× faster |
| arctan2 | 3 elements | 445.9 | 221.7 | 2.01× faster |
| bitwise invert | 1,024 elements | 674.0 | 334.7 | 2.01× faster |
| negative | 1,024 elements | 629.0 | 312.0 | 2.02× faster |
| integer true divide | 1,024 elements, int64 | 2,555.4 | 1,266.6 | 2.02× faster |
| sqrt out | 8 elements | 465.0 | 230.0 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,650.0 | 2,300.0 | 2.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,590.4 | 16,115.2 | 2.02× faster |
| isfinite | 3 elements | 406.0 | 200.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.5 | 5,400.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 29,000.0 | 14,300.5 | 2.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,409.4 | 694.2 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,800.0 | 5,800.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,250.0 | 11,900.5 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.5 | 2,500.0 | 2.04× faster |
| ndim | 1,024 elements | 295.0 | 144.5 | 2.04× faster |
| Output reuse: isfinite | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| Output reuse: isinf | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| bitwise and | 1,024 elements | 810.7 | 396.6 | 2.04× faster |
| operator.xor | 1,024 elements | 787.4 | 385.1 | 2.04× faster |
| sin | 3 elements | 384.7 | 187.9 | 2.05× faster |
| exp | 3 elements | 472.0 | 230.5 | 2.05× faster |
| integer mod | 3 elements, int64 | 429.2 | 209.4 | 2.05× faster |
| size | 1,024 elements | 324.0 | 158.0 | 2.05× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,605.0 | 1,270.0 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 33,070.5 | 16,100.2 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 355.5 | 173.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.5 | 2,600.0 | 2.06× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,370.0 | 1,150.0 | 2.06× faster |
| Array method: flatten | 1,024 elements | 506.3 | 245.6 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 780.5 | 378.6 | 2.06× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 585.5 | 284.0 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.5 | 800.0 | 2.06× faster |
| size | 3 elements | 325.0 | 157.5 | 2.06× faster |
| cos | 3 elements | 407.1 | 197.2 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 24,200.5 | 11,700.0 | 2.07× faster |
| equal | 3 elements | 430.7 | 208.1 | 2.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.5 | 700.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.5 | 2,700.0 | 2.07× faster |
| tan | 3 elements | 393.8 | 189.7 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 2,600.0 | 2.08× faster |
| maximum | 3 elements | 421.5 | 202.9 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,850.0 | 5,700.5 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 420.5 | 202.2 | 2.08× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 370.0 | 2.08× faster |
| copy | 3 elements | 534.0 | 256.5 | 2.08× faster |
| signbit | 3 elements | 429.0 | 206.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 28,750.5 | 13,800.0 | 2.08× faster |
| frombuffer | 3 elements | 373.5 | 179.0 | 2.09× faster |
| Output reuse: abs | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.5 | 2,300.0 | 2.09× faster |
| Output reuse: positive | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: invert | 8 × 3, int64 | 460.0 | 220.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,650.5 | 13,700.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,100.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 425.8 | 202.9 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| integer power | 3 elements, int64 | 408.6 | 194.3 | 2.10× faster |
| integer pow | 3 elements, int64 | 405.0 | 192.5 | 2.10× faster |
| Output reuse: maximum | 8 × 3, float64 | 695.0 | 330.0 | 2.11× faster |
| repeat | 1,024 elements | 2,873.5 | 1,363.5 | 2.11× faster |
| Arguments: take clip | 8 × 3, float64 | 1,435.0 | 680.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 360.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 5,300.0 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: vecdot | 8 × 3, float64 | 975.1 | 460.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,500.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,930.0 | 1,380.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.5 | 1,600.0 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.5 | 800.0 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,751.0 | 13,500.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,300.0 | 2.13× faster |
| dot | 1,024 elements | 758.8 | 355.8 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 23,700.0 | 11,100.0 | 2.14× faster |
| bitwise or | 3 elements | 403.1 | 188.7 | 2.14× faster |
| minimum | 3 elements | 430.7 | 201.4 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,750.0 | 13,900.0 | 2.14× faster |
| squared distance | 1,024 elements | 1,705.7 | 796.1 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 7,771.4 | 3,623.6 | 2.14× faster |
| column stack | 1,024 elements | 3,066.0 | 1,429.0 | 2.15× faster |
| arange | 3 elements | 470.1 | 218.8 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| empty like | 1,024 elements | 377.0 | 175.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,950.5 | 11,100.5 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,050.5 | 2,800.0 | 2.16× faster |
| right shift | 3 elements | 404.2 | 187.0 | 2.16× faster |
| 2D vector component-wise division | pre-existing rows | 430.6 | 198.9 | 2.16× faster |
| invert | 1,024 elements | 652.5 | 301.3 | 2.17× faster |
| integer add | 3 elements, int64 | 398.4 | 183.9 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| left shift | 3 elements | 510.7 | 235.7 | 2.17× faster |
| floor | 3 elements | 406.5 | 187.6 | 2.17× faster |
| integer multiply | 3 elements, int64 | 402.0 | 185.5 | 2.17× faster |
| integer negative | 3 elements, int64 | 376.7 | 173.8 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 33,050.0 | 15,200.0 | 2.17× faster |
| integer greater | 3 elements, int64 | 408.6 | 187.8 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| bitwise and | 3 elements | 414.0 | 190.1 | 2.18× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 915.0 | 420.1 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| integer positive | 3 elements, int64 | 372.0 | 170.7 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,410.0 | 2,480.1 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,200.0 | 2.18× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 330.0 | 2.18× faster |
| integer greater equal | 3 elements, int64 | 409.6 | 187.7 | 2.18× faster |
| not equal | 3 elements | 427.8 | 196.0 | 2.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 34,585.4 | 15,845.2 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 26,200.0 | 12,000.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 411.4 | 187.8 | 2.19× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,480.1 | 2,500.1 | 2.19× faster |
| integer less | 3 elements, int64 | 410.0 | 186.9 | 2.19× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,759.3 | 1,255.7 | 2.20× faster |
| hypot | 3 elements | 437.3 | 198.9 | 2.20× faster |
| sign | 3 elements | 385.9 | 175.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.0 | 2,200.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 24,600.0 | 11,150.0 | 2.21× faster |
| diagonal | 32 × 32 | 944.5 | 428.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 31,350.5 | 14,200.0 | 2.21× faster |
| integer equal | 3 elements, int64 | 419.1 | 189.8 | 2.21× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,480.0 | 670.0 | 2.21× faster |
| nonzero | 1,024 elements | 3,131.5 | 1,417.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| integer subtract | 3 elements, int64 | 403.9 | 182.7 | 2.21× faster |
| bitwise not | 3 elements | 380.3 | 171.6 | 2.22× faster |
| diagonal | 1 × 3 | 965.5 | 435.5 | 2.22× faster |
| Output reuse: take | 8 × 3, float64 | 2,130.1 | 960.0 | 2.22× faster |
| integer divmod | 3 elements, int64 | 1,003.8 | 452.2 | 2.22× faster |
| bitwise invert | 3 elements | 381.8 | 171.9 | 2.22× faster |
| invert | 3 elements | 380.4 | 171.2 | 2.22× faster |
| logical and | 3 elements | 427.0 | 191.9 | 2.23× faster |
| positive | 3 elements | 377.1 | 169.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.5 | 2,200.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 2,600.0 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 675.9 | 302.1 | 2.24× faster |
| logical not | 3 elements | 389.8 | 174.2 | 2.24× faster |
| operator.divmod | 3 elements | 1,091.1 | 487.2 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,500.0 | 2.24× faster |
| integer absolute | 3 elements, int64 | 369.0 | 164.7 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,300.0 | 2.24× faster |
| interp.periodic | 1,024 elements | 39,021.0 | 17,381.2 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,000.1 | 2,220.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 403.2 | 177.9 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,600.0 | 2.27× faster |
| integer abs | 3 elements, int64 | 382.2 | 168.3 | 2.27× faster |
| operator.matmul | 1,024 elements | 890.5 | 392.0 | 2.27× faster |
| abs | 1,024 elements | 682.2 | 300.1 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,150.5 | 13,700.0 | 2.27× faster |
| Array method: all | 1,024 elements | 1,608.9 | 706.2 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.5 | 2,150.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 32,100.5 | 14,050.0 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| absolute | 1,024 elements | 687.1 | 299.8 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,800.0 | 3,400.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| clip | 1,024 elements | 3,280.3 | 1,416.4 | 2.32× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,575.0 | 680.0 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 462.9 | 198.4 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 459.2 | 196.8 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 24,750.5 | 10,600.0 | 2.33× faster |
| greater | 3 elements | 492.9 | 210.9 | 2.34× faster |
| squared length | 1,024 elements | 830.4 | 354.1 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.5 | 2,600.0 | 2.35× faster |
| less equal | 3 elements | 475.0 | 202.3 | 2.35× faster |
| array split | 1,024 elements | 9,644.6 | 4,106.1 | 2.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,700.0 | 3,700.5 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,750.0 | 11,800.5 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,600.0 | 4,500.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 700.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| bitwise xor | 3 elements | 445.6 | 188.5 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 24,200.5 | 10,200.0 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 456.2 | 192.1 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| greater equal | 3 elements | 481.9 | 202.7 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,350.5 | 11,500.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,800.0 | 3,700.0 | 2.38× faster |
| integer not equal | 3 elements, int64 | 447.6 | 188.1 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| integer maximum | 3 elements, int64 | 430.8 | 180.9 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,900.0 | 11,700.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.0 | 360.0 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,800.0 | 4,500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,250.5 | 2,600.0 | 2.40× faster |
| nonzero | 3 elements | 700.0 | 291.0 | 2.41× faster |
| sqrt | 3 elements | 382.2 | 158.7 | 2.41× faster |
| absolute | 3 elements | 388.4 | 161.1 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 383.1 | 158.9 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,700.0 | 3,600.0 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,800.0 | 11,500.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 30,500.5 | 12,600.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,600.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 32,500.0 | 13,400.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| amax | 1,024 elements | 2,019.5 | 831.5 | 2.43× faster |
| copysign | 1,024 elements | 1,311.5 | 539.5 | 2.43× faster |
| amin | 1,024 elements | 2,021.6 | 831.0 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 384.4 | 157.9 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,500.0 | 2.44× faster |
| abs | 3 elements | 393.6 | 161.3 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| ceil | 3 elements | 492.9 | 201.6 | 2.44× faster |
| column stack | 3 elements | 1,956.5 | 800.0 | 2.45× faster |
| cumprod | 1,024 elements | 5,503.0 | 2,237.8 | 2.46× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,150.0 | 3,300.0 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.1 | 1,160.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 400.1 | 161.7 | 2.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| integer operator.bitwise and | 3 elements, int64 | 456.3 | 183.7 | 2.48× faster |
| result type | 3 elements | 270.0 | 108.6 | 2.49× faster |
| result type | 1,024 elements | 269.6 | 108.4 | 2.49× faster |
| inner | 1,024 elements | 1,013.0 | 407.0 | 2.49× faster |
| prod | 1,024 elements | 2,932.5 | 1,176.5 | 2.49× faster |
| integer operator.less | 3 elements, int64 | 475.2 | 190.4 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| nanmax | 1,024 elements, finite/NaN | 3,809.1 | 1,522.5 | 2.50× faster |
| operator.floordiv | 3 elements | 478.1 | 190.9 | 2.50× faster |
| integer operator.not equal | 3 elements, int64 | 474.0 | 188.6 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,800.0 | 3,500.0 | 2.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,750.0 | 2.51× faster |
| integer operator.remainder | 3 elements, int64 | 480.3 | 190.3 | 2.52× faster |
| 3D vector unary plus | pre-existing rows | 406.7 | 160.8 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| shape | 1,024 elements | 301.0 | 119.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 470.7 | 185.7 | 2.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,800.0 | 2.54× faster |
| integer operator.greater equal | 3 elements, int64 | 472.0 | 186.1 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,950.5 | 5,500.0 | 2.54× faster |
| isneginf | 1,024 elements | 2,039.5 | 804.0 | 2.54× faster |
| operator.left shift | 3 elements | 467.8 | 184.4 | 2.54× faster |
| shape | 3 elements | 302.5 | 119.0 | 2.54× faster |
| in-place mod | 1,024 elements | 8,400.0 | 3,300.0 | 2.55× faster |
| less | 3 elements | 521.2 | 204.7 | 2.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 775.0 | 304.1 | 2.55× faster |
| negative | 3 elements | 412.3 | 161.6 | 2.55× faster |
| copy | 1,024 elements | 846.0 | 331.5 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,501.0 | 4,500.0 | 2.56× faster |
| divmod | 3 elements | 1,086.8 | 424.8 | 2.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,790.1 | 1,090.1 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| flatnonzero | 1,024 elements | 3,970.1 | 1,550.0 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.5 | 1,600.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,300.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,750.0 | 3,800.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,650.0 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 465.8 | 181.3 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 423.2 | 164.6 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.less equal | 3 elements, int64 | 480.4 | 186.8 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 9,500.6 | 3,691.0 | 2.57× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 670.0 | 260.0 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 421.7 | 163.3 | 2.58× faster |
| operator.right shift | 3 elements | 483.8 | 187.3 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 463.9 | 179.5 | 2.58× faster |
| integer mod | 1,024 elements, int64 | 7,946.4 | 3,072.5 | 2.59× faster |
| bool | scalar 1,024 | 310.5 | 120.0 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer remainder | 1,024 elements, int64 | 7,939.3 | 3,066.7 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 464.9 | 179.4 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 270.0 | 2.59× faster |
| random.randint | 1,024 elements | 13,753.2 | 5,282.6 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 426.5 | 163.8 | 2.60× faster |
| Output reuse: take | 512 × 3, float64 | 4,220.1 | 1,620.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.5 | 1,800.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 31,100.5 | 11,900.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 2,200.0 | 2.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 46,200.5 | 17,650.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 423.6 | 161.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,000.0 | 1,900.0 | 2.63× faster |
| where | 1,024 elements | 1,873.5 | 711.2 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,000.0 | 4,550.0 | 2.64× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,150.5 | 3,090.2 | 2.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,250.0 | 1,600.0 | 2.66× faster |
| nanmin | 1,024 elements, finite/NaN | 3,632.0 | 1,366.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,850.5 | 2,200.0 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| transpose | 1 × 3 | 524.5 | 196.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,500.0 | 8,400.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| array equiv | 1,024 elements | 2,559.5 | 953.5 | 2.68× faster |
| bool | scalar 3 | 323.5 | 120.5 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| unravel index | 3 elements | 922.5 | 342.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,850.5 | 10,650.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 2,800.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,120.1 | 780.0 | 2.72× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,040.1 | 750.0 | 2.72× faster |
| operator.xor | 3 elements | 500.7 | 183.7 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,200.0 | 2.73× faster |
| split | 1,024 elements | 10,852.6 | 3,965.1 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,150.0 | 2.74× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 770.0 | 2.74× faster |
| Output reuse: round | 8 × 3, float64 | 1,400.0 | 510.0 | 2.75× faster |
| array equal | 1,024 elements | 2,268.5 | 825.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,900.0 | 3,600.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,050.5 | 2,200.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 32,201.0 | 11,700.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 925.3 | 336.0 | 2.75× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,950.1 | 1,070.0 | 2.76× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,840.0 | 1,030.0 | 2.76× faster |
| array split | 3 elements | 8,464.1 | 3,069.5 | 2.76× faster |
| vstack | 1,024 elements | 3,082.5 | 1,117.5 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| Array method: prod | 3 elements | 801.5 | 290.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,200.0 | 17,400.5 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 3D vector negation | pre-existing rows | 431.0 | 155.1 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 24,050.0 | 8,650.5 | 2.78× faster |
| Arguments: interp period | 512 elements | 18,190.2 | 6,540.1 | 2.78× faster |
| transpose | 16 × 64 | 509.0 | 182.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,150.0 | 410.0 | 2.80× faster |
| operator.divmod | 1,024 elements | 10,253.6 | 3,654.1 | 2.81× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,750.5 | 17,000.0 | 2.81× faster |
| 2D vector negation | pre-existing rows | 433.6 | 154.2 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 2,800.0 | 2.82× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,720.2 | 6,275.1 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 23,600.5 | 8,350.5 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 32,200.5 | 11,300.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 32,051.0 | 11,200.5 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,345.1 | 470.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,040.0 | 1,410.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,600.5 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| diag | 32 elements | 1,570.5 | 546.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| arcsinh | 1,024 elements | 18,615.7 | 6,433.6 | 2.89× faster |
| Array method: max | 3 elements | 665.7 | 229.4 | 2.90× faster |
| Array method: min | 3 elements | 663.9 | 228.4 | 2.91× faster |
| split | 3 elements | 9,467.1 | 3,252.0 | 2.91× faster |
| integer positive | 1,024 elements, int64 | 682.6 | 233.3 | 2.93× faster |
| vstack | 3 elements | 2,405.5 | 820.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 245.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,190.1 | 1,415.1 | 2.96× faster |
| eye | 2 × 2 | 1,260.0 | 424.0 | 2.97× faster |
| integer divide | 3 elements, int64 | 933.3 | 313.9 | 2.97× faster |
| reshape | 1,024 elements | 940.5 | 315.5 | 2.98× faster |
| integer true divide | 3 elements, int64 | 937.9 | 314.0 | 2.99× faster |
| around.decimals | 3 elements | 3,110.5 | 1,039.5 | 2.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place mod | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,240.1 | 745.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 34,600.0 | 11,500.0 | 3.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,955.4 | 9,910.1 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 32,650.5 | 10,800.0 | 3.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,350.0 | 2,100.0 | 3.02× faster |
| operator.floordiv | 1,024 elements | 8,078.1 | 2,671.0 | 3.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,250.0 | 1,400.0 | 3.04× faster |
| count nonzero | 3 elements | 413.0 | 136.0 | 3.04× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,430.0 | 800.0 | 3.04× faster |
| reshape | 3 elements | 858.5 | 282.5 | 3.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,860.0 | 940.0 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| integer floor divide | 1,024 elements, int64 | 8,540.9 | 2,798.4 | 3.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| integer operator.positive | 1,024 elements, int64 | 703.8 | 230.1 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| diag | 3 elements | 1,349.0 | 439.0 | 3.07× faster |
| int64 | scalar 3 | 367.5 | 119.5 | 3.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,045.1 | 1,640.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 1,170.0 | 380.0 | 3.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| degrees | 1,024 elements | 1,829.8 | 587.5 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| isposinf | 1,024 elements | 2,510.0 | 802.0 | 3.13× faster |
| interp | 3 elements | 936.0 | 299.0 | 3.13× faster |
| rad2deg | 1,024 elements | 1,830.2 | 584.6 | 3.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.5 | 1,500.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 495.0 | 157.5 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.5 | 1,300.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| interp.unordered | 3 elements | 947.5 | 299.5 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.5 | 1,500.0 | 3.17× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,480.1 | 780.0 | 3.18× faster |
| integer operator.true divide | 3 elements, int64 | 1,020.3 | 320.3 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,480.0 | 460.0 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,460.1 | 1,070.0 | 3.23× faster |
| Output reuse: stack | 8 × 3, float64 | 3,150.1 | 970.0 | 3.25× faster |
| Arguments: index range | 512 × 3, float64 | 27,550.3 | 8,480.1 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| intp | scalar 3 | 382.0 | 117.5 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,550.0 | 1,700.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.5 | 1,500.0 | 3.27× faster |
| fliplr | 1,024 elements | 458.0 | 140.0 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,400.0 | 3.29× faster |
| fliplr | 3 elements | 463.0 | 140.5 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.5 | 1,500.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,600.0 | 3.31× faster |
| round.decimals | 3 elements | 3,310.0 | 999.0 | 3.31× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 31,150.0 | 9,400.0 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 1,750.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| stack | 1,024 elements | 3,381.5 | 1,016.1 | 3.33× faster |
| int64 | scalar 1,024 | 399.5 | 120.0 | 3.33× faster |
| array equiv | 3 elements | 1,898.5 | 570.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,624.5 | 10,956.1 | 3.34× faster |
| Array protocol: iter | 3 int64 elements | 789.4 | 235.8 | 3.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Array method: any | 3 elements | 1,433.0 | 427.5 | 3.35× faster |
| intp | scalar 1,024 | 392.5 | 117.0 | 3.35× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 650.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 16,300.0 | 4,800.5 | 3.40× faster |
| sort | 3 elements, non-monotonic | 1,065.5 | 313.5 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 41,500.5 | 12,200.0 | 3.40× faster |
| distance | 1,024 elements | 3,074.2 | 903.4 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: clip | 8 × 3, float64 | 2,600.0 | 760.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,955.1 | 570.0 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,770.0 | 515.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 17,200.0 | 5,000.0 | 3.44× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,780.1 | 2,545.0 | 3.45× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| eye | 32 × 32 | 1,742.5 | 502.5 | 3.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,150.0 | 620.0 | 3.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,300.0 | 9,300.5 | 3.47× faster |
| outer | 1,024 elements | 11,412.6 | 3,278.5 | 3.48× faster |
| Array protocol: iter | 1,024 int64 elements | 37,276.5 | 10,703.1 | 3.48× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 17,600.0 | 5,000.0 | 3.52× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,340.1 | 2,075.0 | 3.54× faster |
| searchsorted | 1,024 elements | 14,215.7 | 4,007.6 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,900.0 | 2,500.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 17,500.0 | 4,900.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,650.0 | 1,300.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.5 | 1,200.0 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,280.0 | 3.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,800.5 | 4,400.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,450.0 | 1,230.0 | 3.62× faster |
| diff | 1,024 elements | 3,283.0 | 906.0 | 3.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,350.5 | 1,200.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 17,050.0 | 4,700.0 | 3.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,710.1 | 1,020.0 | 3.64× faster |
| array equal | 3 elements | 1,767.5 | 483.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 16,100.5 | 4,400.5 | 3.66× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,565.0 | 700.0 | 3.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,840.0 | 500.0 | 3.68× faster |
| matmul | 3 elements | 802.0 | 217.9 | 3.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 70,751.0 | 19,200.5 | 3.68× faster |
| broadcast arrays | 3 elements | 1,543.0 | 417.5 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,501.0 | 2,300.0 | 3.70× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,000.0 | 270.0 | 3.70× faster |
| count nonzero | 1,024 elements | 973.0 | 262.5 | 3.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,785.0 | 1,020.0 | 3.71× faster |
| trace | 32 × 32 | 1,477.0 | 397.5 | 3.72× faster |
| broadcast arrays | 1,024 elements | 1,551.5 | 416.5 | 3.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,810.1 | 1,020.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,450.5 | 4,400.0 | 3.74× faster |
| frombuffer.offset | 3 elements | 693.0 | 185.0 | 3.75× faster |
| positive | 1,024 elements | 909.7 | 242.6 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 1,250.0 | 3.76× faster |
| flatnonzero | 3 elements | 1,427.5 | 379.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,500.0 | 4,100.0 | 3.78× faster |
| frombuffer.offset | 1,024 elements | 690.0 | 182.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,550.0 | 1,200.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 19,200.0 | 5,050.0 | 3.80× faster |
| broadcast shapes | 3 elements | 1,412.5 | 371.5 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.1 | 1,160.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,900.0 | 3,900.0 | 3.82× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,250.5 | 4,250.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 16,100.5 | 4,200.0 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 964.1 | 251.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,450.5 | 4,800.0 | 3.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,150.5 | 4,200.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 15,800.0 | 4,100.0 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,500.0 | 4,000.0 | 3.88× faster |
| full | 1,024 elements | 1,108.5 | 286.0 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 972.4 | 250.8 | 3.88× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,195.2 | 2,875.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,600.5 | 4,000.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,400.0 | 4,200.0 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 790.9 | 202.0 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 971.8 | 248.0 | 3.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,900.0 | 3,800.0 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,900.5 | 4,300.0 | 3.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,550.5 | 4,200.0 | 3.94× faster |
| stack | 3 elements | 2,498.0 | 632.9 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,400.0 | 3,900.0 | 3.95× faster |
| trace | 1 × 3 | 1,463.0 | 370.5 | 3.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,400.5 | 3,900.0 | 3.95× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,870.0 | 980.0 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 978.3 | 247.7 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 996.4 | 252.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 992.8 | 250.5 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 990.2 | 249.8 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,003.4 | 252.8 | 3.97× faster |
| Output reuse: sum | 512 × 3, float64 | 9,180.1 | 2,310.0 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 997.8 | 250.6 | 3.98× faster |
| Array method: sum | 3 elements | 660.6 | 165.7 | 3.99× faster |
| ix  | 1,024 elements | 3,084.3 | 773.1 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 968.3 | 242.7 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,320.0 | 330.0 | 4.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,320.1 | 330.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,575.0 | 1,140.0 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,010.7 | 251.7 | 4.02× faster |
| ix  | 3 elements | 3,115.3 | 774.8 | 4.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 989.6 | 245.8 | 4.03× faster |
| diff | 3 elements | 2,560.5 | 634.5 | 4.04× faster |
| ravel multi index | 3 elements | 1,094.5 | 271.0 | 4.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,023.7 | 253.3 | 4.04× faster |
| broadcast shapes | 1,024 elements | 1,435.5 | 354.5 | 4.05× faster |
| Output reuse: radians | 512 × 3, float64 | 2,435.0 | 600.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,650.0 | 4.06× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,860.0 | 950.0 | 4.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,400.5 | 4.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.5 | 1,400.0 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 19,150.0 | 4,700.0 | 4.07× faster |
| rollaxis | 1 × 3 | 843.5 | 207.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,150.0 | 2,000.0 | 4.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,200.0 | 4.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,250.1 | 1,040.0 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,800.0 | 4,600.0 | 4.09× faster |
| rollaxis | 16 × 64 | 844.0 | 206.5 | 4.09× faster |
| moveaxis | 1 × 3 | 3,586.0 | 876.5 | 4.09× faster |
| moveaxis | 16 × 64 | 3,575.0 | 871.5 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 15,201.0 | 3,700.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.5 | 800.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,200.5 | 4,400.0 | 4.14× faster |
| cumsum | 1,024 elements | 4,614.6 | 1,115.5 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 18,250.5 | 4,400.0 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,650.5 | 1,600.0 | 4.16× faster |
| integer operator.matmul | 3 elements, int64 | 820.3 | 197.0 | 4.16× faster |
| Array method: any | 1,024 elements | 1,858.0 | 446.0 | 4.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,046.0 | 250.9 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.5 | 800.0 | 4.19× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 792.4 | 188.5 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,007.8 | 239.7 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,600.0 | 3,700.0 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D vector subtraction | existing row, tuple as left operand | 801.9 | 189.8 | 4.22× faster |
| linspace: dtype=int64 | 512 samples | 9,680.1 | 2,290.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,200.0 | 4,300.0 | 4.23× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,585.1 | 2,500.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,800.5 | 4,200.0 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 798.4 | 188.3 | 4.24× faster |
| 2D vector addition | existing row, tuple as right operand | 807.1 | 190.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.5 | 800.0 | 4.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,910.2 | 2,095.1 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 787.8 | 184.9 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 820.3 | 192.0 | 4.27× faster |
| vecdot | 3 elements | 733.5 | 171.5 | 4.28× faster |
| interp.unordered | 1,024 elements | 56,778.2 | 13,270.7 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 818.4 | 191.1 | 4.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,570.4 | 7,580.1 | 4.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,420.1 | 330.0 | 4.30× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,235.2 | 2,610.0 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 823.8 | 191.0 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 821.1 | 189.9 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 807.9 | 186.5 | 4.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 978.2 | 225.8 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as left operand | 820.5 | 189.1 | 4.34× faster |
| all | 1,024 elements | 2,807.4 | 646.8 | 4.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,500.0 | 1,950.5 | 4.36× faster |
| full | 3 elements | 736.5 | 169.0 | 4.36× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,440.0 | 330.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.5 | 800.0 | 4.38× faster |
| where | 3 elements | 920.6 | 210.1 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 836.5 | 190.8 | 4.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| ones | 1,024 elements | 1,311.6 | 298.9 | 4.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 839.5 | 191.3 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,600.5 | 1,500.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as right operand | 850.5 | 192.6 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,550.5 | 800.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,550.5 | 800.0 | 4.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.5 | 750.0 | 4.47× faster |
| identity | 2 × 2 | 1,981.0 | 442.5 | 4.48× faster |
| 3D vector addition | existing row, tuple as left operand | 856.1 | 191.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,850.0 | 1,300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,455.1 | 2,100.0 | 4.50× faster |
| full like | 1,024 elements | 1,466.0 | 324.0 | 4.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,350.0 | 1,400.0 | 4.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,880.2 | 3,060.0 | 4.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,750.0 | 1,700.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| hstack | 1,024 elements | 2,472.0 | 541.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,800.0 | 1,700.0 | 4.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.0 | 910.0 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,450.5 | 1,400.0 | 4.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,200.0 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| fabs | 1,024 elements | 1,852.0 | 400.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,900.0 | 1,700.0 | 4.65× faster |
| identity | 32 × 32 | 2,547.5 | 547.5 | 4.65× faster |
| Arguments: searchsorted right | 8 elements | 1,350.1 | 290.0 | 4.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.5 | 1,650.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,275.1 | 700.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,500.0 | 1,600.0 | 4.69× faster |
| repeat | 3 elements | 1,091.0 | 232.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.5 | 1,650.0 | 4.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,540.0 | 540.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,410.0 | 510.0 | 4.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,395.1 | 930.0 | 4.73× faster |
| radians | 1,024 elements | 1,833.4 | 386.3 | 4.75× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,740.0 | 1,420.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.5 | 800.0 | 4.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.5 | 800.0 | 4.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,200.5 | 5,500.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,100.5 | 1,700.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,650.5 | 1,600.0 | 4.78× faster |
| 2D vector cross product | pre-existing rows | 536.5 | 112.2 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,160.0 | 450.0 | 4.80× faster |
| unique: return counts | 512 elements | 15,580.2 | 3,240.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,700.0 | 1,600.0 | 4.81× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,700.5 | 1,600.0 | 4.81× faster |
| Output reuse: std | 512 × 3, float64 | 32,000.4 | 6,645.0 | 4.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,800.0 | 580.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.5 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,750.0 | 1,600.0 | 4.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,085.1 | 430.0 | 4.85× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,300.0 | 680.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| array | 1,024 elements | 28,452.9 | 5,857.0 | 4.86× faster |
| take | 3 elements | 1,314.5 | 270.5 | 4.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,695.1 | 760.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,590.0 | 530.0 | 4.89× faster |
| expand dims | 3 elements | 2,076.5 | 424.0 | 4.90× faster |
| inner | 3 elements | 812.0 | 165.5 | 4.91× faster |
| Arguments: index range | 8 × 3, float64 | 3,045.1 | 620.0 | 4.91× faster |
| full like | 3 elements | 1,064.0 | 216.5 | 4.91× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,690.1 | 750.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.5 | 1,400.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,830.0 | 370.0 | 4.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,440.1 | 695.0 | 4.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,025.0 | 810.0 | 4.97× faster |
| unique: return index | 512 elements | 15,575.2 | 3,130.1 | 4.98× faster |
| expand dims | 1,024 elements | 2,117.0 | 425.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,665.5 | 6,510.1 | 5.02× faster |
| Output reuse: var | 512 × 3, float64 | 30,995.4 | 6,170.0 | 5.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.1 | 310.0 | 5.03× faster |
| deg2rad | 1,024 elements | 1,915.9 | 380.4 | 5.04× faster |
| cross | 1,024 × 3 | 30,564.4 | 6,045.3 | 5.06× faster |
| Arguments: std correction | 512 × 3, float64 | 31,440.4 | 6,215.1 | 5.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,800.0 | 750.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| Arguments: searchsorted right | 512 elements | 1,675.0 | 330.0 | 5.08× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,205.4 | 6,130.1 | 5.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,150.5 | 1,600.0 | 5.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| Arguments: var correction | 512 × 3, float64 | 30,555.4 | 5,960.1 | 5.13× faster |
| zeros like: dtype=bool | 8 elements | 1,310.1 | 255.0 | 5.14× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,150.1 | 1,780.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.5 | 700.0 | 5.14× faster |
| operator.matmul | 3 elements | 759.0 | 147.5 | 5.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.1 | 840.0 | 5.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.5 | 1,200.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,100.5 | 1,550.5 | 5.22× faster |
| Array method: all | 3 elements | 1,231.5 | 235.3 | 5.23× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,305.0 | 440.0 | 5.24× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.0 | 830.0 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,610.0 | 680.0 | 5.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,775.4 | 6,355.1 | 5.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,850.0 | 1,100.0 | 5.32× faster |
| zeros like: dtype=int | 8 elements | 1,330.0 | 250.0 | 5.32× faster |
| linalg.det | 32 × 32 | 10,417.1 | 1,956.6 | 5.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| outer | 3 elements | 2,009.0 | 376.5 | 5.34× faster |
| Arguments: unique equal nan | 512 elements | 15,005.2 | 2,810.1 | 5.34× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,800.5 | 5,000.0 | 5.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| zeros like: dtype=float | 8 elements | 1,240.1 | 230.0 | 5.39× faster |
| indices | 32 × 32 | 4,260.1 | 788.5 | 5.40× faster |
| broadcast to | 3 elements | 3,033.0 | 560.5 | 5.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 250.0 | 5.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,600.0 | 660.0 | 5.45× faster |
| Arguments: var dtype | 512 × 3, float64 | 32,540.4 | 5,965.1 | 5.46× faster |
| broadcast to | 1,024 elements | 3,065.0 | 561.5 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| determinant | 32 × 32 | 10,369.1 | 1,892.7 | 5.48× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| Output reuse: mean | 512 × 3, float64 | 12,820.2 | 2,290.1 | 5.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,655.0 | 650.0 | 5.62× faster |
| ones like | 1,024 elements | 1,674.0 | 297.5 | 5.63× faster |
| meshgrid | two 32-element vectors | 17,899.7 | 3,173.0 | 5.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 600.0 | 5.67× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,820.1 | 1,380.0 | 5.67× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,800.5 | 4,200.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,260.1 | 1,440.0 | 5.74× faster |
| zeros like: dtype=float | 512 elements | 1,550.0 | 270.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| in-place bitwise xor | 3 elements | 1,150.0 | 200.0 | 5.75× faster |
| linspace: dtype=float64 | 512 samples | 6,670.1 | 1,160.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.5 | 1,200.0 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,350.0 | 1,100.0 | 5.77× faster |
| zeros like: dtype=int | 512 elements | 1,565.0 | 270.0 | 5.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,550.0 | 1,300.0 | 5.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,670.0 | 630.0 | 5.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,080.0 | 870.0 | 5.84× faster |
| dot | 3 elements | 643.1 | 109.3 | 5.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,670.1 | 1,470.1 | 5.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| 3D vector dot product | pre-existing rows | 646.8 | 108.7 | 5.95× faster |
| 2D vector dot product | pre-existing rows | 645.3 | 108.3 | 5.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Array method: mean | 1,024 elements | 3,527.5 | 587.0 | 6.01× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,660.2 | 2,405.1 | 6.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,950.9 | 11,470.1 | 6.10× faster |
| ravel multi index | 1,024 elements | 5,085.1 | 831.0 | 6.12× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,320.1 | 1,350.0 | 6.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,420.0 | 230.0 | 6.17× faster |
| ptp | 3 elements | 2,233.0 | 361.5 | 6.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,235.5 | 6,020.1 | 6.19× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,275.9 | 11,670.2 | 6.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,800.0 | 290.0 | 6.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,000.0 | 3,700.0 | 6.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,990.1 | 1,120.0 | 6.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,100.0 | 6.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,545.8 | 10,550.1 | 6.31× faster |
| Array protocol: contains | 1,024 int64 elements | 2,335.1 | 369.8 | 6.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,600.0 | 1,200.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,700.5 | 2,000.0 | 6.35× faster |
| sum | 1,024 elements | 2,175.4 | 341.5 | 6.37× faster |
| around | 3 elements | 1,348.5 | 211.5 | 6.38× faster |
| random.uniform | 3 elements | 2,055.5 | 321.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,230.1 | 810.0 | 6.46× faster |
| argwhere | 1,024 elements | 6,459.6 | 991.2 | 6.52× faster |
| meshgrid | two 3-element vectors | 16,215.7 | 2,487.5 | 6.52× faster |
| 2D vector squared length | pre-existing rows | 697.4 | 106.7 | 6.54× faster |
| 3D vector squared length | pre-existing rows | 697.8 | 106.1 | 6.58× faster |
| std | 1,024 elements | 14,160.2 | 2,149.0 | 6.59× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,275.1 | 800.0 | 6.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| ones | 3 elements | 973.6 | 147.4 | 6.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,875.8 | 9,590.2 | 6.66× faster |
| Array method: mean | 3 elements | 2,937.5 | 441.0 | 6.66× faster |
| squared length | 3 elements | 711.2 | 106.6 | 6.67× faster |
| Output reuse: sum | 8 × 3, float64 | 2,410.0 | 360.0 | 6.69× faster |
| ones like | 3 elements | 1,262.5 | 186.0 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| linspace: dtype=bool | 512 samples | 7,415.1 | 1,090.0 | 6.80× faster |
| argmax | 3 elements | 1,330.0 | 195.5 | 6.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.5 | 600.0 | 6.83× faster |
| hstack | 3 elements | 1,731.6 | 251.1 | 6.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,500.1 | 795.0 | 6.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,940.1 | 280.0 | 6.93× faster |
| argmin | 3 elements | 1,531.5 | 221.0 | 6.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: prod | 512 × 3, float64 | 8,965.2 | 1,280.0 | 7.00× faster |
| Output reuse: amax | 512 × 3, float64 | 18,735.3 | 2,670.0 | 7.02× faster |
| searchsorted | 3 elements | 1,177.0 | 167.0 | 7.05× faster |
| isneginf | 3 elements | 1,469.5 | 208.0 | 7.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,840.0 | 260.0 | 7.08× faster |
| nansum | 1,024 elements, finite/NaN | 8,504.1 | 1,201.5 | 7.08× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,410.0 | 340.0 | 7.09× faster |
| Output reuse: prod | 8 × 3, float64 | 2,200.0 | 310.0 | 7.10× faster |
| Arguments: interp period | 8 elements | 11,525.2 | 1,605.1 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 33,150.5 | 4,600.0 | 7.21× faster |
| Output reuse: amin | 512 × 3, float64 | 19,140.2 | 2,655.1 | 7.21× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,480.1 | 760.0 | 7.21× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,230.2 | 2,795.1 | 7.24× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,060.1 | 420.0 | 7.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,760.0 | 240.0 | 7.33× faster |
| zeros like | 1,024 elements | 1,529.8 | 206.1 | 7.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,200.0 | 700.0 | 7.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,200.0 | 700.0 | 7.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,200.0 | 700.0 | 7.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,000.0 | 400.0 | 7.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,501.0 | 2,200.0 | 7.50× faster |
| mean | 3 elements | 3,237.5 | 430.0 | 7.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 450.0 | 7.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,045.1 | 930.0 | 7.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,070.2 | 2,615.1 | 7.67× faster |
| diagflat | 32 elements | 5,039.1 | 656.0 | 7.68× faster |
| zeros like | 3 elements | 1,174.0 | 152.0 | 7.72× faster |
| argsort | 3 elements, non-monotonic | 1,708.0 | 220.0 | 7.76× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,850.3 | 3,690.0 | 7.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,270.7 | 7,790.1 | 7.87× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,980.1 | 1,010.0 | 7.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,060.1 | 760.0 | 7.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| linspace: endpoint=False | 512 samples | 6,700.1 | 830.0 | 8.07× faster |
| cumsum | 3 elements | 1,940.0 | 240.0 | 8.08× faster |
| Output reuse: amax | 8 × 3, float64 | 2,510.0 | 310.0 | 8.10× faster |
| interp.periodic | 3 elements | 11,458.6 | 1,415.0 | 8.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,200.0 | 2,000.0 | 8.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,201.0 | 2,000.0 | 8.10× faster |
| Array protocol: repr | 1,024 int64 elements | 47,132.4 | 5,787.8 | 8.14× faster |
| round | 3 elements | 1,386.2 | 169.3 | 8.19× faster |
| linspace | 1,024 elements | 6,653.7 | 807.8 | 8.24× faster |
| indices | 2 × 2 | 2,759.5 | 332.5 | 8.30× faster |
| linspace: dtype=int64 | 8 samples | 8,140.1 | 980.1 | 8.31× faster |
| Output reuse: amin | 8 × 3, float64 | 2,575.1 | 310.0 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,030.1 | 240.0 | 8.46× faster |
| prod | 3 elements | 1,729.5 | 204.0 | 8.48× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,355.8 | 7,350.1 | 8.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,835.1 | 450.0 | 8.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,845.8 | 7,360.1 | 8.54× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,415.1 | 750.0 | 8.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,185.1 | 720.0 | 8.59× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,205.1 | 720.0 | 8.62× faster |
| linspace: retstep=True | 512 samples | 7,510.1 | 870.0 | 8.63× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,495.8 | 7,350.1 | 8.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,810.8 | 7,035.1 | 8.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,935.8 | 7,250.1 | 8.68× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,440.0 | 280.0 | 8.71× faster |
| isposinf | 3 elements | 1,826.0 | 209.0 | 8.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,425.7 | 6,530.1 | 8.79× faster |
| diagflat | 3 elements | 4,676.1 | 531.0 | 8.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,400.7 | 6,950.1 | 8.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,310.8 | 7,155.1 | 8.99× faster |
| Output reuse: all | 8 × 3, float64 | 2,520.0 | 280.0 | 9.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,925.8 | 7,210.1 | 9.00× faster |
| isclose | 1,024 elements | 21,751.8 | 2,415.0 | 9.01× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,710.8 | 6,500.1 | 9.03× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,410.1 | 1,145.0 | 9.09× faster |
| mean | 1,024 elements | 3,824.6 | 419.5 | 9.12× faster |
| Output reuse: any | 8 × 3, float64 | 2,560.0 | 280.0 | 9.14× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,285.8 | 7,110.1 | 9.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,545.8 | 7,085.1 | 9.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,315.7 | 6,465.1 | 9.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,900.0 | 1,700.0 | 9.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,750.5 | 400.0 | 9.38× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,230.7 | 6,570.1 | 9.47× faster |
| Arguments: unique options | 512 elements | 36,725.5 | 3,860.1 | 9.51× faster |
| unique: return index | 8 elements | 6,185.1 | 650.0 | 9.52× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,025.4 | 3,770.1 | 9.56× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,600.1 | 995.0 | 9.65× faster |
| clip | 3 elements | 2,490.1 | 257.8 | 9.66× faster |
| cumprod | 3 elements | 1,846.7 | 190.0 | 9.72× faster |
| squared distance | 3 elements | 1,131.1 | 116.2 | 9.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,460.0 | 250.0 | 9.84× faster |
| tile | 1,024 elements | 4,630.1 | 468.5 | 9.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,555.7 | 6,120.1 | 9.89× faster |
| 3D vector squared distance | pre-existing rows | 1,166.3 | 117.8 | 9.90× faster |
| any | 3 elements | 2,414.0 | 242.5 | 9.95× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,505.1 | 250.0 | 10.02× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,730.1 | 270.0 | 10.11× faster |
| linspace: dtype=bool | 8 samples | 6,375.1 | 630.0 | 10.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,201.0 | 1,600.0 | 10.13× faster |
| determinant | 3 × 3 | 3,070.8 | 303.0 | 10.13× faster |
| 2D vector squared distance | pre-existing rows | 1,187.6 | 116.1 | 10.23× faster |
| amax | 3 elements | 1,707.5 | 166.8 | 10.24× faster |
| linalg.det | 3 × 3 | 3,140.3 | 301.9 | 10.40× faster |
| Output reuse: any | 512 × 3, float64 | 8,030.1 | 770.0 | 10.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,550.1 | 340.0 | 10.44× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,800.0 | 1,600.0 | 10.50× faster |
| amin | 3 elements | 1,755.3 | 167.0 | 10.51× faster |
| linspace: endpoint=False | 8 samples | 5,600.1 | 530.1 | 10.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 30,650.5 | 2,900.0 | 10.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,635.1 | 340.0 | 10.69× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,150.1 | 200.0 | 10.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 32,600.0 | 3,000.0 | 10.87× faster |
| sum | 3 elements | 1,806.5 | 165.3 | 10.93× faster |
| Output reuse: all | 512 × 3, float64 | 8,970.1 | 820.1 | 10.94× faster |
| linspace: dtype=float64 | 8 samples | 7,105.1 | 640.0 | 11.10× faster |
| linspace: retstep=True | 8 samples | 6,405.0 | 575.0 | 11.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,500.0 | 1,450.0 | 11.38× faster |
| any | 1,024 elements | 2,826.5 | 247.5 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 4,919.6 | 416.5 | 11.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 27,075.3 | 2,280.0 | 11.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,210.0 | 270.0 | 11.89× faster |
| allclose | 1,024 elements | 25,255.8 | 2,089.0 | 12.09× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,840.1 | 400.0 | 12.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,950.0 | 1,400.0 | 12.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 27,620.4 | 2,280.0 | 12.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,730.4 | 2,370.0 | 12.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,870.1 | 400.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 17,100.0 | 1,400.0 | 12.21× faster |
| 3D vector distance | pre-existing rows | 2,170.5 | 172.3 | 12.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 17,800.5 | 1,400.0 | 12.71× faster |
| distance | 3 elements | 2,184.1 | 171.7 | 12.72× faster |
| linalg.norm | 3 elements | 1,605.7 | 124.6 | 12.89× faster |
| 2D vector length (norm) | pre-existing rows | 1,568.8 | 121.5 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,100.0 | 1,400.0 | 12.93× faster |
| 2D vector distance | pre-existing rows | 2,188.9 | 168.9 | 12.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 18,250.5 | 1,400.0 | 13.04× faster |
| 3D vector length (norm) | pre-existing rows | 1,612.5 | 123.4 | 13.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| all | 3 elements | 2,345.2 | 169.2 | 13.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 18,100.0 | 1,300.0 | 13.92× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,045.0 | 290.0 | 13.95× faster |
| unravel index | 1,024 elements | 15,107.2 | 1,074.0 | 14.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 18,750.5 | 1,300.0 | 14.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 450.0 | 14.89× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,560.0 | 230.0 | 15.48× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,030.0 | 260.0 | 15.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,745.3 | 1,460.0 | 15.58× faster |
| normalize | 3 elements | 2,444.9 | 155.2 | 15.75× faster |
| Output reuse: mean | 8 × 3, float64 | 5,140.1 | 320.0 | 16.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,200.0 | 1,000.0 | 16.20× faster |
| argwhere | 3 elements | 3,029.0 | 186.7 | 16.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,450.0 | 1,000.0 | 16.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,550.0 | 1,000.0 | 16.55× faster |
| Output reuse: var | 8 × 3, float64 | 11,235.2 | 670.0 | 16.77× faster |
| 3D vector normalization | pre-existing rows | 2,603.0 | 154.7 | 16.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 357,274.7 | 21,010.2 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,201.0 | 1,000.0 | 17.20× faster |
| linspace | 3 elements | 5,345.7 | 310.0 | 17.24× faster |
| 2D vector normalization | pre-existing rows | 2,654.0 | 153.8 | 17.26× faster |
| tile | 3 elements | 4,055.1 | 232.0 | 17.48× faster |
| Output reuse: std | 8 × 3, float64 | 12,180.1 | 690.0 | 17.65× faster |
| nanmin | 3 elements, finite/NaN | 3,206.0 | 181.5 | 17.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,700.0 | 1,000.0 | 17.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 17,750.0 | 1,000.0 | 17.75× faster |
| Array protocol: contains | 3 int64 elements | 1,832.2 | 103.1 | 17.77× faster |
| roll | 1,024 elements | 10,222.1 | 570.0 | 17.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 18,150.0 | 1,000.0 | 18.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 18,500.0 | 1,000.0 | 18.50× faster |
| nanmax | 3 elements, finite/NaN | 3,436.0 | 182.5 | 18.83× faster |
| roll | 3 elements | 9,387.6 | 487.0 | 19.28× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,060.1 | 310.0 | 19.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,160.2 | 590.0 | 20.61× faster |
| random.randint | 3 elements | 6,703.1 | 317.5 | 21.11× faster |
| unique: axis=0, return counts | 512 × 2 | 242,113.0 | 11,465.1 | 21.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,800.5 | 700.0 | 21.14× faster |
| unique: axis=0, return index | 512 × 2 | 237,807.9 | 10,890.2 | 21.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 15,350.0 | 700.0 | 21.93× faster |
| Arguments: unique equal nan | 8 elements | 11,505.2 | 520.0 | 22.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 305,393.8 | 13,390.2 | 22.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,160.2 | 530.0 | 22.94× faster |
| unique: return counts | 8 elements | 11,980.2 | 520.0 | 23.04× faster |
| Arguments: var correction | 8 × 3, float64 | 12,030.2 | 520.0 | 23.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,445.2 | 880.0 | 23.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,905.1 | 480.0 | 24.80× faster |
| Arguments: std correction | 8 × 3, float64 | 12,495.2 | 500.0 | 24.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,165.1 | 480.0 | 25.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 17,801.0 | 700.0 | 25.43× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 18,100.0 | 700.0 | 25.86× faster |
| unique | 3 elements | 8,800.0 | 331.0 | 26.59× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,690.3 | 830.0 | 27.34× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,600.0 | 600.0 | 27.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 16,700.0 | 600.0 | 27.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 18,200.0 | 650.0 | 28.00× faster |
| Arguments: unique options | 8 elements | 24,120.3 | 840.0 | 28.71× faster |
| isclose | 3 elements | 17,704.7 | 546.0 | 32.43× faster |
| std | 3 elements | 12,053.2 | 325.0 | 37.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 30,200.5 | 700.0 | 43.14× faster |
| allclose | 3 elements | 20,342.3 | 355.5 | 57.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 59,065.8 | 1,005.0 | 58.77× faster |
| unique: axis=0, return index | 8 × 2 | 47,025.6 | 740.0 | 63.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,020.8 | 925.0 | 68.13× faster |
| unique: axis=0, return counts | 8 × 2 | 51,230.6 | 710.0 | 72.16× faster |
| cross | 3 elements | 22,205.3 | 161.8 | 137.24× faster |
| 3D vector cross product | pre-existing rows | 22,083.8 | 160.9 | 137.25× faster |
| Array protocol: repr | 3 int64 elements | 33,234.4 | 175.4 | 189.48× faster |
| coplanar | 4 points | 28,688.9 | 75.0 | 382.52× faster |
| coplanar | 1,024 points | 1,300,157.6 | 1,511.5 | 860.18× faster |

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
