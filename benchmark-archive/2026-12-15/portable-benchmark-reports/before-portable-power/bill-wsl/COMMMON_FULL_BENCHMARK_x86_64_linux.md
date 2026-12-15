# nvarray common-path full benchmark (x86_64, linux)

Measured on Bill-WSL with Clang 21.1.8 and NumPy 2.5.5 using the shared-transcendentals integration worktree after the six-function portable table correction. Source archive SHA-256 prefix `9f2cc1cf1dfc`.

**2026-12-15 11:40 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1888/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.81× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 880.0 | 2,820.0 | 3.20× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 860.0 | 2,590.0 | 3.01× slower |
| ceil **NumPy wins** | 1,024 elements | 663.2 | 1,903.9 | 2.87× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 870.0 | 2,410.1 | 2.77× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 870.0 | 2,310.1 | 2.66× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,450.0 | 3,790.1 | 2.61× slower |
| trunc **NumPy wins** | 1,024 elements | 845.0 | 2,164.0 | 2.56× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,500.0 | 3,475.1 | 2.32× slower |
| floor **NumPy wins** | 1,024 elements | 658.4 | 1,521.6 | 2.31× slower |
| fmin **NumPy wins** | 1,024 elements | 794.5 | 1,701.0 | 2.14× slower |
| fmin.different **NumPy wins** | 1,024 elements | 742.5 | 1,522.5 | 2.05× slower |
| rint **NumPy wins** | 1,024 elements | 802.5 | 1,630.5 | 2.03× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,801.0 | 44,100.5 | 2.02× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,710.1 | 3,390.1 | 1.98× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,810.0 | 1.89× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,480.2 | 39,070.5 | 1.82× slower |
| minimum **NumPy wins** | 1,024 elements | 807.2 | 1,445.8 | 1.79× slower |
| maximum **NumPy wins** | 1,024 elements | 796.4 | 1,410.2 | 1.77× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,620.1 | 2,820.0 | 1.74× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 750.0 | 1,300.0 | 1.73× slower |
| fmax **NumPy wins** | 1,024 elements | 876.5 | 1,496.5 | 1.71× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,001.4 | 4,837.3 | 1.61× slower |
| pow **NumPy wins** | 1,024 elements | 16,846.2 | 26,698.4 | 1.58× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,420.0 | 2,230.0 | 1.57× slower |
| power **NumPy wins** | 1,024 elements | 16,345.2 | 25,643.3 | 1.57× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,790.2 | 20,280.3 | 1.47× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,550.1 | 18,165.2 | 1.45× slower |
| isnan **NumPy wins** | 1,024 elements | 597.5 | 856.0 | 1.43× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,370.2 | 16,155.2 | 1.42× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,010.0 | 2,840.1 | 1.41× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,720.0 | 2,310.0 | 1.34× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,050.5 | 21,200.0 | 1.32× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,500.0 | 21,700.0 | 1.32× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 8,915.2 | 11,535.1 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,701.0 | 22,700.0 | 1.28× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,146.0 | 1,448.8 | 1.26× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 750.0 | 940.0 | 1.25× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 770.0 | 960.0 | 1.25× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 707.6 | 881.4 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,700.0 | 23,150.5 | 1.24× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 708.7 | 870.1 | 1.23× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 715.6 | 876.7 | 1.23× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,900.0 | 20,600.0 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,900.5 | 20,600.5 | 1.22× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 715.0 | 869.1 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,001.0 | 20,300.0 | 1.19× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 730.8 | 869.7 | 1.19× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,210.6 | 7,342.1 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,600.5 | 23,100.0 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,700.0 | 1.17× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 736.9 | 859.3 | 1.17× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 735.8 | 853.1 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,300.0 | 20,001.0 | 1.16× slower |
| vecdot **NumPy wins** | 1,024 elements | 792.5 | 915.0 | 1.15× slower |
| right shift **NumPy wins** | 1,024 elements | 886.3 | 1,023.1 | 1.15× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,861.6 | 7,894.6 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.0 | 20,700.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.5 | 20,700.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,400.5 | 20,001.0 | 1.15× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,690.1 | 8,790.1 | 1.14× slower |
| log **NumPy wins** | 1,024 elements | 5,270.6 | 6,015.6 | 1.14× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 744.4 | 847.3 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,900.0 | 20,300.0 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,900.0 | 20,300.0 | 1.13× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 913.3 | 1,019.9 | 1.12× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,000.0 | 1.11× slower |
| square **NumPy wins** | 3 elements | 419.5 | 464.0 | 1.11× slower |
| arctan **NumPy wins** | 1,024 elements | 7,030.6 | 7,761.1 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,500.0 | 19,300.0 | 1.10× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,710.1 | 8,460.1 | 1.10× slower |
| argmax **NumPy wins** | 1,024 elements | 1,587.0 | 1,735.0 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 131.5 | 1.09× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,600.0 | 19,200.0 | 1.09× slower |
| log1p **NumPy wins** | 1,024 elements | 7,362.6 | 8,003.1 | 1.09× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,640.0 | 1,780.0 | 1.09× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,200.0 | 1,300.0 | 1.08× slower |
| argmin **NumPy wins** | 1,024 elements | 1,628.0 | 1,759.0 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,000.0 | 16,200.5 | 1.08× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,300.0 | 15,400.0 | 1.08× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,900.0 | 16,901.0 | 1.06× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,400.2 | 9,980.1 | 1.06× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 4,844.4 | 5,117.9 | 1.06× slower |
| sqrt out **NumPy wins** | 512 elements | 980.0 | 1,030.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,600.0 | 21,401.0 | 1.04× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,370.3 | 22,145.3 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 120.0 | 124.0 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,680.1 | 11,010.1 | 1.03× slower |
| Array method: min **NumPy wins** | 1,024 elements | 860.5 | 886.9 | 1.03× slower |
| divide **NumPy wins** | 1,024 elements | 966.7 | 995.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.0 | 1.03× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,560.0 | 1,605.0 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,900.5 | 21,500.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 121.0 | 124.0 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,575.1 | 8,770.1 | 1.02× slower |
| Array method: max **NumPy wins** | 1,024 elements | 872.0 | 889.5 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 980.8 | 997.7 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,652.8 | 1,681.1 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,700.0 | 1.01× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,270.1 | 2,300.0 | 1.01× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,400.0 | 18,500.0 | 1.01× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,637.0 | 1,642.4 | 1.00× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 646.5 | 647.1 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,700.0 | 1,700.0 | same speed |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,000.0 | same speed |
| Array protocol: len | 3 int64 elements | 80.6 | 80.6 | same speed |
| Array protocol: len | 1,024 int64 elements | 80.6 | 80.6 | same speed |
| Output reuse: power | 8 × 3, float64 | 970.0 | 965.0 | 1.01× faster |
| pow | 3 elements | 496.4 | 491.4 | 1.01× faster |
| power | 3 elements | 475.9 | 468.4 | 1.02× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,250.1 | 5,150.1 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,600.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 30,800.5 | 30,050.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 267.3 | 259.7 | 1.03× faster |
| isfinite | 1,024 elements | 675.5 | 656.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,100.0 | 16,600.0 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 673.1 | 650.8 | 1.03× faster |
| Array method: tolist | 1,024 elements | 25,024.3 | 24,191.3 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 129,330.7 | 124,987.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,600.0 | 20,800.0 | 1.04× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 500.0 | 1.04× faster |
| sign | 1,024 elements | 1,262.6 | 1,211.2 | 1.04× faster |
| exp | 1,024 elements | 5,634.6 | 5,404.1 | 1.04× faster |
| left shift | 1,024 elements | 771.8 | 739.4 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 200.0 | 190.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,450.0 | 16,500.0 | 1.06× faster |
| expm1 | 1,024 elements | 5,936.6 | 5,612.1 | 1.06× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 510.0 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,700.0 | 1.06× faster |
| Array method: transpose | 3 elements | 304.0 | 285.5 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 109,258.9 | 102,472.8 | 1.07× faster |
| Array method: tolist | 3 elements | 210.4 | 197.3 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,400.0 | 1.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 410.0 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,300.0 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 681.6 | 629.9 | 1.08× faster |
| isinf | 1,024 elements | 707.5 | 653.5 | 1.08× faster |
| log2 | 1,024 elements | 9,742.1 | 8,987.6 | 1.08× faster |
| random.uniform | 1,024 elements | 8,231.1 | 7,535.6 | 1.09× faster |
| less equal | 1,024 elements | 608.4 | 556.6 | 1.09× faster |
| squeeze | 1 × 3 | 390.5 | 356.0 | 1.10× faster |
| logical not | 1,024 elements | 1,120.5 | 1,020.5 | 1.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 4,900.0 | 1.10× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 490.0 | 1.10× faster |
| Output reuse: exp | 512 × 3, float64 | 7,530.1 | 6,815.1 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 210.0 | 190.0 | 1.11× faster |
| greater equal | 1,024 elements | 623.8 | 563.2 | 1.11× faster |
| less | 1,024 elements | 607.2 | 544.9 | 1.11× faster |
| divmod | 1,024 elements | 9,646.4 | 8,648.9 | 1.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,520.2 | 7,635.1 | 1.12× faster |
| greater | 1,024 elements | 625.8 | 560.4 | 1.12× faster |
| not equal | 1,024 elements | 630.5 | 562.2 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 14,600.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 154.4 | 137.3 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 452.6 | 402.4 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 4,800.0 | 1.12× faster |
| Output reuse: log2 | 8 × 3, float64 | 530.0 | 470.0 | 1.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 30,700.5 | 27,201.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 106,198.9 | 93,794.2 | 1.13× faster |
| Output reuse: clip | 512 × 3, float64 | 3,285.1 | 2,900.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 323.5 | 285.5 | 1.13× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 600.0 | 1.13× faster |
| operator.left shift | 1,024 elements | 834.8 | 735.1 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,400.0 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 719.3 | 632.6 | 1.14× faster |
| Output reuse: expm1 | 8 × 3, float64 | 525.0 | 460.0 | 1.14× faster |
| bincount | 1,024 elements | 1,311.0 | 1,145.0 | 1.14× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 480.0 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,900.0 | 14,700.0 | 1.15× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.5 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 14,600.5 | 1.16× faster |
| equal | 1,024 elements | 638.3 | 546.8 | 1.17× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,920.3 | 16,170.3 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 4,600.0 | 1.17× faster |
| interp | 1,024 elements | 6,265.1 | 5,336.1 | 1.17× faster |
| Output reuse: cos | 512 × 3, float64 | 8,800.1 | 7,495.1 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.5 | 1.18× faster |
| around.decimals | 1,024 elements | 4,427.6 | 3,751.1 | 1.18× faster |
| round.decimals | 1,024 elements | 4,528.1 | 3,834.5 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 91,449.7 | 77,356.0 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,400.0 | 14,700.5 | 1.18× faster |
| remainder | 1,024 elements | 7,809.6 | 6,592.6 | 1.18× faster |
| arctan2 | 1,024 elements | 15,814.2 | 13,348.7 | 1.18× faster |
| Output reuse: trunc | 8 × 3, float64 | 440.0 | 370.0 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 9,205.1 | 7,735.1 | 1.19× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 510.0 | 1.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 760.0 | 1.20× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 750.1 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 4,750.0 | 1.20× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Output reuse: square | 512 × 3, float64 | 840.1 | 700.0 | 1.20× faster |
| Output reuse: equal | 512 × 3, float64 | 910.0 | 755.1 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 230.0 | 190.0 | 1.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 910.0 | 750.0 | 1.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 910.0 | 750.0 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,800.0 | 1.21× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 460.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 345.5 | 283.5 | 1.22× faster |
| floor divide | 1,024 elements | 8,810.4 | 7,177.6 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 3,000.0 | 1.23× faster |
| mod | 3 elements | 425.4 | 344.6 | 1.23× faster |
| remainder | 3 elements | 428.2 | 346.5 | 1.24× faster |
| mod | 1,024 elements | 8,219.7 | 6,619.4 | 1.24× faster |
| Array method: reshape | 1,024 elements | 263.8 | 211.8 | 1.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,740.1 | 5,400.1 | 1.25× faster |
| round | 1,024 elements | 2,049.7 | 1,640.0 | 1.25× faster |
| Output reuse: greater | 512 × 3, float64 | 945.1 | 755.1 | 1.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,200.0 | 17,700.0 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,700.0 | 1.26× faster |
| around | 1,024 elements | 1,951.5 | 1,545.0 | 1.26× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,480.1 | 3,545.0 | 1.26× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 242.0 | 191.0 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,420.0 | 1,120.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 7,700.0 | 1.27× faster |
| Output reuse: floor divide | 8 × 3, float64 | 830.0 | 650.1 | 1.28× faster |
| arccos | 1,024 elements | 6,716.3 | 5,241.0 | 1.28× faster |
| log10 | 1,024 elements | 8,780.6 | 6,836.1 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,950.5 | 7,700.0 | 1.29× faster |
| Arguments: array copy | 512 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| sin out | 512 elements | 4,080.0 | 3,150.1 | 1.30× faster |
| sin | 1,024 elements | 6,648.8 | 5,059.1 | 1.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,800.0 | 18,100.0 | 1.31× faster |
| integer maximum | 1,024 elements, int64 | 750.0 | 570.2 | 1.32× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,218.8 | 14,544.2 | 1.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,560.1 | 4,190.0 | 1.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 430.4 | 323.8 | 1.33× faster |
| Array method: ravel | 3 elements | 184.6 | 138.4 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,990.2 | 8,985.1 | 1.33× faster |
| Array method: ravel | 1,024 elements | 186.0 | 139.3 | 1.34× faster |
| Arguments: asarray copy | 512 × 3, float64 | 215.0 | 160.1 | 1.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 320.0 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 660.0 | 490.0 | 1.35× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,190.0 | 3,110.0 | 1.35× faster |
| trunc | 3 elements | 507.5 | 376.0 | 1.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,765.1 | 8,680.2 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,460.1 | 9,190.1 | 1.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 990.0 | 730.0 | 1.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 683.4 | 500.9 | 1.36× faster |
| floor divide | 3 elements | 433.3 | 317.5 | 1.36× faster |
| Output reuse: remainder | 8 × 3, float64 | 820.0 | 600.0 | 1.37× faster |
| subtract | 1,024 elements | 721.3 | 526.4 | 1.37× faster |
| Array method: reshape | 3 elements | 261.0 | 190.1 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 1,240.0 | 900.1 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 4,200.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,300.0 | 1.38× faster |
| cos | 1,024 elements | 6,859.6 | 4,942.6 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 4,100.0 | 1.39× faster |
| fromiter | 1,024 elements | 21,320.8 | 15,331.2 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 777.0 | 558.0 | 1.39× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,734.8 | 14,132.7 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 4,200.0 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,700.0 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 1,050.0 | 1.41× faster |
| nvarray | 3 elements | 209.4 | 147.9 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,950.5 | 4,200.0 | 1.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 18,500.0 | 1.42× faster |
| Output reuse: tan | 512 × 3, float64 | 11,545.1 | 8,120.1 | 1.42× faster |
| empty | 1,024 elements | 232.9 | 163.6 | 1.42× faster |
| integer multiply | 1,024 elements, int64 | 755.3 | 529.9 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arcsin | 8 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| zeros | 3 elements | 206.6 | 144.6 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,590.0 | 1,105.0 | 1.44× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,660.0 | 1,150.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| signbit | 1,024 elements | 625.0 | 431.0 | 1.45× faster |
| empty | 3 elements | 206.8 | 142.4 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| integer subtract | 1,024 elements, int64 | 700.1 | 481.0 | 1.46× faster |
| random.seed | seed value | 1,658.0 | 1,138.5 | 1.46× faster |
| flip | 3 elements | 601.5 | 413.0 | 1.46× faster |
| Output reuse: sin | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| float64 | scalar 3 | 190.0 | 130.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,400.0 | 6,400.0 | 1.47× faster |
| float64 | scalar 1,024 | 191.0 | 130.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,650.0 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 530.0 | 360.0 | 1.47× faster |
| zeros | 1,024 elements | 350.3 | 237.8 | 1.47× faster |
| Arguments: fromiter count | 512 Python integers | 11,990.2 | 8,115.1 | 1.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,140.0 | 770.0 | 1.48× faster |
| integer abs | 1,024 elements, int64 | 647.8 | 437.5 | 1.48× faster |
| add | 1,024 elements | 851.9 | 575.3 | 1.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,665.1 | 7,830.2 | 1.49× faster |
| unique | 1,024 elements | 12,290.7 | 8,207.9 | 1.50× faster |
| Arguments: astype copy | 512 × 3, float64 | 240.0 | 160.1 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,400.0 | 1.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 400.0 | 1.50× faster |
| concatenate | 1,024 elements | 1,058.5 | 705.0 | 1.50× faster |
| integer absolute | 1,024 elements, int64 | 680.3 | 452.8 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 4,600.0 | 1.52× faster |
| concatenate | 3 elements | 639.0 | 418.0 | 1.53× faster |
| arctan | 3 elements | 512.5 | 335.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,660.1 | 2,390.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,401.0 | 13,900.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.5 | 1,200.0 | 1.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 795.6 | 515.4 | 1.54× faster |
| iterable | 3 elements | 201.5 | 130.5 | 1.54× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,665.1 | 3,020.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| iterable | 1,024 elements | 202.5 | 131.0 | 1.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,810.0 | 1,170.0 | 1.55× faster |
| flip | 1,024 elements | 645.0 | 416.0 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 760.0 | 490.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,160.0 | 745.0 | 1.56× faster |
| Array method: prod | 1,024 elements | 1,851.5 | 1,189.0 | 1.56× faster |
| square | 1,024 elements | 694.0 | 445.5 | 1.56× faster |
| integer operator.subtract | 1,024 elements, int64 | 729.0 | 466.7 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,000.0 | 6,400.0 | 1.56× faster |
| multiply | 1,024 elements | 882.3 | 564.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,101.0 | 14,100.0 | 1.57× faster |
| array | 3 elements | 368.7 | 234.9 | 1.57× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,560.0 | 990.0 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 2,600.0 | 1.58× faster |
| where(condition): 1d | 8 elements | 410.1 | 260.0 | 1.58× faster |
| tan | 1,024 elements | 8,673.7 | 5,491.6 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,280.0 | 810.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| hypot | 1,024 elements | 9,817.8 | 6,182.8 | 1.59× faster |
| atleast 1d | 1,024 elements | 337.5 | 212.5 | 1.59× faster |
| atleast 1d | 3 elements | 330.5 | 208.0 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 365.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,200.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Array method: flatten | 3 elements | 280.3 | 173.5 | 1.62× faster |
| Array method: copy | 3 elements | 278.6 | 171.6 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,715.0 | 1,050.0 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,160.0 | 710.0 | 1.63× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,090.0 | 1,890.0 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 3,160.1 | 1,930.1 | 1.64× faster |
| rad2deg | 3 elements | 375.5 | 229.1 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,100.0 | 2,500.0 | 1.64× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,900.0 | 13,950.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,200.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,200.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,450.9 | 3,316.7 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| integer add | 1,024 elements, int64 | 701.0 | 425.6 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,600.0 | 13,700.5 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,201.0 | 14,050.5 | 1.65× faster |
| Array method: astype | 1,024 elements | 904.0 | 547.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,950.0 | 4,200.0 | 1.65× faster |
| Arguments: transpose axes | 8 × 3, float64 | 630.0 | 380.0 | 1.66× faster |
| degrees | 3 elements | 371.8 | 224.2 | 1.66× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 650.0 | 1.66× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,230.0 | 740.0 | 1.66× faster |
| var | 1,024 elements | 12,603.2 | 7,573.6 | 1.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,315.1 | 790.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 3,700.0 | 1.68× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 590.0 | 1.68× faster |
| radians | 3 elements | 377.7 | 224.5 | 1.68× faster |
| take | 1,024 elements | 2,410.0 | 1,429.5 | 1.69× faster |
| ptp | 1,024 elements | 2,751.0 | 1,631.0 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 480.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,250.5 | 3,700.5 | 1.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,600.0 | 1.69× faster |
| deg2rad | 3 elements | 376.2 | 221.9 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,770.0 | 1,630.1 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 2,500.0 | 1.70× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,190.0 | 700.0 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.1 | 440.0 | 1.70× faster |
| Output reuse: abs | 512 × 3, float64 | 870.0 | 510.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.1 | 340.0 | 1.71× faster |
| Output reuse: ceil | 8 × 3, float64 | 445.0 | 260.0 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,600.5 | 13,200.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 840.0 | 490.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 290.0 | 169.0 | 1.72× faster |
| frombuffer.writable | 1,024 elements | 289.5 | 168.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 2,850.0 | 1.72× faster |
| frombuffer | 1,024 elements | 335.5 | 195.0 | 1.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 900.0 | 1.72× faster |
| var | 3 elements | 10,514.1 | 6,080.6 | 1.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| logical or | 1,024 elements | 1,636.2 | 942.2 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,100.0 | 12,700.0 | 1.74× faster |
| sin out | 8 elements | 540.0 | 310.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,015.0 | 580.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.5 | 1,000.0 | 1.75× faster |
| subtract | 3 elements | 408.6 | 233.3 | 1.75× faster |
| multiply | 3 elements | 411.1 | 234.7 | 1.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,901.0 | 12,500.0 | 1.75× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,210.0 | 690.0 | 1.75× faster |
| add | 3 elements | 413.5 | 235.2 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,900.0 | 1.76× faster |
| sinh | 1,024 elements | 12,879.7 | 7,319.1 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| copysign | 3 elements | 440.5 | 250.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 4,847.4 | 2,748.0 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| where(condition): 1d | 512 elements | 1,430.0 | 810.0 | 1.77× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 430.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,851.0 | 41,595.6 | 1.78× faster |
| Output reuse: add | 512 × 3, float64 | 1,155.0 | 650.0 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,120.0 | 630.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,450.0 | 2,500.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,150.0 | 5,700.0 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,895.4 | 17,895.2 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,300.0 | 1.78× faster |
| nvarray | 1,024 elements | 355.8 | 199.3 | 1.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,900.1 | 2,170.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.5 | 1,000.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,700.0 | 12,600.0 | 1.80× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 71,701.0 | 39,750.5 | 1.80× faster |
| empty like | 3 elements | 374.0 | 207.0 | 1.81× faster |
| 3D vector addition | pre-existing rows | 401.1 | 221.8 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,150.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,600.0 | 11,900.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| true divide | 3 elements | 395.0 | 216.8 | 1.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,800.0 | 12,500.0 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| bitwise and | 1,024 elements | 780.8 | 427.3 | 1.83× faster |
| bincount | 3 elements | 415.0 | 227.0 | 1.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,335.1 | 730.0 | 1.83× faster |
| where(condition): 2d | 512 × 2 | 5,020.1 | 2,740.0 | 1.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 76,361.0 | 41,670.6 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 900.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 360.0 | 1.83× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,900.1 | 4,300.0 | 1.84× faster |
| bitwise or | 1,024 elements | 770.6 | 418.9 | 1.84× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,760.1 | 1,500.0 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 766.0 | 415.8 | 1.84× faster |
| logical xor | 3 elements | 411.5 | 223.0 | 1.85× faster |
| Output reuse: subtract | 8 × 3, float64 | 665.0 | 360.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,200.0 | 12,000.0 | 1.85× faster |
| divide | 3 elements | 394.6 | 213.2 | 1.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,200.0 | 16,850.5 | 1.85× faster |
| Arguments: transpose axes | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.5 | 700.0 | 1.86× faster |
| invert | 1,024 elements | 611.6 | 329.1 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 5,000.0 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 414.8 | 222.6 | 1.86× faster |
| logical or | 3 elements | 416.9 | 223.6 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.2 | 220.2 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,010.1 | 1,610.0 | 1.87× faster |
| linalg.norm | 1,024 elements | 1,678.2 | 896.4 | 1.87× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| fromiter | 3 elements | 690.5 | 368.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,150.0 | 11,800.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,019.1 | 1,074.4 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,400.0 | 5,000.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,000.0 | 11,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 3,400.0 | 1.88× faster |
| fabs | 3 elements | 404.0 | 214.5 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 980.0 | 520.0 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 761.3 | 403.8 | 1.89× faster |
| Output reuse: concatenate | 8 × 3, float64 | 840.0 | 445.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,350.0 | 2,300.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 2,135.7 | 1,127.0 | 1.90× faster |
| normalize | 1,024 elements | 3,262.1 | 1,719.9 | 1.90× faster |
| atleast 2d | 1,024 elements | 642.5 | 338.5 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 411.2 | 216.4 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,200.5 | 12,200.0 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 414.2 | 217.7 | 1.90× faster |
| integer operator.power | 1,024 elements, int64 | 2,134.4 | 1,121.4 | 1.90× faster |
| atleast 2d | 3 elements | 604.5 | 317.5 | 1.90× faster |
| isscalar | 1,024 elements | 814.0 | 426.5 | 1.91× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,395.2 | 9,110.1 | 1.91× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: add | 8 × 3, float64 | 670.1 | 350.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| sqrt out | 8 elements | 480.0 | 250.0 | 1.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 400.0 | 1.93× faster |
| integer operator.add | 1,024 elements, int64 | 733.7 | 380.7 | 1.93× faster |
| arange | 1,024 elements | 779.9 | 404.6 | 1.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 830.1 | 430.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,200.5 | 11,500.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 425.0 | 220.0 | 1.93× faster |
| cos | 3 elements | 394.5 | 203.8 | 1.94× faster |
| negative | 1,024 elements | 634.8 | 327.7 | 1.94× faster |
| matmul | 1,024 elements | 929.1 | 479.6 | 1.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 424.3 | 218.7 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,601.0 | 16,800.0 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,301.2 | 670.3 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.5 | 2,700.0 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 370.0 | 1.95× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,400.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,415.2 | 6,830.1 | 1.96× faster |
| expm1 | 3 elements | 482.5 | 245.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 3,000.0 | 1.97× faster |
| bitwise xor | 1,024 elements | 793.0 | 403.1 | 1.97× faster |
| integer negative | 1,024 elements, int64 | 641.2 | 324.7 | 1.97× faster |
| frombuffer | 3 elements | 346.0 | 175.0 | 1.98× faster |
| arctan2 | 3 elements | 437.9 | 221.1 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.5 | 10,300.0 | 1.98× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,042.2 | 4,053.7 | 1.98× faster |
| Arguments: take clip | 8 × 3, float64 | 1,350.0 | 680.1 | 1.99× faster |
| integer divide | 1,024 elements, int64 | 2,463.9 | 1,240.7 | 1.99× faster |
| bitwise not | 1,024 elements | 621.6 | 312.9 | 1.99× faster |
| Array method: astype | 3 elements | 395.3 | 198.9 | 1.99× faster |
| log2 | 3 elements | 482.5 | 242.5 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.5 | 10,200.0 | 1.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,400.4 | 15,775.2 | 1.99× faster |
| fmax | 3 elements | 497.5 | 249.0 | 2.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,220.1 | 1,110.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 9,300.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 9,600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 660.0 | 330.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| ndim | 3 elements | 318.0 | 159.0 | 2.00× faster |
| ndim | 1,024 elements | 319.0 | 159.5 | 2.00× faster |
| fmin | 3 elements | 502.0 | 250.0 | 2.01× faster |
| log10 | 3 elements | 442.5 | 220.0 | 2.01× faster |
| exp | 3 elements | 479.5 | 238.0 | 2.01× faster |
| log | 3 elements | 477.5 | 237.0 | 2.01× faster |
| integer operator.invert | 1,024 elements, int64 | 686.6 | 340.5 | 2.02× faster |
| dot | 1,024 elements | 745.1 | 369.0 | 2.02× faster |
| diagonal | 32 × 32 | 849.0 | 420.0 | 2.02× faster |
| maximum | 3 elements | 422.5 | 209.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,850.5 | 9,800.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,900.5 | 11,300.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,100.5 | 9,900.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,500.0 | 9,600.0 | 2.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,995.4 | 15,710.2 | 2.04× faster |
| arccos | 3 elements | 370.3 | 181.8 | 2.04× faster |
| log1p | 3 elements | 497.0 | 244.0 | 2.04× faster |
| integer operator.negative | 1,024 elements, int64 | 638.0 | 312.8 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| operator.divmod | 3 elements | 1,039.7 | 508.1 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,950.5 | 9,250.5 | 2.05× faster |
| rint | 3 elements | 447.0 | 218.0 | 2.05× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,160.0 | 1,540.0 | 2.05× faster |
| sinh | 3 elements | 529.5 | 258.0 | 2.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,540.4 | 15,840.3 | 2.05× faster |
| integer pow | 3 elements, int64 | 404.9 | 197.1 | 2.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 740.0 | 360.0 | 2.06× faster |
| isscalar | 3 elements | 849.5 | 413.0 | 2.06× faster |
| integer true divide | 1,024 elements, int64 | 2,552.9 | 1,240.9 | 2.06× faster |
| integer power | 3 elements, int64 | 392.1 | 190.5 | 2.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| tan | 3 elements | 392.5 | 190.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,550.0 | 2,200.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,600.5 | 11,400.0 | 2.07× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,495.5 | 1,205.2 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| sin | 3 elements | 386.6 | 186.5 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 396.0 | 191.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.5 | 2,650.5 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,400.0 | 5,000.0 | 2.08× faster |
| size | 1,024 elements | 361.5 | 173.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| size | 3 elements | 361.5 | 173.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,450.0 | 5,000.0 | 2.09× faster |
| operator.xor | 1,024 elements | 801.8 | 383.6 | 2.09× faster |
| bitwise invert | 1,024 elements | 619.9 | 296.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,380.2 | 6,390.1 | 2.09× faster |
| arange | 3 elements | 456.4 | 217.9 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 500.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| integer multiply | 3 elements, int64 | 393.0 | 187.1 | 2.10× faster |
| arcsin | 3 elements | 503.5 | 239.5 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 404.6 | 192.4 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,400.0 | 11,600.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| bitwise or | 3 elements | 407.2 | 193.4 | 2.11× faster |
| squared distance | 1,024 elements | 1,665.6 | 790.3 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 2,200.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,650.5 | 2,200.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,950.0 | 4,700.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,101.0 | 11,850.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,500.0 | 2.12× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| fmin.different | 3 elements | 400.5 | 188.5 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| signbit | 3 elements | 422.0 | 198.5 | 2.13× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,640.0 | 1,240.0 | 2.13× faster |
| hypot | 3 elements | 418.7 | 196.1 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| integer add | 3 elements, int64 | 392.4 | 183.4 | 2.14× faster |
| integer remainder | 3 elements, int64 | 412.3 | 192.7 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,400.5 | 11,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.5 | 700.0 | 2.14× faster |
| ceil | 3 elements | 398.3 | 185.7 | 2.14× faster |
| absolute | 1,024 elements | 678.4 | 316.0 | 2.15× faster |
| bitwise invert | 3 elements | 361.5 | 168.3 | 2.15× faster |
| floor | 3 elements | 397.6 | 185.1 | 2.15× faster |
| integer equal | 3 elements, int64 | 401.1 | 186.7 | 2.15× faster |
| column stack | 1,024 elements | 2,920.5 | 1,357.5 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 413.3 | 192.1 | 2.15× faster |
| Array method: all | 1,024 elements | 1,594.1 | 740.9 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,450.5 | 1,600.5 | 2.16× faster |
| right shift | 3 elements | 401.5 | 186.2 | 2.16× faster |
| integer greater | 3 elements, int64 | 401.1 | 186.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| integer maximum | 3 elements, int64 | 408.8 | 189.4 | 2.16× faster |
| integer less | 3 elements, int64 | 400.3 | 185.0 | 2.16× faster |
| Output reuse: take | 8 × 3, float64 | 1,970.0 | 910.1 | 2.16× faster |
| repeat | 1,024 elements | 2,777.5 | 1,283.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 9,000.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 360.8 | 166.5 | 2.17× faster |
| equal | 3 elements | 416.1 | 192.0 | 2.17× faster |
| minimum | 3 elements | 433.8 | 200.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 411.8 | 189.8 | 2.17× faster |
| invert | 3 elements | 362.7 | 167.0 | 2.17× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 606.0 | 279.0 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 404.0 | 185.8 | 2.17× faster |
| abs | 1,024 elements | 682.3 | 313.4 | 2.18× faster |
| logical and | 3 elements | 418.8 | 192.3 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| arcsinh | 3 elements | 518.5 | 238.0 | 2.18× faster |
| not equal | 3 elements | 420.2 | 192.6 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 2,200.0 | 2.18× faster |
| Array method: copy | 1,024 elements | 508.1 | 232.7 | 2.18× faster |
| left shift | 3 elements | 411.3 | 188.1 | 2.19× faster |
| bitwise not | 3 elements | 364.3 | 166.6 | 2.19× faster |
| interp.periodic | 1,024 elements | 37,280.0 | 17,046.7 | 2.19× faster |
| Array method: flatten | 1,024 elements | 519.8 | 237.3 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,550.0 | 2.19× faster |
| bitwise and | 3 elements | 412.4 | 187.9 | 2.19× faster |
| 3D vector component-wise division | pre-existing rows | 428.5 | 195.1 | 2.20× faster |
| integer subtract | 3 elements, int64 | 398.7 | 181.5 | 2.20× faster |
| integer less equal | 3 elements, int64 | 403.7 | 183.6 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 77,276.0 | 35,070.4 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 7,238.5 | 3,284.8 | 2.20× faster |
| Output reuse: vecdot | 8 × 3, float64 | 970.0 | 440.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 640.0 | 290.0 | 2.21× faster |
| less | 3 elements | 419.1 | 189.8 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,300.5 | 2,400.0 | 2.21× faster |
| greater | 3 elements | 427.4 | 193.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.5 | 8,600.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,450.0 | 8,800.0 | 2.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.5 | 700.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,750.5 | 11,601.0 | 2.22× faster |
| isinf | 3 elements | 447.5 | 201.5 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| positive | 3 elements | 377.8 | 170.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,450.0 | 11,900.0 | 2.22× faster |
| integer divmod | 3 elements, int64 | 987.4 | 443.6 | 2.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,200.0 | 2.23× faster |
| logical not | 3 elements | 377.2 | 168.6 | 2.24× faster |
| sign | 3 elements | 387.8 | 173.3 | 2.24× faster |
| bitwise xor | 3 elements | 424.2 | 189.1 | 2.24× faster |
| squared length | 1,024 elements | 830.6 | 369.3 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| diagonal | 1 × 3 | 966.5 | 429.5 | 2.25× faster |
| integer abs | 3 elements, int64 | 367.8 | 162.7 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.5 | 8,400.5 | 2.26× faster |
| isnan | 3 elements | 423.5 | 187.0 | 2.26× faster |
| isfinite | 3 elements | 439.5 | 194.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,060.1 | 1,350.0 | 2.27× faster |
| integer absolute | 3 elements, int64 | 353.6 | 155.6 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.5 | 3,300.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,850.5 | 9,600.0 | 2.28× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 360.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,651.0 | 11,700.0 | 2.28× faster |
| integer not equal | 3 elements, int64 | 423.6 | 185.9 | 2.28× faster |
| integer negative | 3 elements, int64 | 382.5 | 167.8 | 2.28× faster |
| amax | 1,024 elements | 1,917.9 | 839.9 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.5 | 700.0 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,500.1 | 2,405.1 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 870.0 | 380.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: clip bounds | 512 × 3, float64 | 4,985.1 | 2,170.1 | 2.30× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,540.1 | 670.0 | 2.30× faster |
| nonzero | 1,024 elements | 3,066.5 | 1,332.0 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,300.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,300.0 | 2.30× faster |
| amin | 1,024 elements | 1,936.6 | 839.7 | 2.31× faster |
| sqrt | 3 elements | 365.7 | 158.4 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,350.0 | 10,101.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| less equal | 3 elements | 444.8 | 191.6 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,100.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 415.1 | 178.5 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 900.0 | 2.33× faster |
| array split | 1,024 elements | 8,946.1 | 3,820.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,050.0 | 11,101.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,500.0 | 10,000.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 705.0 | 300.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| operator.matmul | 1,024 elements | 864.5 | 367.0 | 2.36× faster |
| empty like | 1,024 elements | 459.5 | 195.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 451.6 | 191.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,750.0 | 2,000.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.0 | 1,600.0 | 2.38× faster |
| greater equal | 3 elements | 449.3 | 189.1 | 2.38× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,075.0 | 2,550.1 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,765.1 | 1,160.1 | 2.38× faster |
| clip | 1,024 elements | 3,411.6 | 1,427.9 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 465.6 | 194.5 | 2.39× faster |
| absolute | 3 elements | 374.8 | 156.3 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,750.0 | 2.40× faster |
| abs | 3 elements | 375.8 | 156.5 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,400.0 | 3,900.0 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,450.0 | 2.41× faster |
| result type | 1,024 elements | 268.7 | 111.2 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,450.0 | 600.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 366.5 | 151.5 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 380.7 | 157.3 | 2.42× faster |
| in-place mod | 1,024 elements | 8,000.0 | 3,300.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 2,200.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 3,200.0 | 2.44× faster |
| copysign | 1,024 elements | 1,282.0 | 524.5 | 2.44× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 999.8 | 409.0 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 380.3 | 155.5 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 455.7 | 185.9 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,600.0 | 3,100.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,600.0 | 2.46× faster |
| operator.divmod | 1,024 elements | 8,980.1 | 3,647.4 | 2.46× faster |
| result type | 3 elements | 272.5 | 110.5 | 2.47× faster |
| integer operator.bitwise or | 3 elements, int64 | 445.9 | 180.8 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 443.0 | 178.1 | 2.49× faster |
| integer operator.less | 3 elements, int64 | 443.8 | 178.3 | 2.49× faster |
| operator.right shift | 3 elements | 457.6 | 183.8 | 2.49× faster |
| inner | 1,024 elements | 969.0 | 388.5 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 444.6 | 178.0 | 2.50× faster |
| integer operator.less equal | 3 elements, int64 | 443.2 | 177.3 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| negative | 3 elements | 403.9 | 161.5 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 378.3 | 150.9 | 2.51× faster |
| divmod | 3 elements | 1,012.0 | 403.6 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 446.3 | 177.9 | 2.51× faster |
| operator.floordiv | 3 elements | 480.6 | 191.5 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,350.5 | 2.52× faster |
| copy | 3 elements | 569.5 | 225.5 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| integer operator.bitwise and | 3 elements, int64 | 444.0 | 175.3 | 2.53× faster |
| operator.left shift | 3 elements | 470.1 | 185.6 | 2.53× faster |
| shape | 3 elements | 332.0 | 131.0 | 2.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,790.1 | 1,100.0 | 2.54× faster |
| shape | 1,024 elements | 332.5 | 131.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,450.0 | 2.55× faster |
| Output reuse: take | 512 × 3, float64 | 4,060.1 | 1,590.0 | 2.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,300.0 | 900.0 | 2.56× faster |
| arcsinh | 1,024 elements | 19,697.8 | 7,702.1 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,150.5 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 445.0 | 173.4 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 3,000.0 | 2.57× faster |
| operator.xor | 3 elements | 472.5 | 184.0 | 2.57× faster |
| nonzero | 3 elements | 670.5 | 261.0 | 2.57× faster |
| split | 1,024 elements | 10,023.1 | 3,901.1 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| integer operator.not equal | 3 elements, int64 | 459.2 | 178.4 | 2.57× faster |
| cumprod | 1,024 elements | 5,690.1 | 2,210.3 | 2.57× faster |
| prod | 1,024 elements | 2,789.0 | 1,081.5 | 2.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,550.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,200.5 | 5,500.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| column stack | 3 elements | 1,804.5 | 698.0 | 2.59× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,300.1 | 2,050.1 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,350.5 | 4,000.5 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 445.6 | 171.9 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,150.5 | 1,600.0 | 2.59× faster |
| flatnonzero | 1,024 elements | 3,791.6 | 1,458.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| isneginf | 1,024 elements | 2,597.0 | 997.0 | 2.60× faster |
| random.randint | 1,024 elements | 14,200.7 | 5,448.6 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.5 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,501.0 | 2,100.0 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| integer mod | 1,024 elements, int64 | 7,900.9 | 3,014.6 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 406.7 | 154.9 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,650.5 | 7,100.5 | 2.63× faster |
| copy | 1,024 elements | 788.0 | 300.0 | 2.63× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,754.6 | 2,951.8 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 447.8 | 170.2 | 2.63× faster |
| integer divmod | 1,024 elements, int64 | 9,375.6 | 3,559.5 | 2.63× faster |
| Array method: sum | 1,024 elements | 902.8 | 341.7 | 2.64× faster |
| array split | 3 elements | 7,951.6 | 3,009.5 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 870.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: round | 8 × 3, float64 | 1,350.0 | 510.0 | 2.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.0 | 260.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.5 | 600.0 | 2.67× faster |
| where | 1,024 elements | 1,898.5 | 711.4 | 2.67× faster |
| integer remainder | 1,024 elements, int64 | 7,973.5 | 2,987.4 | 2.67× faster |
| unravel index | 3 elements | 871.5 | 326.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,600.5 | 9,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,500.0 | 9,500.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,101.0 | 1,900.0 | 2.68× faster |
| Array method: prod | 3 elements | 824.5 | 306.5 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,100.0 | 7,100.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,900.0 | 8,800.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 408.8 | 150.5 | 2.72× faster |
| Array method: min | 3 elements | 641.1 | 236.0 | 2.72× faster |
| integer operator.negative | 3 elements, int64 | 426.3 | 156.9 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D vector negation | pre-existing rows | 407.6 | 149.7 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,650.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,051.0 | 8,800.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 2,150.5 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 770.0 | 280.0 | 2.75× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,550.5 | 3,100.0 | 2.76× faster |
| vstack | 1,024 elements | 2,924.0 | 1,058.5 | 2.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,925.0 | 1,420.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,800.5 | 6,800.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: max | 3 elements | 647.2 | 233.6 | 2.77× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,330.0 | 840.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,600.5 | 3,100.5 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,250.0 | 810.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,800.0 | 2,800.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,700.5 | 9,200.0 | 2.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,150.5 | 16,501.0 | 2.80× faster |
| nanmin | 1,024 elements, finite/NaN | 3,698.0 | 1,322.0 | 2.80× faster |
| Arguments: interp period | 512 elements | 19,880.2 | 7,105.1 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 464.5 | 166.0 | 2.80× faster |
| reshape | 1,024 elements | 881.5 | 315.0 | 2.80× faster |
| random.rand | 3 elements | 786.0 | 280.5 | 2.80× faster |
| Output reuse: less equal | 8 × 3, float64 | 645.0 | 230.0 | 2.80× faster |
| bool | scalar 3 | 323.5 | 115.0 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,350.0 | 2.81× faster |
| nanmax | 1,024 elements, finite/NaN | 3,722.6 | 1,322.5 | 2.81× faster |
| bool | scalar 1,024 | 324.0 | 115.0 | 2.82× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,090.0 | 740.0 | 2.82× faster |
| Output reuse: equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.5 | 2,400.0 | 2.83× faster |
| transpose | 1 × 3 | 566.5 | 199.5 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,050.0 | 6,700.0 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.5 | 1,300.0 | 2.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 235.0 | 2.85× faster |
| integer operator.absolute | 3 elements, int64 | 461.9 | 162.0 | 2.85× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,280.0 | 1,500.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: less | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: greater | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,030.0 | 1,055.0 | 2.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 800.0 | 2.88× faster |
| integer positive | 1,024 elements, int64 | 670.4 | 232.8 | 2.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,050.5 | 16,600.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| array equiv | 1,024 elements | 2,588.5 | 894.0 | 2.90× faster |
| array equal | 1,024 elements | 2,284.0 | 788.5 | 2.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| split | 3 elements | 8,988.1 | 3,077.0 | 2.92× faster |
| integer divide | 3 elements, int64 | 904.0 | 309.3 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,245.1 | 1,110.0 | 2.92× faster |
| integer true divide | 3 elements, int64 | 905.8 | 309.6 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| transpose | 16 × 64 | 586.0 | 200.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,800.5 | 8,800.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,765.1 | 940.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,300.0 | 9,200.0 | 2.97× faster |
| operator.floordiv | 1,024 elements | 7,951.3 | 2,678.8 | 2.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,520.0 | 510.0 | 2.98× faster |
| count nonzero | 3 elements | 391.5 | 131.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,900.0 | 9,300.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 770.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,470.0 | 490.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,201.0 | 1,400.0 | 3.00× faster |
| integer operator.positive | 1,024 elements, int64 | 668.0 | 222.6 | 3.00× faster |
| rad2deg | 1,024 elements | 1,805.9 | 600.2 | 3.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,710.3 | 9,535.1 | 3.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,410.0 | 800.0 | 3.01× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,350.5 | 3.04× faster |
| around.decimals | 3 elements | 3,030.0 | 997.5 | 3.04× faster |
| diag | 32 elements | 1,588.5 | 519.5 | 3.06× faster |
| round.decimals | 3 elements | 3,093.0 | 1,011.5 | 3.06× faster |
| degrees | 1,024 elements | 1,802.0 | 587.8 | 3.07× faster |
| integer floor divide | 1,024 elements, int64 | 8,015.1 | 2,606.8 | 3.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,200.0 | 390.0 | 3.08× faster |
| Array protocol: iter | 3 int64 elements | 751.5 | 244.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 1,080.0 | 350.0 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 2,410.0 | 780.0 | 3.09× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,975.1 | 1,610.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| in-place right shift | 1,024 elements | 1,550.0 | 500.0 | 3.10× faster |
| diag | 3 elements | 1,297.5 | 418.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,300.0 | 4,900.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| int64 | scalar 3 | 369.0 | 118.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: stack | 8 × 3, float64 | 2,865.1 | 910.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| interp.unordered | 3 elements | 880.0 | 278.5 | 3.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| fliplr | 3 elements | 501.0 | 158.0 | 3.17× faster |
| broadcast arrays | 3 elements | 1,385.0 | 436.5 | 3.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| integer operator.true divide | 3 elements, int64 | 925.2 | 289.9 | 3.19× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| interp | 3 elements | 937.0 | 292.5 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 1,750.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.5 | 1,300.0 | 3.23× faster |
| vstack | 3 elements | 2,345.5 | 725.5 | 3.23× faster |
| reshape | 3 elements | 1,033.5 | 319.5 | 3.23× faster |
| int64 | scalar 1,024 | 372.0 | 115.0 | 3.23× faster |
| intp | scalar 3 | 361.0 | 111.5 | 3.24× faster |
| fliplr | 1,024 elements | 505.5 | 156.0 | 3.24× faster |
| intp | scalar 1,024 | 363.5 | 112.0 | 3.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,325.1 | 1,020.0 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,320.0 | 10,792.1 | 3.27× faster |
| Array method: any | 3 elements | 1,330.0 | 406.0 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 996.0 | 303.0 | 3.29× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,350.0 | 8,000.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,885.1 | 570.0 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.5 | 1,100.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.5 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.5 | 600.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| eye | 2 × 2 | 1,301.5 | 386.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,750.5 | 2,000.0 | 3.38× faster |
| Array protocol: iter | 1,024 int64 elements | 36,271.0 | 10,742.1 | 3.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.5 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,670.1 | 490.0 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,550.0 | 3.42× faster |
| count nonzero | 1,024 elements | 879.0 | 257.0 | 3.42× faster |
| Arguments: index range | 512 × 3, float64 | 27,890.3 | 8,150.1 | 3.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,300.0 | 3.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,900.1 | 3,445.1 | 3.45× faster |
| array equiv | 3 elements | 1,947.5 | 563.5 | 3.46× faster |
| distance | 1,024 elements | 2,952.9 | 854.2 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,090.1 | 2,030.0 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.5 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,305.1 | 1,230.0 | 3.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,450.0 | 3.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,250.0 | 3.52× faster |
| eye | 32 × 32 | 1,652.5 | 465.5 | 3.55× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,400.5 | 8,000.0 | 3.55× faster |
| stack | 1,024 elements | 3,411.4 | 959.7 | 3.55× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,460.0 | 970.0 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,500.0 | 2,100.0 | 3.57× faster |
| diff | 1,024 elements | 3,197.5 | 895.0 | 3.57× faster |
| isposinf | 1,024 elements | 2,622.0 | 733.5 | 3.57× faster |
| searchsorted | 1,024 elements | 13,603.7 | 3,801.0 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,500.0 | 3.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| trace | 32 × 32 | 1,377.0 | 378.0 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,850.0 | 3,800.0 | 3.64× faster |
| Array method: sum | 3 elements | 624.2 | 171.0 | 3.65× faster |
| matmul | 3 elements | 831.4 | 227.6 | 3.65× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,450.1 | 670.0 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.5 | 3,500.0 | 3.66× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,220.1 | 2,515.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,050.5 | 1,100.0 | 3.68× faster |
| outer | 1,024 elements | 11,605.2 | 3,149.5 | 3.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.5 | 3,700.0 | 3.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,705.0 | 1,000.0 | 3.71× faster |
| flatnonzero | 3 elements | 1,328.0 | 357.5 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 928.2 | 249.2 | 3.72× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 970.0 | 260.0 | 3.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,200.0 | 3,800.0 | 3.74× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| broadcast arrays | 1,024 elements | 1,519.0 | 405.0 | 3.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,700.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,400.0 | 3.76× faster |
| Output reuse: radians | 512 × 3, float64 | 2,350.0 | 620.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.0 | 1,200.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 918.1 | 241.6 | 3.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.1 | 1,210.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 2,100.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,700.0 | 3.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,270.1 | 1,120.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 909.3 | 237.9 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,400.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,845.2 | 3,090.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.5 | 3,600.0 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 966.2 | 251.7 | 3.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 984.0 | 255.4 | 3.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,500.5 | 3,500.0 | 3.86× faster |
| Output reuse: sum | 512 × 3, float64 | 8,860.1 | 2,290.1 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 972.0 | 251.1 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.5 | 3,150.0 | 3.87× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| array equal | 3 elements | 1,531.5 | 395.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D vector addition | indexed row, tuple as left operand | 940.3 | 241.9 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.5 | 900.0 | 3.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,735.1 | 960.0 | 3.89× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,280.0 | 1,100.0 | 3.89× faster |
| positive | 1,024 elements | 893.1 | 229.1 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.5 | 1,000.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,400.0 | 3.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,700.0 | 3,500.0 | 3.91× faster |
| full | 1,024 elements | 1,107.5 | 282.5 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,300.0 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 942.8 | 240.2 | 3.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 779.8 | 198.4 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 947.2 | 240.7 | 3.94× faster |
| frombuffer.offset | 1,024 elements | 703.0 | 178.5 | 3.94× faster |
| frombuffer.offset | 3 elements | 691.5 | 175.5 | 3.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,200.0 | 3,600.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,250.5 | 3,100.0 | 3.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,890.0 | 475.0 | 3.98× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,230.1 | 560.0 | 3.98× faster |
| trace | 1 × 3 | 1,374.5 | 345.0 | 3.98× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,915.1 | 480.0 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 968.6 | 242.3 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.5 | 3,100.0 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 951.6 | 237.5 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 950.1 | 237.1 | 4.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 4,210.1 | 1,050.0 | 4.01× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,325.1 | 330.0 | 4.02× faster |
| 2D vector addition | existing row, tuple as left operand | 757.1 | 188.0 | 4.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,330.0 | 330.0 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,901.0 | 3,200.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 975.5 | 241.9 | 4.03× faster |
| broadcast shapes | 3 elements | 1,377.5 | 341.5 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 3,800.0 | 4.04× faster |
| stack | 3 elements | 2,496.6 | 615.1 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 970.6 | 238.8 | 4.06× faster |
| ravel multi index | 3 elements | 1,006.0 | 246.5 | 4.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,490.0 | 1,100.0 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.5 | 3,300.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as right operand | 970.5 | 237.2 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 791.3 | 193.2 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 3,100.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| moveaxis | 1 × 3 | 3,885.1 | 942.5 | 4.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,350.0 | 3,700.0 | 4.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,350.5 | 3,700.0 | 4.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.5 | 1,000.0 | 4.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 3,100.0 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,200.0 | 4.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,130.1 | 990.0 | 4.17× faster |
| integer operator.matmul | 3 elements, int64 | 779.8 | 186.8 | 4.17× faster |
| cumsum | 1,024 elements | 4,440.1 | 1,062.0 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector addition | indexed row, tuple as right operand | 986.6 | 235.4 | 4.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,600.5 | 4.19× faster |
| diff | 3 elements | 2,533.5 | 603.5 | 4.20× faster |
| vecdot | 3 elements | 719.0 | 171.0 | 4.20× faster |
| ix  | 1,024 elements | 3,225.3 | 765.9 | 4.21× faster |
| broadcast shapes | 1,024 elements | 1,425.5 | 338.5 | 4.21× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,520.1 | 360.0 | 4.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,565.0 | 370.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,300.0 | 4.23× faster |
| linspace: dtype=int64 | 512 samples | 9,115.2 | 2,150.0 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 759.7 | 178.9 | 4.25× faster |
| rollaxis | 1 × 3 | 970.5 | 228.5 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 759.4 | 178.5 | 4.25× faster |
| full | 3 elements | 808.5 | 189.5 | 4.27× faster |
| interp.unordered | 1,024 elements | 54,326.2 | 12,730.2 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| all | 1,024 elements | 2,776.5 | 648.8 | 4.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,550.5 | 3,400.0 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as right operand | 751.5 | 175.4 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 3,400.0 | 4.29× faster |
| rollaxis | 16 × 64 | 983.5 | 229.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 3,350.0 | 4.30× faster |
| 2D vector addition | existing row, tuple as right operand | 755.2 | 175.5 | 4.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 753.7 | 174.9 | 4.31× faster |
| where | 3 elements | 915.3 | 212.0 | 4.32× faster |
| Arguments: searchsorted right | 512 elements | 1,470.0 | 340.0 | 4.32× faster |
| 2D vector cross product | pre-existing rows | 504.6 | 116.6 | 4.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 767.8 | 176.5 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 772.3 | 177.5 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,570.0 | 360.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 792.8 | 181.4 | 4.37× faster |
| moveaxis | 16 × 64 | 4,050.1 | 925.5 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 2,900.0 | 4.38× faster |
| ix  | 3 elements | 3,220.6 | 735.1 | 4.38× faster |
| take | 3 elements | 1,304.5 | 297.5 | 4.38× faster |
| 3D vector addition | existing row, tuple as right operand | 779.9 | 177.3 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,700.0 | 4.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 10,240.2 | 2,310.1 | 4.43× faster |
| identity | 32 × 32 | 2,266.5 | 511.0 | 4.44× faster |
| 3D vector subtraction | existing row, tuple as right operand | 785.3 | 176.3 | 4.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,150.0 | 3,400.0 | 4.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 28,980.4 | 6,500.1 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.5 | 650.5 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 789.1 | 176.6 | 4.47× faster |
| full like | 1,024 elements | 1,396.5 | 311.5 | 4.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.5 | 600.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 807.8 | 179.3 | 4.51× faster |
| Array method: any | 1,024 elements | 1,751.5 | 387.5 | 4.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,150.0 | 4.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 2,800.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 807.9 | 176.7 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 650.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| hstack | 1,024 elements | 2,558.0 | 553.9 | 4.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,070.1 | 880.0 | 4.63× faster |
| identity | 2 × 2 | 1,915.0 | 413.5 | 4.63× faster |
| ones | 1,024 elements | 1,372.6 | 295.9 | 4.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,920.1 | 1,920.0 | 4.65× faster |
| Output reuse: std | 512 × 3, float64 | 29,520.4 | 6,345.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| deg2rad | 1,024 elements | 1,810.1 | 387.3 | 4.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,510.1 | 750.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 29,335.4 | 6,265.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,280.1 | 700.0 | 4.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,520.1 | 750.0 | 4.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,255.1 | 900.0 | 4.73× faster |
| unique: return counts | 512 elements | 14,920.2 | 3,150.0 | 4.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 33,910.5 | 7,155.1 | 4.74× faster |
| repeat | 3 elements | 1,048.0 | 221.0 | 4.74× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,640.1 | 1,610.0 | 4.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.5 | 600.0 | 4.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,810.1 | 2,275.0 | 4.75× faster |
| unique: return index | 512 elements | 14,805.2 | 3,110.0 | 4.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,675.1 | 770.1 | 4.77× faster |
| radians | 1,024 elements | 1,839.2 | 385.0 | 4.78× faster |
| inner | 3 elements | 794.0 | 166.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.5 | 700.0 | 4.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,100.0 | 5,450.0 | 4.79× faster |
| zeros like: dtype=bool | 8 elements | 1,150.1 | 240.0 | 4.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,360.0 | 490.1 | 4.82× faster |
| array | 1,024 elements | 28,978.9 | 6,001.9 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,080.1 | 430.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 650.0 | 4.85× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,445.1 | 710.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| full like | 3 elements | 984.0 | 202.5 | 4.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.5 | 1,100.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.5 | 600.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 650.5 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| cross | 1,024 × 3 | 30,480.4 | 6,156.7 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,490.0 | 500.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: searchsorted right | 8 elements | 1,400.1 | 280.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.5 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,790.2 | 2,755.1 | 5.01× faster |
| Arguments: std ddof | 512 × 3, float64 | 34,500.5 | 6,845.1 | 5.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,125.0 | 620.0 | 5.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.5 | 1,200.0 | 5.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 950.0 | 5.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,225.1 | 835.0 | 5.06× faster |
| expand dims | 3 elements | 2,364.0 | 466.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,660.1 | 720.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| Arguments: index range | 8 × 3, float64 | 3,625.1 | 710.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,150.0 | 1,400.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,350.0 | 5.11× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,800.1 | 1,525.0 | 5.11× faster |
| Output reuse: mean | 512 × 3, float64 | 12,400.2 | 2,410.0 | 5.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,150.5 | 1,000.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Array method: all | 3 elements | 1,200.1 | 232.7 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,680.0 | 710.0 | 5.18× faster |
| Arguments: var ddof | 512 × 3, float64 | 33,345.4 | 6,425.1 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,750.0 | 1,300.0 | 5.19× faster |
| broadcast to | 3 elements | 2,764.5 | 530.5 | 5.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,650.0 | 700.0 | 5.21× faster |
| expand dims | 1,024 elements | 2,414.0 | 462.5 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.5 | 600.0 | 5.25× faster |
| Arguments: std correction | 512 × 3, float64 | 30,910.4 | 5,885.1 | 5.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,630.1 | 310.0 | 5.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,630.1 | 500.0 | 5.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| zeros like: dtype=float | 8 elements | 1,160.0 | 220.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.5 | 700.0 | 5.29× faster |
| operator.matmul | 3 elements | 760.5 | 143.5 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| dot | 3 elements | 632.2 | 119.1 | 5.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,250.0 | 800.0 | 5.31× faster |
| zeros like: dtype=int | 8 elements | 1,170.0 | 220.0 | 5.32× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,360.1 | 1,760.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: var correction | 512 × 3, float64 | 30,320.4 | 5,660.1 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| indices | 32 × 32 | 3,926.1 | 732.0 | 5.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 240.0 | 5.38× faster |
| broadcast to | 1,024 elements | 2,787.5 | 518.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,400.5 | 4,900.0 | 5.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,750.0 | 690.1 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,670.1 | 1,580.0 | 5.49× faster |
| meshgrid | two 32-element vectors | 16,871.2 | 3,073.5 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.5 | 600.0 | 5.50× faster |
| outer | 3 elements | 1,970.5 | 358.0 | 5.50× faster |
| ones like | 1,024 elements | 1,829.0 | 331.5 | 5.52× faster |
| linalg.det | 32 × 32 | 10,578.6 | 1,909.0 | 5.54× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,101.0 | 4,150.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,715.1 | 840.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.5 | 1,100.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| 2D vector dot product | pre-existing rows | 642.1 | 112.9 | 5.69× faster |
| 3D vector dot product | pre-existing rows | 651.2 | 114.0 | 5.71× faster |
| determinant | 32 × 32 | 10,734.1 | 1,869.1 | 5.74× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,150.0 | 200.0 | 5.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 9,200.1 | 1,590.1 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,860.0 | 665.0 | 5.80× faster |
| Arguments: unique equal nan | 512 elements | 15,530.2 | 2,660.0 | 5.84× faster |
| sum | 1,024 elements | 2,059.5 | 351.7 | 5.86× faster |
| zeros like: dtype=int | 512 elements | 1,470.0 | 250.0 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 950.0 | 5.89× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,950.0 | 670.0 | 5.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,740.0 | 295.0 | 5.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.5 | 1,000.0 | 5.90× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,901.0 | 3,700.0 | 5.92× faster |
| linspace: dtype=float64 | 512 samples | 7,475.1 | 1,260.0 | 5.93× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,300.0 | 1,230.0 | 5.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,831.0 | 12,735.1 | 5.95× faster |
| Array method: mean | 1,024 elements | 3,369.0 | 564.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 500.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.5 | 200.0 | 6.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,051.0 | 12,665.2 | 6.00× faster |
| 2D vector squared length | pre-existing rows | 669.0 | 111.3 | 6.01× faster |
| 3D vector squared length | pre-existing rows | 673.6 | 111.2 | 6.06× faster |
| fabs | 1,024 elements | 2,156.5 | 355.5 | 6.07× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,110.2 | 2,325.0 | 6.07× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,590.5 | 6,020.1 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,770.0 | 290.1 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| squared length | 3 elements | 707.2 | 115.7 | 6.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 33,620.5 | 5,500.0 | 6.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,725.5 | 5,645.1 | 6.15× faster |
| ravel multi index | 1,024 elements | 4,888.1 | 789.5 | 6.19× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 240.0 | 6.21× faster |
| ptp | 3 elements | 2,180.5 | 344.0 | 6.34× faster |
| Array protocol: contains | 1,024 int64 elements | 2,255.4 | 354.5 | 6.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,700.9 | 10,610.1 | 6.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.5 | 700.0 | 6.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| around | 3 elements | 1,324.5 | 204.0 | 6.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,850.1 | 900.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,515.1 | 1,290.0 | 6.60× faster |
| std | 1,024 elements | 13,329.7 | 2,019.0 | 6.60× faster |
| random.uniform | 3 elements | 2,142.5 | 324.5 | 6.60× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,720.0 | 260.0 | 6.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,940.0 | 745.1 | 6.63× faster |
| ones like | 3 elements | 1,367.0 | 206.0 | 6.64× faster |
| Array method: mean | 3 elements | 2,734.0 | 409.5 | 6.68× faster |
| linspace: dtype=bool | 512 samples | 8,210.1 | 1,225.1 | 6.70× faster |
| Output reuse: amax | 512 × 3, float64 | 18,335.2 | 2,725.0 | 6.73× faster |
| ones | 3 elements | 998.8 | 148.0 | 6.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,500.0 | 1,700.0 | 6.76× faster |
| Output reuse: prod | 512 × 3, float64 | 8,755.1 | 1,280.0 | 6.84× faster |
| meshgrid | two 3-element vectors | 15,530.7 | 2,265.5 | 6.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,900.1 | 860.0 | 6.86× faster |
| Output reuse: prod | 8 × 3, float64 | 2,080.1 | 300.0 | 6.93× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,751.0 | 10,125.2 | 6.99× faster |
| hstack | 3 elements | 1,723.0 | 242.3 | 7.11× faster |
| argmax | 3 elements | 1,390.5 | 195.5 | 7.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.5 | 400.0 | 7.13× faster |
| Output reuse: amin | 512 × 3, float64 | 18,610.3 | 2,610.0 | 7.13× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,430.3 | 2,725.0 | 7.13× faster |
| argmin | 3 elements | 1,462.5 | 205.0 | 7.13× faster |
| nansum | 1,024 elements, finite/NaN | 8,063.6 | 1,129.0 | 7.14× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,635.1 | 1,200.0 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 500.0 | 7.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,555.2 | 2,690.0 | 7.27× faster |
| isneginf | 3 elements | 1,460.5 | 200.0 | 7.30× faster |
| Output reuse: amin | 8 × 3, float64 | 2,410.0 | 330.0 | 7.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,635.1 | 770.0 | 7.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,620.1 | 1,040.0 | 7.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,420.0 | 330.0 | 7.33× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,290.0 | 720.0 | 7.35× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,380.1 | 460.0 | 7.35× faster |
| argsort | 3 elements, non-monotonic | 1,618.0 | 220.0 | 7.35× faster |
| Output reuse: sum | 8 × 3, float64 | 2,280.0 | 310.0 | 7.35× faster |
| argwhere | 1,024 elements | 6,590.3 | 894.4 | 7.37× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,990.1 | 270.0 | 7.37× faster |
| Arguments: interp period | 8 elements | 12,250.1 | 1,660.0 | 7.38× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,700.0 | 230.0 | 7.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,700.0 | 2,100.0 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,300.0 | 700.0 | 7.57× faster |
| Output reuse: amax | 8 × 3, float64 | 2,430.0 | 320.0 | 7.59× faster |
| searchsorted | 3 elements | 1,192.5 | 157.0 | 7.60× faster |
| zeros like | 3 elements | 1,155.8 | 151.9 | 7.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 30,755.4 | 4,040.0 | 7.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.5 | 400.0 | 7.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,380.1 | 700.0 | 7.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,400.0 | 700.0 | 7.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| zeros like | 1,024 elements | 1,611.1 | 207.7 | 7.76× faster |
| indices | 2 × 2 | 2,693.5 | 340.5 | 7.91× faster |
| Array protocol: repr | 1,024 int64 elements | 44,865.8 | 5,661.3 | 7.92× faster |
| linspace: endpoint=False | 512 samples | 6,190.1 | 780.0 | 7.94× faster |
| interp.periodic | 3 elements | 11,040.6 | 1,386.5 | 7.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| round | 3 elements | 1,350.7 | 168.4 | 8.02× faster |
| diagflat | 32 elements | 4,870.6 | 601.5 | 8.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,450.5 | 1,900.0 | 8.13× faster |
| linspace: dtype=int64 | 8 samples | 7,425.1 | 910.1 | 8.16× faster |
| Output reuse: all | 8 × 3, float64 | 2,370.0 | 290.0 | 8.17× faster |
| linspace | 1,024 elements | 6,871.1 | 837.5 | 8.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,915.1 | 230.0 | 8.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 68,225.9 | 8,070.1 | 8.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| linspace: retstep=True | 512 samples | 7,010.1 | 820.0 | 8.55× faster |
| Output reuse: any | 8 × 3, float64 | 2,400.1 | 280.0 | 8.57× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 69,080.9 | 8,030.1 | 8.60× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 68,485.9 | 7,960.1 | 8.60× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,810.1 | 790.0 | 8.62× faster |
| prod | 3 elements | 1,679.5 | 194.5 | 8.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,505.9 | 7,790.1 | 8.67× faster |
| cumsum | 3 elements | 1,842.5 | 212.0 | 8.69× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,920.1 | 680.0 | 8.71× faster |
| isclose | 1,024 elements | 20,711.3 | 2,371.5 | 8.73× faster |
| diagflat | 3 elements | 4,393.1 | 503.0 | 8.73× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 66,830.8 | 7,645.1 | 8.74× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,375.8 | 6,770.1 | 8.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 63,660.8 | 7,225.0 | 8.81× faster |
| any | 3 elements | 2,325.0 | 263.5 | 8.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 64,390.9 | 7,190.1 | 8.96× faster |
| 3D vector squared distance | pre-existing rows | 1,093.7 | 121.6 | 8.99× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,960.8 | 6,625.0 | 9.05× faster |
| 2D vector squared distance | pre-existing rows | 1,086.1 | 119.5 | 9.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,500.0 | 1,700.0 | 9.12× faster |
| squared distance | 3 elements | 1,169.2 | 127.4 | 9.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,100.4 | 3,705.1 | 9.20× faster |
| isposinf | 3 elements | 1,784.0 | 193.0 | 9.24× faster |
| unique: return index | 8 elements | 5,675.1 | 610.0 | 9.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,700.9 | 7,165.1 | 9.31× faster |
| amax | 3 elements | 1,646.3 | 176.7 | 9.32× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 63,430.8 | 6,805.1 | 9.32× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,355.0 | 250.0 | 9.42× faster |
| amin | 3 elements | 1,672.9 | 177.2 | 9.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,030.8 | 6,880.1 | 9.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,180.2 | 965.1 | 9.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 64,660.9 | 6,770.1 | 9.55× faster |
| mean | 1,024 elements | 3,724.6 | 385.5 | 9.66× faster |
| Arguments: unique options | 512 elements | 39,630.5 | 4,070.1 | 9.74× faster |
| Arguments: index tuple | 8 × 3, float64 | 4,480.1 | 460.0 | 9.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 1,600.0 | 9.88× faster |
| sum | 3 elements | 1,753.3 | 177.5 | 9.88× faster |
| tile | 1,024 elements | 4,587.6 | 464.0 | 9.89× faster |
| Output reuse: all | 512 × 3, float64 | 8,405.1 | 850.0 | 9.89× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,680.0 | 270.1 | 9.92× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,435.0 | 245.0 | 9.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,425.1 | 1,250.0 | 9.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 4,785.1 | 480.0 | 9.97× faster |
| clip | 3 elements | 2,582.2 | 258.7 | 9.98× faster |
| linalg.det | 3 × 3 | 3,082.2 | 307.6 | 10.02× faster |
| determinant | 3 × 3 | 3,132.7 | 307.7 | 10.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 77,906.1 | 7,605.1 | 10.24× faster |
| cumprod | 3 elements | 1,908.3 | 185.9 | 10.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 79,436.0 | 7,730.1 | 10.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,080.9 | 6,505.1 | 10.31× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,950.0 | 2,600.0 | 10.37× faster |
| Output reuse: any | 512 × 3, float64 | 8,000.1 | 770.0 | 10.39× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,450.1 | 330.0 | 10.45× faster |
| linspace: dtype=float64 | 8 samples | 6,590.1 | 630.0 | 10.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,740.1 | 260.0 | 10.54× faster |
| linspace: dtype=bool | 8 samples | 7,020.1 | 660.0 | 10.64× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,550.1 | 330.0 | 10.76× faster |
| linspace: endpoint=False | 8 samples | 5,395.1 | 500.0 | 10.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,400.0 | 1,400.0 | 11.00× faster |
| allclose | 1,024 elements | 23,546.3 | 2,130.0 | 11.05× faster |
| linspace: retstep=True | 8 samples | 6,000.1 | 540.0 | 11.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,100.5 | 2,600.0 | 11.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.5 | 1,400.0 | 11.29× faster |
| linalg.norm | 3 elements | 1,515.2 | 133.1 | 11.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,120.0 | 270.0 | 11.56× faster |
| 3D vector distance | pre-existing rows | 2,052.0 | 174.8 | 11.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,150.5 | 1,200.0 | 11.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,600.1 | 390.0 | 11.80× faster |
| distance | 3 elements | 2,188.0 | 183.6 | 11.92× faster |
| 2D vector distance | pre-existing rows | 2,032.0 | 170.5 | 11.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,745.3 | 2,240.0 | 11.94× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,700.0 | 390.0 | 12.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,305.1 | 190.0 | 12.13× faster |
| any | 1,024 elements | 2,856.0 | 234.5 | 12.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,615.3 | 2,180.0 | 12.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,880.4 | 2,250.0 | 12.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 1,100.0 | 12.45× faster |
| 2D vector length (norm) | pre-existing rows | 1,585.8 | 126.6 | 12.53× faster |
| 3D vector length (norm) | pre-existing rows | 1,620.1 | 129.2 | 12.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.5 | 1,100.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,650.5 | 1,150.0 | 12.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,200.0 | 12.75× faster |
| all | 3 elements | 2,279.6 | 172.4 | 13.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 1,100.0 | 13.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 6,435.1 | 480.0 | 13.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 1,100.0 | 13.73× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,525.0 | 320.0 | 14.14× faster |
| nansum | 3 elements, finite/NaN | 4,635.6 | 324.0 | 14.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 23,640.3 | 1,650.1 | 14.33× faster |
| mean | 3 elements | 3,257.5 | 227.0 | 14.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 400.0 | 14.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,300.0 | 900.0 | 14.78× faster |
| unravel index | 1,024 elements | 14,769.2 | 987.0 | 14.96× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,320.1 | 220.0 | 15.09× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,780.0 | 250.0 | 15.12× faster |
| Output reuse: mean | 8 × 3, float64 | 4,840.0 | 320.0 | 15.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 850.0 | 15.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,000.0 | 900.0 | 15.56× faster |
| normalize | 3 elements | 2,409.9 | 154.8 | 15.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 900.0 | 15.67× faster |
| 3D vector normalization | pre-existing rows | 2,351.5 | 148.3 | 15.86× faster |
| argwhere | 3 elements | 3,015.9 | 189.5 | 15.92× faster |
| roll | 1,024 elements | 9,653.1 | 593.0 | 16.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,200.5 | 800.0 | 16.50× faster |
| linspace | 3 elements | 5,369.1 | 322.0 | 16.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,550.0 | 800.0 | 16.94× faster |
| tile | 3 elements | 3,784.5 | 219.5 | 17.24× faster |
| Output reuse: var | 8 × 3, float64 | 11,250.2 | 650.0 | 17.31× faster |
| nanmax | 3 elements, finite/NaN | 3,208.5 | 183.0 | 17.53× faster |
| 2D vector normalization | pre-existing rows | 2,574.6 | 146.2 | 17.61× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 383,985.0 | 21,685.3 | 17.71× faster |
| Array protocol: contains | 3 int64 elements | 1,806.7 | 100.4 | 18.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,800.1 | 320.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.5 | 800.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 800.0 | 18.25× faster |
| nanmin | 3 elements, finite/NaN | 3,268.0 | 174.0 | 18.78× faster |
| Output reuse: std | 8 × 3, float64 | 11,785.1 | 620.0 | 19.01× faster |
| random.randint | 3 elements | 6,463.6 | 332.0 | 19.47× faster |
| roll | 3 elements | 8,805.6 | 439.0 | 20.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,275.1 | 550.0 | 20.50× faster |
| unique: axis=0, return counts | 512 × 2 | 239,743.2 | 11,495.2 | 20.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 600.0 | 21.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,850.0 | 600.0 | 21.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.5 | 550.0 | 21.82× faster |
| unique: axis=0, return index | 512 × 2 | 264,128.4 | 12,070.2 | 21.88× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,625.2 | 530.0 | 21.93× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 288,438.8 | 12,745.2 | 22.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 22,130.3 | 960.0 | 23.05× faster |
| unique: return counts | 8 elements | 11,525.2 | 490.0 | 23.52× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,600.0 | 600.0 | 24.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,690.2 | 520.1 | 24.40× faster |
| Arguments: var correction | 8 × 3, float64 | 13,460.2 | 550.1 | 24.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,675.3 | 830.0 | 26.11× faster |
| Arguments: std correction | 8 × 3, float64 | 14,205.2 | 530.0 | 26.80× faster |
| unique | 3 elements | 9,000.0 | 334.6 | 26.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,200.0 | 600.0 | 27.00× faster |
| Arguments: unique equal nan | 8 elements | 14,590.2 | 540.0 | 27.02× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,800.5 | 600.0 | 28.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,450.0 | 500.0 | 28.90× faster |
| Arguments: unique options | 8 elements | 25,210.3 | 840.1 | 30.01× faster |
| isclose | 3 elements | 16,732.2 | 547.5 | 30.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 18,465.2 | 530.0 | 34.84× faster |
| std | 3 elements | 11,532.2 | 316.0 | 36.49× faster |
| allclose | 3 elements | 19,181.3 | 341.0 | 56.25× faster |
| unique: axis=0, return index | 8 × 2 | 44,930.6 | 720.0 | 62.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,185.8 | 900.0 | 70.21× faster |
| unique: axis=0, return counts | 8 × 2 | 58,680.8 | 820.0 | 71.56× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 75,325.9 | 1,015.0 | 74.21× faster |
| 3D vector cross product | pre-existing rows | 21,164.3 | 153.4 | 137.97× faster |
| cross | 3 elements | 22,228.3 | 160.5 | 138.49× faster |
| Array protocol: repr | 3 int64 elements | 32,004.4 | 166.8 | 191.87× faster |
| coplanar | 4 points | 28,866.4 | 77.5 | 372.47× faster |
| coplanar | 1,024 points | 1,346,632.6 | 1,595.0 | 844.28× faster |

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
