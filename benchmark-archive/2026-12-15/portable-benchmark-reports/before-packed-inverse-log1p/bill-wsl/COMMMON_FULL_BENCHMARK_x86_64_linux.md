# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1897/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.74× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 890.0 | 2,820.0 | 3.17× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 850.0 | 2,650.0 | 3.12× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 850.0 | 2,410.1 | 2.84× slower |
| ceil **NumPy wins** | 1,024 elements | 659.3 | 1,817.1 | 2.76× slower |
| trunc **NumPy wins** | 1,024 elements | 722.5 | 1,924.0 | 2.66× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 890.0 | 2,370.0 | 2.66× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,490.0 | 3,610.1 | 2.42× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,470.0 | 3,555.1 | 2.42× slower |
| rint **NumPy wins** | 1,024 elements | 738.0 | 1,725.5 | 2.34× slower |
| fmin **NumPy wins** | 1,024 elements | 798.5 | 1,828.5 | 2.29× slower |
| floor **NumPy wins** | 1,024 elements | 673.2 | 1,508.5 | 2.24× slower |
| fmin.different **NumPy wins** | 1,024 elements | 772.5 | 1,659.0 | 2.15× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,600.0 | 2,990.0 | 1.87× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,540.0 | 2,855.1 | 1.85× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,565.0 | 2,890.0 | 1.85× slower |
| minimum **NumPy wins** | 1,024 elements | 776.0 | 1,405.4 | 1.81× slower |
| maximum **NumPy wins** | 1,024 elements | 773.3 | 1,396.4 | 1.81× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 740.0 | 1,330.0 | 1.80× slower |
| fmax **NumPy wins** | 1,024 elements | 867.0 | 1,492.5 | 1.72× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,466.0 | 4,157.2 | 1.69× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,430.1 | 2,180.0 | 1.52× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,800.2 | 20,225.3 | 1.47× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,845.0 | 4,161.7 | 1.46× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,830.2 | 18,720.2 | 1.46× slower |
| isnan **NumPy wins** | 1,024 elements | 674.0 | 980.0 | 1.45× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,370.2 | 16,185.2 | 1.42× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 800.9 | 1,135.5 | 1.42× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,020.1 | 2,850.1 | 1.41× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,760.0 | 2,410.1 | 1.37× slower |
| log1p **NumPy wins** | 1,024 elements | 7,054.1 | 9,482.6 | 1.34× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 745.6 | 988.8 | 1.33× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,350.1 | 12,305.1 | 1.32× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,101.0 | 1,418.3 | 1.29× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,435.1 | 13,410.2 | 1.29× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 767.4 | 977.0 | 1.27× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 678.3 | 860.7 | 1.27× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 812.3 | 1,027.0 | 1.26× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,900.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,700.0 | 20,600.0 | 1.23× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 797.4 | 979.8 | 1.23× slower |
| right shift **NumPy wins** | 1,024 elements | 845.9 | 1,039.0 | 1.23× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,000.0 | 18,300.0 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,000.0 | 18,300.0 | 1.22× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,562.6 | 7,842.1 | 1.19× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 790.0 | 940.0 | 1.19× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 745.6 | 886.0 | 1.19× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 757.5 | 899.1 | 1.19× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 749.9 | 888.0 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,024.1 | 7,130.1 | 1.18× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 800.0 | 940.0 | 1.18× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,300.0 | 17,900.5 | 1.17× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,490.1 | 8,760.1 | 1.17× slower |
| arctan **NumPy wins** | 1,024 elements | 6,523.6 | 7,621.1 | 1.17× slower |
| vecdot **NumPy wins** | 1,024 elements | 809.5 | 944.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,600.0 | 20,500.0 | 1.16× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 865.8 | 1,006.2 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,300.0 | 20,100.0 | 1.16× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,875.1 | 10,280.2 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,100.0 | 19,800.0 | 1.16× slower |
| log **NumPy wins** | 1,024 elements | 5,456.1 | 6,314.1 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,401.0 | 17,750.5 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,000.0 | 18,400.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,800.5 | 18,000.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,900.0 | 18,100.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,400.5 | 17,500.0 | 1.14× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.5 | 131.0 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 118.0 | 131.5 | 1.11× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,845.2 | 10,705.1 | 1.09× slower |
| argmax **NumPy wins** | 1,024 elements | 1,655.0 | 1,787.0 | 1.08× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,530.0 | 1,650.0 | 1.08× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,850.1 | 8,460.1 | 1.08× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,680.0 | 1,810.1 | 1.08× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,150.0 | 1.07× slower |
| argmin **NumPy wins** | 1,024 elements | 1,691.5 | 1,818.0 | 1.07× slower |
| log2 **NumPy wins** | 1,024 elements | 5,910.1 | 6,312.6 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,345.2 | 22,540.3 | 1.06× slower |
| divide **NumPy wins** | 1,024 elements | 933.1 | 983.5 | 1.05× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,960.3 | 23,145.3 | 1.05× slower |
| true divide **NumPy wins** | 1,024 elements | 949.6 | 996.3 | 1.05× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,150.0 | 1.05× slower |
| Array method: max **NumPy wins** | 1,024 elements | 883.9 | 920.7 | 1.04× slower |
| Array method: min **NumPy wins** | 1,024 elements | 888.0 | 924.0 | 1.04× slower |
| logical and **NumPy wins** | 1,024 elements | 1,595.5 | 1,636.2 | 1.03× slower |
| sqrt out **NumPy wins** | 512 elements | 830.0 | 850.0 | 1.02× slower |
| isfinite **NumPy wins** | 1,024 elements | 712.5 | 727.0 | 1.02× slower |
| isinf **NumPy wins** | 1,024 elements | 704.0 | 718.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 82.1 | 83.6 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 122.5 | 124.5 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 14,406.2 | 14,620.2 | 1.01× slower |
| left shift **NumPy wins** | 1,024 elements | 739.5 | 749.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 14,407.2 | 14,529.7 | 1.01× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,330.0 | 2,340.0 | 1.00× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,600.0 | 1,606.8 | 1.00× slower |
| sign **NumPy wins** | 1,024 elements | 1,214.4 | 1,217.5 | 1.00× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,650.6 | 5,656.6 | 1.00× slower |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| asarray | 1,024 elements | 122.0 | 122.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 83.5 | 83.4 | 1.00× faster |
| operator.left shift | 1,024 elements | 787.9 | 784.3 | 1.00× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 550.0 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.5 | 4,700.0 | 1.02× faster |
| integer not equal | 1,024 elements, int64 | 796.3 | 773.2 | 1.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 4,700.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 139,215.3 | 133,163.3 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,485.1 | 8,115.1 | 1.05× faster |
| integer operator.equal | 1,024 elements, int64 | 692.8 | 662.2 | 1.05× faster |
| less equal | 1,024 elements | 596.5 | 570.1 | 1.05× faster |
| Array method: tolist | 3 elements | 210.1 | 200.7 | 1.05× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 420.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 272.0 | 258.7 | 1.05× faster |
| Array method: tolist | 1,024 elements | 25,304.3 | 24,066.3 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 200.0 | 190.0 | 1.05× faster |
| bincount | 1,024 elements | 1,307.5 | 1,237.5 | 1.06× faster |
| less | 1,024 elements | 597.8 | 563.1 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,800.0 | 1.06× faster |
| greater | 1,024 elements | 611.8 | 574.9 | 1.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,935.1 | 4,635.1 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,600.0 | 1.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,020.2 | 16,915.2 | 1.07× faster |
| exp | 1,024 elements | 5,691.1 | 5,331.1 | 1.07× faster |
| integer operator.not equal | 1,024 elements, int64 | 717.2 | 669.1 | 1.07× faster |
| power | 3 elements | 428.4 | 399.3 | 1.07× faster |
| not equal | 1,024 elements | 612.5 | 568.9 | 1.08× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.1 | 520.0 | 1.08× faster |
| logical not | 1,024 elements | 1,110.0 | 1,029.8 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 118,615.6 | 109,904.9 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 5,000.0 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,440.1 | 6,880.1 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 434.0 | 401.3 | 1.08× faster |
| empty like | 1,024 elements | 437.0 | 404.0 | 1.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,950.0 | 1.08× faster |
| pow | 3 elements | 435.9 | 401.2 | 1.09× faster |
| random.uniform | 1,024 elements | 7,852.1 | 7,155.6 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 5,100.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 210.0 | 190.0 | 1.11× faster |
| greater equal | 1,024 elements | 615.5 | 556.6 | 1.11× faster |
| equal | 1,024 elements | 623.0 | 563.1 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 5,000.5 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 5,000.0 | 1.12× faster |
| Output reuse: log | 8 × 3, float64 | 550.0 | 490.0 | 1.12× faster |
| divmod | 1,024 elements | 9,261.5 | 8,240.3 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 470.0 | 1.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 3,000.0 | 1.13× faster |
| mod | 1,024 elements | 7,950.1 | 7,010.3 | 1.13× faster |
| Array method: tobytes | 3 elements | 156.3 | 137.5 | 1.14× faster |
| Output reuse: arcsin | 8 × 3, float64 | 580.0 | 510.0 | 1.14× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 500.0 | 1.14× faster |
| Output reuse: clip | 512 × 3, float64 | 3,270.0 | 2,860.1 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 113,548.0 | 99,279.8 | 1.14× faster |
| round | 1,024 elements | 1,856.1 | 1,622.3 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 333.0 | 290.5 | 1.15× faster |
| around.decimals | 1,024 elements | 4,604.6 | 3,988.1 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 86,439.6 | 74,824.0 | 1.16× faster |
| remainder | 1,024 elements | 7,559.0 | 6,536.4 | 1.16× faster |
| remainder | 3 elements | 416.2 | 356.6 | 1.17× faster |
| interp | 1,024 elements | 6,447.1 | 5,522.1 | 1.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,410.1 | 5,480.1 | 1.17× faster |
| arctan2 | 1,024 elements | 15,268.2 | 13,047.7 | 1.17× faster |
| Array method: transpose | 1,024 elements | 336.5 | 285.0 | 1.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 490.0 | 1.18× faster |
| around | 1,024 elements | 1,988.5 | 1,676.5 | 1.19× faster |
| Output reuse: trunc | 8 × 3, float64 | 440.0 | 370.0 | 1.19× faster |
| Array method: transpose | 3 elements | 330.5 | 277.5 | 1.19× faster |
| round.decimals | 1,024 elements | 4,658.1 | 3,907.5 | 1.19× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 550.1 | 460.0 | 1.20× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 750.0 | 1.20× faster |
| floor divide | 1,024 elements | 8,602.2 | 7,125.1 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 8,770.1 | 7,250.1 | 1.21× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,360.0 | 1,120.0 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| square | 3 elements | 410.5 | 335.5 | 1.22× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 580.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,100.0 | 1.23× faster |
| sin out | 512 elements | 3,390.0 | 2,760.0 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 765.1 | 1.23× faster |
| integer minimum | 1,024 elements, int64 | 793.2 | 644.3 | 1.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,390.0 | 3,560.1 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 700.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 271.2 | 218.2 | 1.24× faster |
| Output reuse: equal | 512 × 3, float64 | 935.1 | 750.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.0 | 480.0 | 1.25× faster |
| floor divide | 3 elements | 412.9 | 330.0 | 1.25× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 750.0 | 1.25× faster |
| mod | 3 elements | 445.6 | 355.5 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 9,200.1 | 7,335.1 | 1.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.0 | 770.0 | 1.26× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 750.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,950.0 | 8,600.0 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 230.0 | 180.0 | 1.28× faster |
| Output reuse: floor divide | 8 × 3, float64 | 840.0 | 650.1 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,950.5 | 7,700.0 | 1.29× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,550.0 | 1,195.0 | 1.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,940.3 | 15,354.7 | 1.30× faster |
| Array method: ravel | 1,024 elements | 187.8 | 142.5 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 256.0 | 194.0 | 1.32× faster |
| Output reuse: sinh | 8 × 3, float64 | 660.0 | 500.0 | 1.32× faster |
| Array method: ravel | 3 elements | 190.1 | 143.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,155.1 | 3,100.0 | 1.34× faster |
| Output reuse: power | 8 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,680.0 | 1,250.0 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 230.0 | 170.0 | 1.35× faster |
| integer multiply | 1,024 elements, int64 | 755.8 | 557.7 | 1.36× faster |
| trunc | 3 elements | 452.5 | 333.5 | 1.36× faster |
| integer abs | 1,024 elements, int64 | 698.2 | 513.0 | 1.36× faster |
| Output reuse: remainder | 8 × 3, float64 | 820.1 | 600.0 | 1.37× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,220.1 | 3,810.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 4,300.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.5 | 4,300.0 | 1.37× faster |
| flip | 1,024 elements | 535.5 | 390.0 | 1.37× faster |
| log10 | 1,024 elements | 9,025.1 | 6,541.6 | 1.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 392.3 | 283.4 | 1.38× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,293.3 | 14,639.2 | 1.39× faster |
| signbit | 1,024 elements | 568.5 | 410.0 | 1.39× faster |
| fromiter | 1,024 elements | 20,693.8 | 14,920.7 | 1.39× faster |
| Array method: reshape | 3 elements | 268.6 | 193.2 | 1.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,050.2 | 8,660.1 | 1.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 4,800.0 | 1.40× faster |
| Array method: copy | 3 elements | 280.4 | 200.5 | 1.40× faster |
| squeeze | 1 × 3 | 360.5 | 257.5 | 1.40× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,450.5 | 10,300.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,910.2 | 9,200.1 | 1.40× faster |
| subtract | 1,024 elements | 746.6 | 531.6 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,050.5 | 4,300.5 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,450.1 | 1,030.0 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 1,100.0 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 1,100.0 | 1.41× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,955.2 | 9,170.1 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| zeros | 3 elements | 203.9 | 143.8 | 1.42× faster |
| integer subtract | 1,024 elements, int64 | 723.9 | 510.4 | 1.42× faster |
| nvarray | 3 elements | 202.2 | 142.5 | 1.42× faster |
| add | 1,024 elements | 785.9 | 551.6 | 1.42× faster |
| concatenate | 3 elements | 679.0 | 476.5 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Array method: flatten | 3 elements | 286.1 | 199.7 | 1.43× faster |
| where(condition): 1d | 8 elements | 430.0 | 300.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 445.0 | 310.0 | 1.44× faster |
| empty | 1,024 elements | 225.1 | 156.4 | 1.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 4,300.0 | 1.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 690.1 | 478.6 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 2,700.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| random.seed | seed value | 1,530.5 | 1,056.0 | 1.45× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,450.0 | 1,000.0 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 14,800.0 | 10,200.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| flip | 3 elements | 534.0 | 367.0 | 1.46× faster |
| integer maximum | 1,024 elements, int64 | 940.9 | 646.6 | 1.46× faster |
| integer absolute | 1,024 elements, int64 | 809.4 | 553.3 | 1.46× faster |
| empty | 3 elements | 201.0 | 137.4 | 1.46× faster |
| Output reuse: tan | 512 × 3, float64 | 11,520.2 | 7,850.1 | 1.47× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,250.0 | 11,750.5 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,200.0 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 1,190.0 | 810.0 | 1.47× faster |
| Arguments: transpose axes | 8 × 3, float64 | 620.0 | 420.0 | 1.48× faster |
| Output reuse: divide | 512 × 3, float64 | 1,550.0 | 1,050.0 | 1.48× faster |
| integer operator.subtract | 1,024 elements, int64 | 793.7 | 536.7 | 1.48× faster |
| Array method: astype | 1,024 elements | 873.3 | 590.5 | 1.48× faster |
| zeros | 1,024 elements | 328.7 | 222.2 | 1.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,200.0 | 810.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 430.1 | 290.0 | 1.48× faster |
| float64 | scalar 3 | 206.5 | 139.0 | 1.49× faster |
| atleast 1d | 3 elements | 354.0 | 237.0 | 1.49× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,210.0 | 810.0 | 1.49× faster |
| Array method: prod | 1,024 elements | 1,944.5 | 1,300.5 | 1.50× faster |
| unique | 1,024 elements | 12,183.2 | 8,146.5 | 1.50× faster |
| float64 | scalar 1,024 | 208.0 | 139.0 | 1.50× faster |
| integer operator.multiply | 1,024 elements, int64 | 937.1 | 625.7 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 12,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 2,000.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,500.5 | 9,000.0 | 1.50× faster |
| bitwise and | 1,024 elements | 729.8 | 485.3 | 1.50× faster |
| concatenate | 1,024 elements | 1,175.0 | 776.0 | 1.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,880.0 | 1,900.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| array | 3 elements | 360.5 | 237.1 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,950.0 | 11,800.0 | 1.52× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,195.2 | 8,000.1 | 1.52× faster |
| 3D vector subtraction | pre-existing rows | 432.7 | 283.6 | 1.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,600.0 | 3,010.1 | 1.53× faster |
| 3D vector addition | pre-existing rows | 430.5 | 281.5 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,100.0 | 6,600.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,740.1 | 2,440.0 | 1.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| iterable | 3 elements | 182.5 | 119.0 | 1.53× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 58,630.7 | 38,225.5 | 1.53× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,200.0 | 12,500.0 | 1.54× faster |
| iterable | 1,024 elements | 183.0 | 119.0 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,600.0 | 1,040.0 | 1.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 650.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,800.0 | 4,400.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,800.0 | 14,100.0 | 1.55× faster |
| Arguments: fromiter count | 512 Python integers | 11,385.1 | 7,360.1 | 1.55× faster |
| atleast 1d | 1,024 elements | 364.5 | 235.5 | 1.55× faster |
| copysign | 3 elements | 451.0 | 290.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,500.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| hypot | 1,024 elements | 9,456.1 | 6,062.9 | 1.56× faster |
| 3D vector component-wise multiplication | pre-existing rows | 438.6 | 281.0 | 1.56× faster |
| 2D vector subtraction | pre-existing rows | 429.3 | 274.7 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,400.0 | 1.57× faster |
| add | 3 elements | 397.7 | 253.3 | 1.57× faster |
| multiply | 3 elements | 419.2 | 266.7 | 1.57× faster |
| square | 1,024 elements | 731.5 | 464.5 | 1.57× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| multiply | 1,024 elements | 875.3 | 552.0 | 1.59× faster |
| subtract | 3 elements | 396.0 | 249.7 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,800.5 | 13,700.0 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,500.0 | 9,100.0 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 3,030.0 | 1,900.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 3,950.0 | 1.59× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D vector addition | pre-existing rows | 443.2 | 276.9 | 1.60× faster |
| 2D vector component-wise multiplication | pre-existing rows | 440.1 | 274.7 | 1.60× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,700.0 | 1,060.1 | 1.60× faster |
| Output reuse: invert | 512 × 3, int64 | 770.0 | 480.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,575.1 | 1,605.1 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 4,300.0 | 1.60× faster |
| Output reuse: cos | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,285.1 | 1,420.0 | 1.61× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 500.0 | 1.62× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,070.0 | 660.1 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,700.0 | 1.62× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 370.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,550.0 | 6,500.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,650.5 | 15,800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| ptp | 1,024 elements | 3,896.1 | 2,394.0 | 1.63× faster |
| Output reuse: arccos | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| bincount | 3 elements | 421.5 | 258.5 | 1.63× faster |
| sinh | 1,024 elements | 11,805.2 | 7,239.6 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,215.0 | 745.1 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,201.0 | 14,200.0 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| degrees | 3 elements | 362.5 | 221.4 | 1.64× faster |
| fabs | 3 elements | 427.5 | 260.5 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,300.0 | 13,500.0 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,900.0 | 1.66× faster |
| deg2rad | 3 elements | 360.0 | 216.5 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,450.5 | 13,500.0 | 1.66× faster |
| rad2deg | 3 elements | 366.3 | 220.2 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 2,250.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,300.0 | 780.0 | 1.67× faster |
| 3D vector component-wise division | pre-existing rows | 421.6 | 252.6 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,220.0 | 730.1 | 1.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,300.0 | 1.67× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 620.0 | 370.0 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 620.0 | 1.68× faster |
| radians | 3 elements | 365.5 | 217.4 | 1.68× faster |
| true divide | 3 elements | 387.4 | 230.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,600.5 | 13,400.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| take | 1,024 elements | 2,506.0 | 1,477.0 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,240.0 | 730.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 850.0 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 13,500.0 | 1.71× faster |
| Output reuse: ceil | 8 × 3, float64 | 445.0 | 260.0 | 1.71× faster |
| integer add | 1,024 elements, int64 | 720.9 | 420.9 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,845.8 | 37,205.5 | 1.72× faster |
| Array method: astype | 3 elements | 381.9 | 222.2 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,350.5 | 6,600.0 | 1.72× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,460.1 | 2,010.0 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 842.6 | 489.0 | 1.72× faster |
| frombuffer.writable | 1,024 elements | 299.0 | 173.5 | 1.72× faster |
| 2D vector component-wise division | pre-existing rows | 422.2 | 244.9 | 1.72× faster |
| divide | 3 elements | 390.5 | 226.5 | 1.72× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 1,280.0 | 740.0 | 1.73× faster |
| sin out | 8 elements | 450.0 | 260.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| arange | 1,024 elements | 734.9 | 423.3 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| atleast 2d | 3 elements | 634.0 | 365.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 300.0 | 172.5 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| where(condition): 1d | 512 elements | 1,480.0 | 850.0 | 1.74× faster |
| var | 1,024 elements | 13,237.2 | 7,594.1 | 1.74× faster |
| atleast 2d | 1,024 elements | 631.5 | 361.5 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 865.0 | 495.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,395.2 | 9,930.1 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,644.9 | 3,221.7 | 1.75× faster |
| nvarray | 1,024 elements | 446.5 | 254.5 | 1.75× faster |
| logical xor | 3 elements | 395.7 | 225.4 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,650.0 | 12,300.5 | 1.76× faster |
| integer negative | 1,024 elements, int64 | 643.3 | 365.1 | 1.76× faster |
| bitwise or | 1,024 elements | 728.0 | 412.9 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 850.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 762.8 | 430.6 | 1.77× faster |
| logical or | 3 elements | 400.4 | 225.7 | 1.77× faster |
| bitwise xor | 1,024 elements | 732.8 | 412.6 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,250.5 | 1.78× faster |
| Output reuse: subtract | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| Output reuse: divide | 8 × 3, float64 | 650.1 | 365.0 | 1.78× faster |
| logical or | 1,024 elements | 1,602.3 | 897.7 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 12,600.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.5 | 700.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 1,020.0 | 570.0 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,880.2 | 7,195.1 | 1.79× faster |
| maximum | 3 elements | 407.3 | 227.5 | 1.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 66,535.9 | 37,140.5 | 1.79× faster |
| log10 | 3 elements | 409.5 | 228.5 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 755.1 | 420.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.5 | 500.0 | 1.80× faster |
| Output reuse: sqrt | 8 × 3, float64 | 415.0 | 230.0 | 1.80× faster |
| fromiter | 3 elements | 761.5 | 422.0 | 1.80× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 670.0 | 1.81× faster |
| integer operator.power | 1,024 elements, int64 | 2,082.2 | 1,151.3 | 1.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 420.0 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 420.0 | 1.81× faster |
| fmax | 3 elements | 527.5 | 291.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,500.0 | 5,800.5 | 1.81× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,160.0 | 640.0 | 1.81× faster |
| where(condition): 2d | 512 × 2 | 5,210.0 | 2,870.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| 3D vector absolute value | pre-existing rows | 380.2 | 208.5 | 1.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,240.0 | 680.0 | 1.82× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,150.0 | 630.0 | 1.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 67,245.8 | 36,795.4 | 1.83× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,730.2 | 6,955.1 | 1.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,300.0 | 710.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,800.0 | 11,901.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| integer power | 1,024 elements, int64 | 2,046.1 | 1,114.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,500.0 | 11,700.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| log1p | 3 elements | 442.0 | 240.0 | 1.84× faster |
| integer pow | 1,024 elements, int64 | 2,048.9 | 1,110.4 | 1.85× faster |
| var | 3 elements | 11,382.1 | 6,168.1 | 1.85× faster |
| Output reuse: add | 512 × 3, float64 | 1,200.0 | 650.0 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 400.0 | 1.85× faster |
| integer operator.add | 1,024 elements, int64 | 887.3 | 479.6 | 1.85× faster |
| arctan2 | 3 elements | 428.6 | 231.3 | 1.85× faster |
| integer less | 3 elements, int64 | 463.2 | 249.7 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,601.0 | 5,700.0 | 1.86× faster |
| bitwise and | 3 elements | 396.3 | 212.9 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 5,104.8 | 2,732.0 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 3,100.0 | 1.87× faster |
| Array method: flatten | 1,024 elements | 493.7 | 263.8 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 235.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| empty like | 3 elements | 366.0 | 195.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,750.5 | 13,700.0 | 1.88× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,140.0 | 2,200.1 | 1.88× faster |
| Array method: copy | 1,024 elements | 507.7 | 269.5 | 1.88× faster |
| integer power | 3 elements, int64 | 406.2 | 215.6 | 1.88× faster |
| operator.xor | 1,024 elements | 748.2 | 397.0 | 1.88× faster |
| 2D vector absolute value | pre-existing rows | 391.4 | 207.6 | 1.89× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,679.6 | 889.1 | 1.89× faster |
| arange | 3 elements | 452.2 | 238.8 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 950.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,900.0 | 1.89× faster |
| integer add | 3 elements, int64 | 398.6 | 209.9 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| integer absolute | 3 elements, int64 | 384.4 | 202.3 | 1.90× faster |
| sign | 3 elements | 369.3 | 194.3 | 1.90× faster |
| bitwise or | 3 elements | 389.7 | 205.0 | 1.90× faster |
| matmul | 1,024 elements | 903.1 | 474.4 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 5,200.0 | 1.90× faster |
| right shift | 3 elements | 390.1 | 204.9 | 1.90× faster |
| integer pow | 3 elements, int64 | 410.1 | 215.4 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,000.0 | 10,500.5 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,820.1 | 1,480.0 | 1.91× faster |
| normalize | 1,024 elements | 3,174.3 | 1,665.1 | 1.91× faster |
| sinh | 3 elements | 443.5 | 232.5 | 1.91× faster |
| sqrt out | 8 elements | 420.0 | 220.0 | 1.91× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 220.0 | 1.91× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,420.9 | 744.2 | 1.91× faster |
| rint | 3 elements | 413.0 | 216.0 | 1.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,400.0 | 1.92× faster |
| Output reuse: add | 8 × 3, float64 | 690.1 | 360.0 | 1.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,150.5 | 600.0 | 1.92× faster |
| integer multiply | 3 elements, int64 | 401.4 | 209.3 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,450.0 | 10,650.5 | 1.92× faster |
| ceil | 3 elements | 394.4 | 205.4 | 1.92× faster |
| log2 | 3 elements | 460.0 | 239.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,000.0 | 1.93× faster |
| integer remainder | 3 elements, int64 | 426.9 | 221.3 | 1.93× faster |
| not equal | 3 elements | 409.4 | 212.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,250.0 | 2,200.0 | 1.93× faster |
| integer floor divide | 3 elements, int64 | 421.2 | 218.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 11,800.0 | 1.93× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,300.0 | 7,400.0 | 1.93× faster |
| left shift | 3 elements | 400.8 | 207.4 | 1.93× faster |
| integer greater | 3 elements, int64 | 463.8 | 239.6 | 1.94× faster |
| Output reuse: stack | 512 × 3, float64 | 7,905.1 | 4,080.0 | 1.94× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,280.1 | 1,690.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,800.0 | 3,500.0 | 1.94× faster |
| expm1 | 3 elements | 446.0 | 229.5 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 2,549.5 | 1,311.9 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 435.5 | 223.9 | 1.95× faster |
| negative | 1,024 elements | 626.6 | 322.1 | 1.95× faster |
| integer abs | 3 elements, int64 | 373.1 | 191.7 | 1.95× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 34,320.5 | 17,620.2 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.0 | 11,700.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,550.0 | 5,400.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,050.5 | 9,750.5 | 1.95× faster |
| Output reuse: positive | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 2,673.8 | 1,366.5 | 1.96× faster |
| fmin | 3 elements | 501.0 | 256.0 | 1.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 7,200.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| logical not | 3 elements | 366.7 | 186.9 | 1.96× faster |
| equal | 3 elements | 408.3 | 207.8 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,400.5 | 11,400.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.5 | 2,900.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 3,000.0 | 1.97× faster |
| greater | 3 elements | 411.9 | 209.1 | 1.97× faster |
| copy | 3 elements | 556.5 | 282.5 | 1.97× faster |
| integer operator.multiply | 3 elements, int64 | 471.4 | 238.8 | 1.97× faster |
| integer subtract | 3 elements, int64 | 407.3 | 206.3 | 1.97× faster |
| ndim | 1,024 elements | 286.5 | 145.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,550.0 | 11,400.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,750.0 | 2,400.0 | 1.98× faster |
| ndim | 3 elements | 286.0 | 144.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 2,600.0 | 1.98× faster |
| frombuffer | 1,024 elements | 353.5 | 178.0 | 1.99× faster |
| integer negative | 3 elements, int64 | 416.3 | 209.6 | 1.99× faster |
| integer mod | 3 elements, int64 | 427.1 | 214.9 | 1.99× faster |
| integer operator.subtract | 3 elements, int64 | 504.1 | 252.4 | 2.00× faster |
| arccos | 3 elements | 385.9 | 193.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,150.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,849.6 | 1,424.8 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| arctan | 3 elements | 446.0 | 223.0 | 2.00× faster |
| size | 1,024 elements | 330.0 | 165.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,201.0 | 9,600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.5 | 2,700.0 | 2.00× faster |
| frombuffer | 3 elements | 356.5 | 178.0 | 2.00× faster |
| bitwise xor | 3 elements | 409.8 | 204.6 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,650.0 | 9,800.5 | 2.00× faster |
| less | 3 elements | 414.5 | 206.4 | 2.01× faster |
| absolute | 1,024 elements | 681.6 | 339.4 | 2.01× faster |
| tan | 3 elements | 376.5 | 187.4 | 2.01× faster |
| integer equal | 3 elements, int64 | 421.2 | 209.6 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,400.0 | 9,150.5 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 595.0 | 295.5 | 2.01× faster |
| Output reuse: left shift | 8 × 3, int64 | 745.1 | 370.0 | 2.01× faster |
| integer operator.negative | 1,024 elements, int64 | 648.3 | 321.7 | 2.02× faster |
| isscalar | 1,024 elements | 811.0 | 401.5 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 930.0 | 460.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 12,850.5 | 2.02× faster |
| bitwise invert | 1,024 elements | 624.0 | 308.4 | 2.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,360.1 | 1,165.0 | 2.03× faster |
| integer less equal | 3 elements, int64 | 491.3 | 242.4 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,150.5 | 5,000.0 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,318.2 | 4,091.3 | 2.03× faster |
| absolute | 3 elements | 379.2 | 186.3 | 2.04× faster |
| size | 3 elements | 331.0 | 162.5 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,300.0 | 2,600.0 | 2.04× faster |
| isnan | 3 elements | 437.5 | 214.5 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,080.0 | 1,510.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,700.0 | 7,200.0 | 2.04× faster |
| repeat | 1,024 elements | 2,918.5 | 1,428.5 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,300.0 | 2.04× faster |
| log | 3 elements | 497.0 | 243.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| abs | 3 elements | 385.1 | 188.1 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,100.0 | 2.05× faster |
| dot | 1,024 elements | 741.7 | 361.6 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 355.0 | 173.0 | 2.05× faster |
| integer not equal | 3 elements, int64 | 467.6 | 227.5 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| greater equal | 3 elements | 426.9 | 207.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| logical and | 3 elements | 401.9 | 194.8 | 2.06× faster |
| bitwise not | 1,024 elements | 620.3 | 300.3 | 2.07× faster |
| cos | 3 elements | 371.0 | 179.6 | 2.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 33,100.4 | 16,005.2 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| squared distance | 1,024 elements | 1,896.0 | 915.1 | 2.07× faster |
| diagonal | 1 × 3 | 887.0 | 428.0 | 2.07× faster |
| sin | 3 elements | 373.1 | 180.0 | 2.07× faster |
| minimum | 3 elements | 426.0 | 205.3 | 2.08× faster |
| abs | 1,024 elements | 679.6 | 327.4 | 2.08× faster |
| exp | 3 elements | 460.0 | 221.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,150.5 | 11,600.0 | 2.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,250.0 | 600.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.5 | 2.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,775.4 | 16,185.2 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.5 | 2,300.0 | 2.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 33,490.5 | 16,045.2 | 2.09× faster |
| less equal | 3 elements | 429.6 | 205.8 | 2.09× faster |
| invert | 1,024 elements | 619.3 | 296.5 | 2.09× faster |
| integer divmod | 3 elements, int64 | 969.4 | 463.7 | 2.09× faster |
| Output reuse: vecdot | 8 × 3, float64 | 910.0 | 435.0 | 2.09× faster |
| operator.divmod | 3 elements | 980.7 | 468.6 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,050.0 | 2.10× faster |
| bitwise not | 3 elements | 360.5 | 172.0 | 2.10× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,705.0 | 1,290.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.5 | 2,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,050.5 | 500.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,250.0 | 12,000.0 | 2.10× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 675.0 | 320.0 | 2.11× faster |
| integer operator.add | 3 elements, int64 | 462.4 | 219.2 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 360.0 | 2.11× faster |
| arcsin | 3 elements | 465.5 | 220.5 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 478.0 | 226.4 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,650.0 | 2.11× faster |
| hypot | 3 elements | 424.3 | 200.1 | 2.12× faster |
| isinf | 3 elements | 456.5 | 215.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| Output reuse: take | 8 × 3, float64 | 1,960.0 | 920.0 | 2.13× faster |
| clip | 1,024 elements | 3,014.6 | 1,413.7 | 2.13× faster |
| integer operator.invert | 1,024 elements, int64 | 624.0 | 292.4 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 2,600.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,200.0 | 10,400.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.5 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,001.0 | 11,700.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| signbit | 3 elements | 420.5 | 195.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| diagonal | 32 × 32 | 922.5 | 427.5 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,950.0 | 8,750.0 | 2.17× faster |
| arcsinh | 3 elements | 468.0 | 215.5 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,800.0 | 12,800.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 433.8 | 199.4 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,250.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 464.0 | 212.9 | 2.18× faster |
| floor | 3 elements | 398.3 | 182.7 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,320.1 | 2,440.0 | 2.18× faster |
| operator.right shift | 3 elements | 471.4 | 216.2 | 2.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,250.5 | 4,700.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D vector unary plus | pre-existing rows | 396.0 | 181.4 | 2.18× faster |
| column stack | 1,024 elements | 3,111.0 | 1,424.5 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,000.5 | 11,900.0 | 2.18× faster |
| isfinite | 3 elements | 470.0 | 215.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,500.0 | 11,200.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| interp.periodic | 1,024 elements | 38,358.5 | 17,518.7 | 2.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 310.0 | 2.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 310.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,600.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,001.0 | 9,100.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,000.0 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 447.0 | 203.1 | 2.20× faster |
| array split | 1,024 elements | 9,076.6 | 4,119.1 | 2.20× faster |
| operator.matmul | 1,024 elements | 863.0 | 391.5 | 2.20× faster |
| integer positive | 3 elements, int64 | 373.4 | 169.3 | 2.21× faster |
| 3D vector unary plus | pre-existing rows | 392.2 | 177.4 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.5 | 10,400.0 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 7,385.2 | 3,338.8 | 2.21× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,950.5 | 7,650.5 | 2.22× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,301.0 | 7,800.0 | 2.22× faster |
| operator.left shift | 3 elements | 460.7 | 207.5 | 2.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,101.0 | 7,250.0 | 2.22× faster |
| invert | 3 elements | 365.4 | 164.4 | 2.22× faster |
| negative | 3 elements | 401.6 | 180.6 | 2.22× faster |
| positive | 3 elements | 366.8 | 164.9 | 2.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| Arguments: tobytes order | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| operator.floordiv | 3 elements | 466.9 | 208.7 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 456.5 | 203.9 | 2.24× faster |
| squared length | 1,024 elements | 791.1 | 353.3 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,500.0 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 455.4 | 203.0 | 2.24× faster |
| amax | 1,024 elements | 1,876.2 | 836.0 | 2.24× faster |
| bitwise invert | 3 elements | 373.0 | 165.9 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,200.5 | 11,200.0 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 456.1 | 202.7 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 459.8 | 204.0 | 2.25× faster |
| integer operator.less equal | 3 elements, int64 | 458.0 | 203.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 8,400.0 | 2.26× faster |
| nonzero | 1,024 elements | 3,273.5 | 1,446.5 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,300.0 | 7,200.0 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.0 | 3,400.0 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| isscalar | 3 elements | 923.5 | 406.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| copysign | 1,024 elements | 1,297.0 | 570.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 2,550.0 | 2.27× faster |
| Array method: all | 1,024 elements | 1,612.6 | 708.2 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 509.1 | 223.3 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.5 | 4,200.0 | 2.29× faster |
| amin | 1,024 elements | 1,930.4 | 844.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.5 | 8,700.0 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 457.2 | 199.8 | 2.29× faster |
| operator.xor | 3 elements | 463.1 | 202.1 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 459.2 | 199.6 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| copy | 1,024 elements | 810.0 | 350.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,100.0 | 9,500.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,050.5 | 9,900.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,700.0 | 3,300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| sqrt | 3 elements | 356.3 | 152.5 | 2.34× faster |
| result type | 3 elements | 303.4 | 129.8 | 2.34× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,590.0 | 680.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 9,700.0 | 2.34× faster |
| integer operator.absolute | 3 elements, int64 | 417.7 | 178.3 | 2.34× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,760.1 | 1,170.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,900.0 | 8,800.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,500.5 | 4,000.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,600.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 650.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 650.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,550.5 | 650.0 | 2.39× faster |
| inner | 1,024 elements | 963.5 | 403.5 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,955.1 | 2,070.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 2,500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.5 | 1,700.0 | 2.41× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 700.0 | 290.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,450.0 | 600.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| sin | 1,024 elements | 6,423.1 | 2,638.7 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| arcsinh | 1,024 elements | 18,407.2 | 7,560.1 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| fmin.different | 3 elements | 484.5 | 198.5 | 2.44× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,810.1 | 2,380.0 | 2.44× faster |
| random.randint | 1,024 elements | 13,221.2 | 5,413.6 | 2.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,350.0 | 7,100.0 | 2.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,600.0 | 7,200.0 | 2.44× faster |
| nonzero | 3 elements | 711.0 | 290.5 | 2.45× faster |
| divmod | 3 elements | 967.2 | 394.8 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,550.5 | 2.45× faster |
| in-place mod | 1,024 elements | 8,100.0 | 3,300.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,850.5 | 3,600.0 | 2.46× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,150.0 | 8,601.0 | 2.46× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 3,050.0 | 2.46× faster |
| cumprod | 1,024 elements | 5,416.7 | 2,202.3 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| isneginf | 1,024 elements | 1,976.5 | 802.5 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 1,400.0 | 2.46× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,950.5 | 1,600.0 | 2.47× faster |
| Array method: prod | 3 elements | 739.0 | 299.0 | 2.47× faster |
| split | 1,024 elements | 10,348.6 | 4,183.1 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 2,900.0 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 770.0 | 310.0 | 2.48× faster |
| column stack | 3 elements | 1,909.5 | 765.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 850.0 | 340.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.5 | 1,500.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.5 | 300.0 | 2.50× faster |
| 2D vector negation | pre-existing rows | 429.3 | 170.6 | 2.52× faster |
| integer operator.positive | 3 elements, int64 | 409.1 | 162.3 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 717.5 | 283.7 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 3D vector negation | pre-existing rows | 433.2 | 170.8 | 2.54× faster |
| bool | scalar 3 | 307.0 | 121.0 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 660.0 | 260.0 | 2.54× faster |
| array split | 3 elements | 8,254.1 | 3,251.5 | 2.54× faster |
| shape | 1,024 elements | 301.0 | 118.5 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 2,850.5 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 3,200.0 | 2.56× faster |
| bool | scalar 1,024 | 307.5 | 120.0 | 2.56× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,401.0 | 6,400.0 | 2.56× faster |
| integer mod | 1,024 elements, int64 | 7,892.0 | 3,075.3 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| integer remainder | 1,024 elements, int64 | 7,927.8 | 3,075.6 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,201.0 | 9,000.0 | 2.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,500.0 | 6,400.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 2,500.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.0 | 3,100.0 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 9,475.1 | 3,671.5 | 2.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,040.1 | 790.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| result type | 1,024 elements | 314.5 | 121.7 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 422.9 | 163.3 | 2.59× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 790.0 | 305.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.5 | 2,700.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,450.0 | 2,100.0 | 2.60× faster |
| where | 1,024 elements | 1,824.7 | 702.8 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,300.0 | 5,500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| integer operator.invert | 3 elements, int64 | 414.0 | 159.2 | 2.60× faster |
| flatnonzero | 1,024 elements | 3,996.1 | 1,534.0 | 2.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,970.0 | 755.0 | 2.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,880.0 | 720.0 | 2.61× faster |
| shape | 3 elements | 309.5 | 118.5 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,524.3 | 3,249.9 | 2.62× faster |
| operator.divmod | 1,024 elements | 9,376.0 | 3,573.7 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 800.0 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,915.1 | 1,110.0 | 2.63× faster |
| integer true divide | 3 elements, int64 | 944.4 | 359.4 | 2.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 270.0 | 2.63× faster |
| prod | 1,024 elements | 3,785.5 | 1,439.5 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| vstack | 1,024 elements | 2,952.0 | 1,115.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,900.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,750.5 | 9,300.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,750.5 | 9,300.0 | 2.66× faster |
| unravel index | 3 elements | 894.0 | 335.5 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.5 | 600.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| diag | 32 elements | 1,615.0 | 601.5 | 2.68× faster |
| random.rand | 3 elements | 704.0 | 262.0 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,900.0 | 3,300.0 | 2.70× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,030.0 | 750.0 | 2.71× faster |
| Array method: sum | 1,024 elements | 934.6 | 344.7 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| nanmax | 1,024 elements, finite/NaN | 3,749.1 | 1,380.0 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 530.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| Output reuse: take | 512 × 3, float64 | 4,195.1 | 1,540.0 | 2.72× faster |
| array equiv | 1,024 elements | 2,674.5 | 981.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,050.0 | 8,800.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,200.0 | 3,000.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,250.0 | 4,100.0 | 2.74× faster |
| integer divide | 3 elements, int64 | 917.8 | 333.8 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,700.5 | 2,800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,650.5 | 600.0 | 2.75× faster |
| transpose | 1 × 3 | 522.0 | 189.5 | 2.75× faster |
| Output reuse: round | 8 × 3, float64 | 1,350.1 | 490.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,780.0 | 1,000.0 | 2.78× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,400.4 | 10,560.2 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| transpose | 16 × 64 | 515.5 | 185.0 | 2.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,815.0 | 1,010.0 | 2.79× faster |
| Array method: min | 3 elements | 662.8 | 237.6 | 2.79× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 6,800.0 | 2.79× faster |
| nanmin | 1,024 elements, finite/NaN | 3,879.0 | 1,387.5 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,110.1 | 1,110.0 | 2.80× faster |
| split | 3 elements | 9,129.1 | 3,246.5 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| diag | 3 elements | 1,353.0 | 480.0 | 2.82× faster |
| Output reuse: equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| Output reuse: not equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,050.5 | 7,800.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.5 | 9,400.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Array method: any | 3 elements | 1,440.0 | 508.0 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,150.0 | 7,100.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,000.0 | 9,500.0 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 1,080.0 | 380.0 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,000.0 | 3,500.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 1,013.5 | 354.5 | 2.86× faster |
| Array method: max | 3 elements | 655.4 | 229.2 | 2.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,145.0 | 400.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: less | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,950.0 | 2.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,400.0 | 7,100.0 | 2.87× faster |
| integer positive | 1,024 elements, int64 | 662.3 | 230.4 | 2.87× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 810.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,700.5 | 8,900.0 | 2.89× faster |
| integer operator.true divide | 3 elements, int64 | 1,053.8 | 363.3 | 2.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| vstack | 3 elements | 2,292.5 | 788.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,150.5 | 2,800.0 | 2.91× faster |
| array equal | 1,024 elements | 2,429.5 | 834.5 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| operator.floordiv | 1,024 elements | 7,781.4 | 2,642.9 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 455.0 | 154.5 | 2.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,065.0 | 1,380.0 | 2.95× faster |
| eye | 2 × 2 | 1,323.5 | 448.0 | 2.95× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.positive | 1,024 elements, int64 | 671.2 | 227.0 | 2.96× faster |
| integer floor divide | 1,024 elements, int64 | 8,044.6 | 2,719.7 | 2.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 18,640.3 | 6,285.1 | 2.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,190.1 | 1,070.0 | 2.98× faster |
| count nonzero | 3 elements | 405.5 | 136.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 8,950.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: interp period | 512 elements | 18,750.3 | 6,195.1 | 3.03× faster |
| reshape | 1,024 elements | 962.5 | 317.0 | 3.04× faster |
| around.decimals | 3 elements | 3,113.5 | 1,023.0 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,395.0 | 780.0 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,051.0 | 4,900.5 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,150.0 | 700.0 | 3.07× faster |
| cos | 1,024 elements | 6,810.2 | 2,209.9 | 3.08× faster |
| arccos | 1,024 elements | 6,701.4 | 2,174.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| isposinf | 1,024 elements | 2,473.5 | 801.5 | 3.09× faster |
| round.decimals | 3 elements | 3,168.5 | 1,026.0 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 2,410.0 | 780.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| rad2deg | 1,024 elements | 1,762.2 | 567.3 | 3.11× faster |
| distance | 1,024 elements | 2,742.8 | 878.3 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| degrees | 1,024 elements | 1,762.8 | 561.8 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| interp.unordered | 3 elements | 886.0 | 281.5 | 3.15× faster |
| array equiv | 3 elements | 1,963.0 | 622.5 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,145.1 | 1,615.0 | 3.19× faster |
| fliplr | 3 elements | 484.5 | 151.5 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,500.0 | 1,400.0 | 3.21× faster |
| int64 | scalar 1,024 | 371.5 | 115.5 | 3.22× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,970.0 | 610.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| intp | scalar 3 | 379.5 | 117.0 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 753.5 | 232.1 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,850.5 | 2,100.0 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| reshape | 3 elements | 926.5 | 283.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,540.0 | 470.1 | 3.28× faster |
| int64 | scalar 3 | 383.5 | 117.0 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| intp | scalar 1,024 | 386.5 | 117.5 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,036.2 | 314.7 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,370.0 | 1,020.1 | 3.30× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,800.5 | 6,900.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,270.1 | 1,290.0 | 3.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,996.5 | 10,854.1 | 3.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 22,600.0 | 6,800.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| fliplr | 1,024 elements | 505.5 | 151.5 | 3.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.5 | 1,400.0 | 3.36× faster |
| tan | 1,024 elements | 8,302.1 | 2,470.4 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,028.8 | 305.3 | 3.37× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,027.6 | 304.2 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,450.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,070.1 | 2,670.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: stack | 8 × 3, float64 | 2,960.0 | 870.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,050.0 | 600.0 | 3.42× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 815.1 | 238.3 | 3.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 33,700.5 | 9,850.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,050.0 | 3.43× faster |
| eye | 32 × 32 | 1,851.5 | 538.5 | 3.44× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,083.7 | 314.6 | 3.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| stack | 1,024 elements | 3,287.6 | 947.7 | 3.47× faster |
| Array protocol: iter | 1,024 int64 elements | 37,216.0 | 10,724.1 | 3.47× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,036.3 | 298.5 | 3.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,465.1 | 710.0 | 3.47× faster |
| matmul | 3 elements | 798.4 | 228.9 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.5 | 3.50× faster |
| searchsorted | 1,024 elements | 14,033.2 | 4,010.1 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,185.1 | 2,050.1 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,080.2 | 306.2 | 3.53× faster |
| trace | 32 × 32 | 1,482.0 | 419.5 | 3.53× faster |
| diff | 1,024 elements | 3,395.0 | 961.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,801.0 | 3,600.0 | 3.56× faster |
| interp | 3 elements | 1,043.0 | 293.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,062.9 | 298.2 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,090.6 | 305.6 | 3.57× faster |
| Arguments: index range | 512 × 3, float64 | 29,600.4 | 8,290.1 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,000.0 | 3.57× faster |
| 3D vector subtraction | existing row, tuple as left operand | 843.4 | 235.9 | 3.58× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,081.9 | 302.6 | 3.58× faster |
| trace | 1 × 3 | 1,418.0 | 396.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 3,900.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,900.0 | 3.59× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 826.4 | 230.1 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,078.4 | 299.9 | 3.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,062.4 | 294.7 | 3.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,690.1 | 1,300.0 | 3.61× faster |
| 2D vector subtraction | existing row, tuple as right operand | 816.1 | 225.9 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,063.8 | 294.3 | 3.61× faster |
| count nonzero | 1,024 elements | 928.0 | 256.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| diff | 3 elements | 2,776.5 | 763.5 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,150.0 | 3,600.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,092.7 | 298.4 | 3.66× faster |
| flatnonzero | 3 elements | 1,431.5 | 390.5 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,201.0 | 3,600.0 | 3.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,210.1 | 330.0 | 3.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,130.0 | 580.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,055.1 | 3,010.1 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 812.6 | 221.2 | 3.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 4,350.5 | 3.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 813.9 | 221.2 | 3.68× faster |
| unique with inverse indices | 512 elements, float64, reversed | 34,700.0 | 9,400.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,220.0 | 330.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,050.0 | 3,800.0 | 3.70× faster |
| 2D vector addition | existing row, tuple as left operand | 815.7 | 220.2 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,905.1 | 1,050.1 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 847.3 | 227.3 | 3.73× faster |
| 3D vector subtraction | existing row, tuple as right operand | 843.0 | 225.2 | 3.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,071.9 | 286.1 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 1,380.5 | 368.0 | 3.75× faster |
| broadcast arrays | 3 elements | 1,542.0 | 410.5 | 3.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,100.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,500.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,500.0 | 3.77× faster |
| Array method: sum | 3 elements | 652.2 | 172.7 | 3.78× faster |
| 2D vector addition | existing row, tuple as right operand | 858.7 | 227.2 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,103.7 | 291.6 | 3.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,510.1 | 1,190.0 | 3.79× faster |
| 3D vector addition | existing row, tuple as right operand | 872.8 | 229.8 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 870.5 | 229.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,102.1 | 289.3 | 3.81× faster |
| moveaxis | 16 × 64 | 3,715.1 | 975.0 | 3.81× faster |
| 3D vector addition | existing row, tuple as left operand | 848.3 | 222.5 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,250.5 | 4,000.0 | 3.81× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 31,301.0 | 8,200.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,850.5 | 3.82× faster |
| frombuffer.offset | 3 elements | 682.0 | 178.5 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 865.3 | 225.8 | 3.83× faster |
| positive | 1,024 elements | 868.2 | 226.5 | 3.83× faster |
| broadcast shapes | 3 elements | 1,415.0 | 369.0 | 3.83× faster |
| outer | 1,024 elements | 12,230.2 | 3,187.5 | 3.84× faster |
| 2D vector cross product | pre-existing rows | 527.4 | 137.4 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,200.0 | 3.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,730.0 | 970.0 | 3.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,300.0 | 3.85× faster |
| full | 1,024 elements | 1,065.5 | 277.0 | 3.85× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,885.0 | 490.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 2,000.0 | 3.85× faster |
| Output reuse: radians | 512 × 3, float64 | 2,350.0 | 610.1 | 3.85× faster |
| ravel multi index | 3 elements | 1,044.0 | 271.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,400.0 | 3.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 6,900.0 | 3.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 490.1 | 3.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,200.0 | 4,200.0 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,701.0 | 3,800.0 | 3.87× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,935.0 | 500.0 | 3.87× faster |
| frombuffer.offset | 1,024 elements | 711.0 | 183.5 | 3.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,500.0 | 4,000.0 | 3.88× faster |
| broadcast arrays | 1,024 elements | 1,573.5 | 405.5 | 3.88× faster |
| stack | 3 elements | 2,423.1 | 624.2 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 876.7 | 225.6 | 3.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 878.4 | 226.0 | 3.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,550.0 | 4,000.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,901.0 | 8,200.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,200.0 | 3,650.0 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.5 | 3,800.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,200.0 | 3,900.0 | 3.90× faster |
| Output reuse: sum | 512 × 3, float64 | 9,175.2 | 2,350.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,250.0 | 3,900.0 | 3.91× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,950.1 | 1,010.0 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.5 | 3,400.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,490.0 | 380.0 | 3.92× faster |
| array equal | 3 elements | 1,881.5 | 479.0 | 3.93× faster |
| cumsum | 1,024 elements | 4,819.1 | 1,224.5 | 3.94× faster |
| moveaxis | 1 × 3 | 3,731.0 | 947.5 | 3.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,001.0 | 6,600.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,200.5 | 3,850.5 | 3.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,250.0 | 3,100.0 | 3.95× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,600.0 | 910.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,250.0 | 3,600.0 | 3.96× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.0 | 250.0 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 3,300.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.5 | 1,200.0 | 4.00× faster |
| identity | 2 × 2 | 1,934.5 | 477.5 | 4.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.1 | 1,135.1 | 4.08× faster |
| linspace: dtype=int64 | 512 samples | 8,430.2 | 2,060.0 | 4.09× faster |
| hstack | 1,024 elements | 2,434.3 | 594.3 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,000.0 | 3,900.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,200.0 | 3,450.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,650.5 | 400.0 | 4.13× faster |
| where | 3 elements | 870.3 | 210.6 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,150.0 | 3,900.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,865.4 | 7,675.1 | 4.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,245.1 | 1,020.0 | 4.16× faster |
| vecdot | 3 elements | 714.0 | 171.5 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,200.0 | 3,400.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| rollaxis | 1 × 3 | 889.5 | 212.5 | 4.19× faster |
| Array method: any | 1,024 elements | 1,795.0 | 428.0 | 4.19× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,510.0 | 360.0 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 2,900.0 | 4.21× faster |
| integer operator.matmul | 3 elements, int64 | 851.7 | 201.7 | 4.22× faster |
| interp.unordered | 1,024 elements | 55,968.2 | 13,216.2 | 4.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 360.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.5 | 800.0 | 4.25× faster |
| full like | 1,024 elements | 1,337.5 | 314.0 | 4.26× faster |
| Arguments: searchsorted right | 8 elements | 1,280.0 | 300.0 | 4.27× faster |
| fabs | 1,024 elements | 1,813.5 | 425.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 2,850.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 290.0 | 4.31× faster |
| rollaxis | 16 × 64 | 896.5 | 207.5 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 300.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.5 | 1,300.0 | 4.35× faster |
| ones | 1,024 elements | 1,266.4 | 291.2 | 4.35× faster |
| all | 1,024 elements | 2,781.2 | 639.5 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,700.5 | 2,000.0 | 4.35× faster |
| full | 3 elements | 754.0 | 173.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,745.1 | 1,080.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,670.1 | 2,190.1 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,400.0 | 1,900.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| identity | 32 × 32 | 2,543.5 | 572.5 | 4.44× faster |
| ix  | 1,024 elements | 3,151.2 | 709.2 | 4.44× faster |
| ix  | 3 elements | 3,222.1 | 724.8 | 4.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.5 | 1,200.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,450.5 | 1,200.0 | 4.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,230.2 | 2,465.0 | 4.56× faster |
| repeat | 3 elements | 1,184.0 | 259.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,520.0 | 550.0 | 4.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,200.0 | 480.0 | 4.58× faster |
| Arguments: searchsorted right | 512 elements | 1,430.0 | 310.0 | 4.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,465.1 | 1,400.0 | 4.62× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,330.0 | 500.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: var | 512 × 3, float64 | 30,000.4 | 6,415.1 | 4.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,300.1 | 2,405.0 | 4.70× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,920.0 | 620.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.5 | 700.0 | 4.71× faster |
| unique: return counts | 512 elements | 16,440.2 | 3,480.1 | 4.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| Arguments: std ddof | 512 × 3, float64 | 33,345.4 | 7,025.1 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.5 | 800.0 | 4.75× faster |
| Output reuse: std | 512 × 3, float64 | 31,215.4 | 6,570.1 | 4.75× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,525.0 | 530.0 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.5 | 4.77× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,340.0 | 700.0 | 4.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,300.0 | 690.0 | 4.78× faster |
| zeros like: dtype=float | 8 elements | 1,245.1 | 260.0 | 4.79× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,165.1 | 660.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 750.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| unique: return index | 512 elements | 16,185.2 | 3,360.0 | 4.82× faster |
| take | 3 elements | 1,344.0 | 279.0 | 4.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,450.5 | 300.0 | 4.83× faster |
| zeros like: dtype=int | 8 elements | 1,260.1 | 260.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| array | 1,024 elements | 28,025.9 | 5,766.1 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.5 | 1,300.0 | 4.88× faster |
| Arguments: index range | 8 × 3, float64 | 3,470.0 | 710.0 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,315.0 | 880.0 | 4.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,340.1 | 885.0 | 4.90× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,155.1 | 2,070.1 | 4.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| cross | 1,024 × 3 | 29,020.4 | 5,895.4 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,600.0 | 325.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 3D vector dot product | pre-existing rows | 646.7 | 131.1 | 4.93× faster |
| expand dims | 1,024 elements | 2,158.0 | 437.0 | 4.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,280.0 | 460.0 | 4.96× faster |
| 2D vector dot product | pre-existing rows | 643.5 | 129.8 | 4.96× faster |
| outer | 3 elements | 1,980.5 | 396.5 | 4.99× faster |
| radians | 1,024 elements | 1,775.9 | 355.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| broadcast to | 1,024 elements | 3,013.0 | 601.0 | 5.01× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 270.0 | 5.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,985.2 | 1,580.0 | 5.05× faster |
| expand dims | 3 elements | 2,171.5 | 429.5 | 5.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.5 | 1,300.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.5 | 1,100.0 | 5.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,270.1 | 1,820.0 | 5.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,670.1 | 720.0 | 5.10× faster |
| inner | 3 elements | 809.0 | 158.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,150.5 | 1,400.0 | 5.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,890.0 | 760.0 | 5.12× faster |
| Arguments: var ddof | 512 × 3, float64 | 32,440.4 | 6,330.1 | 5.12× faster |
| deg2rad | 1,024 elements | 1,796.1 | 350.3 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,700.0 | 1,500.0 | 5.13× faster |
| full like | 3 elements | 1,035.5 | 201.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 860.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,750.0 | 1,500.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,410.0 | 660.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,840.0 | 740.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,650.5 | 700.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,460.0 | 470.0 | 5.23× faster |
| indices | 32 × 32 | 3,954.0 | 755.0 | 5.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.5 | 1,200.0 | 5.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,825.1 | 915.0 | 5.27× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,270.5 | 6,300.1 | 5.28× faster |
| Arguments: unique equal nan | 512 elements | 14,640.2 | 2,770.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,800.0 | 4,500.0 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,495.0 | 660.0 | 5.30× faster |
| operator.matmul | 3 elements | 779.0 | 147.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Array method: all | 3 elements | 1,227.8 | 231.1 | 5.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.5 | 600.0 | 5.33× faster |
| broadcast to | 3 elements | 3,069.0 | 575.0 | 5.34× faster |
| Arguments: std correction | 512 × 3, float64 | 32,765.4 | 6,125.1 | 5.35× faster |
| Output reuse: mean | 512 × 3, float64 | 12,580.2 | 2,350.0 | 5.35× faster |
| dot | 3 elements | 632.3 | 117.9 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| meshgrid | two 32-element vectors | 18,001.2 | 3,355.5 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,500.0 | 650.5 | 5.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.5 | 600.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| linalg.det | 32 × 32 | 10,670.1 | 1,958.9 | 5.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,650.5 | 4,150.0 | 5.46× faster |
| zeros like: dtype=float | 512 elements | 1,530.0 | 280.0 | 5.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,295.1 | 1,330.0 | 5.49× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,335.1 | 790.0 | 5.49× faster |
| determinant | 32 × 32 | 10,697.1 | 1,947.1 | 5.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,735.1 | 670.0 | 5.57× faster |
| Arguments: var correction | 512 × 3, float64 | 31,880.4 | 5,680.1 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,201.0 | 1,100.0 | 5.64× faster |
| Arguments: var dtype | 512 × 3, float64 | 32,245.4 | 5,715.1 | 5.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=int | 512 elements | 1,595.0 | 280.0 | 5.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,710.0 | 300.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| ones like | 1,024 elements | 1,751.0 | 304.5 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,900.5 | 1,200.0 | 5.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,715.2 | 2,725.0 | 5.77× faster |
| ptp | 3 elements | 3,034.0 | 525.5 | 5.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 950.0 | 5.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| linspace: dtype=float64 | 512 samples | 6,870.1 | 1,180.0 | 5.82× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,001.0 | 7,900.0 | 5.82× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,100.0 | 5.86× faster |
| sum | 1,024 elements | 2,034.8 | 346.3 | 5.88× faster |
| around | 3 elements | 1,378.5 | 234.5 | 5.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| squared length | 3 elements | 749.4 | 126.5 | 5.92× faster |
| ravel multi index | 1,024 elements | 4,988.6 | 841.0 | 5.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 66,335.9 | 11,065.1 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| Array method: mean | 1,024 elements | 3,405.5 | 567.0 | 6.01× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 66,070.9 | 10,990.1 | 6.01× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,480.5 | 6,060.1 | 6.02× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,510.1 | 1,080.0 | 6.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,835.1 | 635.0 | 6.04× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,760.0 | 290.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,710.1 | 280.0 | 6.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,501.0 | 900.0 | 6.11× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,750.5 | 7,800.5 | 6.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,045.8 | 10,575.2 | 6.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,520.2 | 2,360.0 | 6.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,000.0 | 6.20× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 230.0 | 6.22× faster |
| Arguments: interp period | 8 elements | 10,915.2 | 1,750.0 | 6.24× faster |
| 3D vector squared length | pre-existing rows | 771.8 | 123.2 | 6.26× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,790.1 | 1,400.0 | 6.28× faster |
| Array protocol: contains | 1,024 int64 elements | 2,304.8 | 366.5 | 6.29× faster |
| ones | 3 elements | 932.8 | 147.8 | 6.31× faster |
| argmax | 3 elements | 1,349.0 | 213.5 | 6.32× faster |
| 2D vector squared length | pre-existing rows | 786.6 | 123.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| meshgrid | two 3-element vectors | 15,886.2 | 2,482.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,060.0 | 780.1 | 6.49× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,180.0 | 490.0 | 6.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,030.0 | 760.0 | 6.62× faster |
| zeros like | 3 elements | 1,126.8 | 169.9 | 6.63× faster |
| std | 1,024 elements | 14,105.7 | 2,126.5 | 6.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,050.8 | 9,460.2 | 6.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| random.uniform | 3 elements | 2,083.0 | 310.5 | 6.71× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,450.0 | 365.1 | 6.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,120.1 | 760.0 | 6.74× faster |
| zeros like | 1,024 elements | 1,496.4 | 221.0 | 6.77× faster |
| Output reuse: amax | 512 × 3, float64 | 18,555.2 | 2,730.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| argmin | 3 elements | 1,493.0 | 217.0 | 6.88× faster |
| Arguments: index memoryview | 512 × 3, float64 | 9,090.1 | 1,320.0 | 6.89× faster |
| Output reuse: prod | 8 × 3, float64 | 2,135.0 | 310.0 | 6.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,110.1 | 1,030.0 | 6.90× faster |
| Array method: mean | 3 elements | 2,882.0 | 417.0 | 6.91× faster |
| Output reuse: prod | 512 × 3, float64 | 8,890.1 | 1,280.0 | 6.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 13,200.5 | 1,900.0 | 6.95× faster |
| linspace: dtype=bool | 512 samples | 7,695.1 | 1,105.0 | 6.96× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,240.1 | 750.1 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: amin | 512 × 3, float64 | 18,625.3 | 2,660.0 | 7.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,900.0 | 270.0 | 7.04× faster |
| argwhere | 1,024 elements | 6,282.9 | 891.1 | 7.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,350.0 | 750.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| ones like | 3 elements | 1,413.0 | 197.0 | 7.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| diagflat | 32 elements | 4,897.1 | 680.0 | 7.20× faster |
| argsort | 3 elements, non-monotonic | 1,617.0 | 222.0 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,100.0 | 700.0 | 7.29× faster |
| isneginf | 3 elements | 1,344.5 | 184.5 | 7.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,100.3 | 2,720.0 | 7.39× faster |
| Output reuse: amax | 8 × 3, float64 | 2,365.1 | 320.0 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,200.0 | 700.0 | 7.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,710.1 | 230.0 | 7.44× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,060.2 | 2,690.0 | 7.46× faster |
| hstack | 3 elements | 1,737.3 | 232.2 | 7.48× faster |
| prod | 3 elements | 3,376.5 | 447.5 | 7.55× faster |
| Output reuse: sum | 8 × 3, float64 | 2,350.0 | 310.0 | 7.58× faster |
| searchsorted | 3 elements | 1,265.5 | 166.5 | 7.60× faster |
| Output reuse: amin | 8 × 3, float64 | 2,450.0 | 320.0 | 7.66× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,555.1 | 980.0 | 7.71× faster |
| interp.periodic | 3 elements | 11,242.6 | 1,453.5 | 7.73× faster |
| linspace: array endpoints, axis=1 | 512 samples | 29,365.4 | 3,790.1 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 400.0 | 7.75× faster |
| indices | 2 × 2 | 2,898.5 | 374.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,950.5 | 1,800.0 | 7.75× faster |
| Output reuse: all | 8 × 3, float64 | 2,320.0 | 295.0 | 7.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,785.1 | 730.0 | 7.92× faster |
| round | 3 elements | 1,285.8 | 162.2 | 7.93× faster |
| linspace: endpoint=False | 512 samples | 5,655.0 | 710.0 | 7.96× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,630.0 | 330.0 | 7.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,050.8 | 7,660.1 | 7.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,320.1 | 290.0 | 8.00× faster |
| Array protocol: repr | 1,024 int64 elements | 46,287.0 | 5,732.5 | 8.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| diagflat | 3 elements | 4,588.6 | 559.0 | 8.21× faster |
| linspace: retstep=True | 512 samples | 6,160.0 | 750.0 | 8.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,055.0 | 250.0 | 8.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| linspace: dtype=int64 | 8 samples | 6,940.1 | 840.0 | 8.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,970.1 | 480.0 | 8.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,300.0 | 1,600.5 | 8.31× faster |
| cumsum | 3 elements | 1,999.5 | 240.0 | 8.33× faster |
| linspace | 1,024 elements | 6,504.7 | 780.4 | 8.34× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,940.7 | 7,070.1 | 8.34× faster |
| unique: return index | 8 elements | 6,130.1 | 730.0 | 8.40× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,180.8 | 7,025.0 | 8.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,975.8 | 6,590.1 | 8.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,940.8 | 7,385.1 | 8.52× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,020.7 | 6,430.1 | 8.56× faster |
| clip | 3 elements | 2,367.4 | 274.0 | 8.64× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,050.1 | 700.0 | 8.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,240.7 | 6,620.1 | 8.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,905.1 | 680.1 | 8.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,865.8 | 6,980.1 | 8.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,600.8 | 6,915.1 | 8.76× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,960.1 | 680.0 | 8.76× faster |
| amin | 3 elements | 1,642.5 | 187.2 | 8.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,400.0 | 1,500.0 | 8.93× faster |
| nansum | 1,024 elements, finite/NaN | 11,295.6 | 1,261.5 | 8.95× faster |
| isclose | 1,024 elements | 21,877.3 | 2,438.5 | 8.97× faster |
| any | 3 elements | 2,431.5 | 270.5 | 8.99× faster |
| squared distance | 3 elements | 1,263.8 | 139.2 | 9.08× faster |
| tile | 1,024 elements | 4,719.1 | 514.0 | 9.18× faster |
| isposinf | 3 elements | 1,826.5 | 198.5 | 9.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,440.8 | 6,740.1 | 9.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 37,965.5 | 4,070.1 | 9.33× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,865.8 | 6,180.1 | 9.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,540.8 | 6,545.1 | 9.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,350.1 | 990.1 | 9.44× faster |
| 3D vector squared distance | pre-existing rows | 1,275.7 | 134.5 | 9.48× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,380.1 | 250.0 | 9.52× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,600.8 | 6,675.1 | 9.53× faster |
| amax | 3 elements | 1,629.5 | 170.7 | 9.55× faster |
| mean | 1,024 elements | 4,167.1 | 436.0 | 9.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,265.8 | 6,165.0 | 9.61× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,505.8 | 6,165.1 | 9.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,085.8 | 6,320.1 | 9.67× faster |
| 2D vector squared distance | pre-existing rows | 1,306.8 | 134.3 | 9.73× faster |
| sum | 3 elements | 1,704.9 | 174.4 | 9.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,520.1 | 360.0 | 9.78× faster |
| linspace: dtype=bool | 8 samples | 6,480.1 | 650.0 | 9.97× faster |
| cumprod | 3 elements | 1,847.3 | 184.3 | 10.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,050.5 | 1,400.0 | 10.04× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,535.0 | 250.0 | 10.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,700.0 | 1,350.5 | 10.14× faster |
| Arguments: unique options | 512 elements | 37,270.5 | 3,640.1 | 10.24× faster |
| determinant | 3 × 3 | 3,216.4 | 311.4 | 10.33× faster |
| linspace: dtype=float64 | 8 samples | 6,100.0 | 590.0 | 10.34× faster |
| linspace: retstep=True | 8 samples | 5,450.1 | 525.1 | 10.38× faster |
| linalg.det | 3 × 3 | 3,222.4 | 310.0 | 10.39× faster |
| Output reuse: all | 512 × 3, float64 | 8,630.1 | 820.0 | 10.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 31,600.5 | 3,000.0 | 10.53× faster |
| Output reuse: any | 512 × 3, float64 | 8,020.1 | 760.0 | 10.55× faster |
| 3D vector distance | pre-existing rows | 2,137.2 | 200.6 | 10.65× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,240.1 | 210.0 | 10.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,530.1 | 330.0 | 10.70× faster |
| 2D vector distance | pre-existing rows | 2,115.4 | 197.1 | 10.73× faster |
| linspace: endpoint=False | 8 samples | 5,065.0 | 470.0 | 10.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 33,650.5 | 3,100.0 | 10.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,885.1 | 1,080.0 | 11.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,592.7 | 144.3 | 11.04× faster |
| 3D vector length (norm) | pre-existing rows | 1,611.7 | 144.7 | 11.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,910.0 | 260.0 | 11.19× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,125.0 | 270.0 | 11.57× faster |
| any | 1,024 elements | 3,167.5 | 270.0 | 11.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,200.0 | 11.75× faster |
| distance | 3 elements | 2,087.4 | 177.2 | 11.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 1,200.0 | 11.83× faster |
| linalg.norm | 3 elements | 1,576.6 | 131.4 | 12.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,810.1 | 400.0 | 12.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,850.1 | 400.0 | 12.13× faster |
| allclose | 1,024 elements | 25,445.3 | 2,078.0 | 12.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,505.4 | 2,320.1 | 12.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 28,260.3 | 2,270.1 | 12.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 27,805.3 | 2,210.0 | 12.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 1,100.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,950.0 | 1,100.0 | 12.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,100.0 | 12.73× faster |
| nansum | 3 elements, finite/NaN | 6,052.1 | 468.5 | 12.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 1,100.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,950.0 | 1,100.0 | 13.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,100.0 | 13.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.5 | 1,100.0 | 13.82× faster |
| mean | 3 elements | 3,596.0 | 258.5 | 13.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,370.1 | 310.0 | 14.10× faster |
| all | 3 elements | 2,347.9 | 166.2 | 14.13× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,435.1 | 240.0 | 14.31× faster |
| unravel index | 1,024 elements | 15,051.2 | 1,034.0 | 14.56× faster |
| 2D vector normalization | pre-existing rows | 2,433.5 | 163.6 | 14.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| normalize | 3 elements | 2,294.9 | 154.1 | 14.89× faster |
| 3D vector normalization | pre-existing rows | 2,496.1 | 162.7 | 15.34× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,990.1 | 260.0 | 15.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,610.3 | 1,450.1 | 15.59× faster |
| Output reuse: mean | 8 × 3, float64 | 5,085.1 | 320.0 | 15.89× faster |
| roll | 1,024 elements | 11,097.6 | 690.0 | 16.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,900.5 | 800.0 | 16.13× faster |
| argwhere | 3 elements | 2,987.2 | 185.1 | 16.14× faster |
| Output reuse: var | 8 × 3, float64 | 10,995.1 | 670.0 | 16.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,150.0 | 800.0 | 16.44× faster |
| Output reuse: std | 8 × 3, float64 | 11,640.1 | 700.0 | 16.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,500.5 | 800.0 | 16.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,400.5 | 900.0 | 17.11× faster |
| Array protocol: contains | 3 int64 elements | 1,808.1 | 104.1 | 17.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,900.5 | 800.0 | 17.38× faster |
| linspace | 3 elements | 5,274.7 | 303.0 | 17.41× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 357,709.7 | 20,485.3 | 17.46× faster |
| tile | 3 elements | 4,117.1 | 234.5 | 17.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.88× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,985.1 | 330.1 | 18.13× faster |
| nanmax | 3 elements, finite/NaN | 3,342.5 | 182.5 | 18.32× faster |
| nanmin | 3 elements, finite/NaN | 3,305.0 | 176.5 | 18.73× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,455.1 | 600.0 | 19.09× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,760.1 | 610.0 | 19.28× faster |
| Arguments: unique equal nan | 8 elements | 11,725.1 | 600.0 | 19.54× faster |
| random.randint | 3 elements | 6,246.6 | 313.5 | 19.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,050.5 | 600.0 | 20.08× faster |
| roll | 3 elements | 10,814.1 | 525.0 | 20.60× faster |
| unique: return counts | 8 elements | 12,610.1 | 590.1 | 21.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,000.0 | 600.0 | 21.67× faster |
| unique: axis=0, return index | 512 × 2 | 263,123.5 | 11,965.2 | 21.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| unique: axis=0, return counts | 512 × 2 | 250,253.3 | 11,155.2 | 22.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,320.2 | 900.0 | 22.58× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,915.2 | 570.0 | 22.66× faster |
| Arguments: var correction | 8 × 3, float64 | 12,465.1 | 550.0 | 22.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,700.0 | 600.0 | 22.83× faster |
| Arguments: std correction | 8 × 3, float64 | 13,055.1 | 570.0 | 22.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 281,998.7 | 12,095.2 | 23.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,260.2 | 520.0 | 23.58× faster |
| Arguments: unique options | 8 elements | 23,410.3 | 930.0 | 25.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 24,600.3 | 950.1 | 25.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 19,150.5 | 700.0 | 27.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 16,950.5 | 600.0 | 28.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 17,450.0 | 600.0 | 29.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 19,150.0 | 650.0 | 29.46× faster |
| unique | 3 elements | 10,600.0 | 355.0 | 29.86× faster |
| isclose | 3 elements | 17,941.2 | 574.0 | 31.26× faster |
| std | 3 elements | 12,013.7 | 346.5 | 34.67× faster |
| allclose | 3 elements | 20,528.8 | 348.5 | 58.91× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 65,505.9 | 1,095.0 | 59.82× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 64,565.8 | 890.0 | 72.55× faster |
| unique: axis=0, return counts | 8 × 2 | 59,565.8 | 810.0 | 73.54× faster |
| unique: axis=0, return index | 8 × 2 | 64,435.8 | 800.0 | 80.54× faster |
| 3D vector cross product | pre-existing rows | 22,011.3 | 176.5 | 124.71× faster |
| cross | 3 elements | 21,160.3 | 159.9 | 132.33× faster |
| Array protocol: repr | 3 int64 elements | 32,987.4 | 170.5 | 193.47× faster |
| coplanar | 4 points | 28,249.4 | 74.0 | 381.75× faster |
| coplanar | 1,024 points | 1,283,965.4 | 1,507.5 | 851.72× faster |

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
